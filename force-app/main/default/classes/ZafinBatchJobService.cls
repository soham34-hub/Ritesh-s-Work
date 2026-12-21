global class ZafinBatchJobService implements Database.Batchable<Enrollment_Activity__c>, Database.AllowsCallouts {
 
    // Queried once in constructor-shared across all execute() chunks
    private String emailTemplateId;
    private String orgWideEmailId;
    // US2146699: Default Business Hours and its time zone, used for the next-business-day rule
    private Id businessHoursId;
    private String businessTimeZone = 'America/New_York';
    // Test hooks only (null in normal runs)
    @TestVisible private Date testToday;
    @TestVisible private Boolean testBusinessDay;
 
    global ZafinBatchJobService() {
        List<EmailTemplate> templates = [
            SELECT Id FROM EmailTemplate
            WHERE DeveloperName = 'PromoX_RADS_Refresh_Complete'
            LIMIT 1
        ];
        emailTemplateId = templates.isEmpty() ? null : templates[0].Id;
        List<OrgWideEmailAddress> orgEmails = [
            SELECT Id FROM OrgWideEmailAddress
            WHERE Address = 'force.delivery.coe@suntrust.com'
            LIMIT 1
        ];
        orgWideEmailId = orgEmails.isEmpty() ? null : orgEmails[0].Id;
        // US2146660: send from the Truist address. The SunTrust address above is no longer used.
        List<OrgWideEmailAddress> truistEmails = [
            SELECT Id FROM OrgWideEmailAddress
            WHERE Address = 'force.delivery.coe@email.truist.com'
            LIMIT 1
        ];
        orgWideEmailId = truistEmails.isEmpty() ? null : truistEmails[0].Id;
        // US2146699: business days come from the Default Business Hours and its Holidays
        List<BusinessHours> defaultHours = [
            SELECT Id, TimeZoneSidKey FROM BusinessHours
            WHERE IsDefault = true AND IsActive = true
            LIMIT 1
        ];
        if (!defaultHours.isEmpty()) {
            businessHoursId = defaultHours[0].Id;
            businessTimeZone = defaultHours[0].TimeZoneSidKey;
        }
    }
 
    // START
    
 
    global Iterable<Enrollment_Activity__c> start(Database.BatchableContext bc) {
        return [
            SELECT Id,
            Zafin_Post_Processing__c,
            Case_Number__c,
            Case_Number__r.Id,
            Case_Number__r.Promotion_CIF__c,
            Req_Initiator_2__c
            FROM Enrollment_Activity__c
            WHERE Zafin_Post_Processing__c = TRUE
            AND Case_Number__c != NULL
            AND Case_Number__r.Promotion_CIF__c != NULL
        ];
    }
 
    // EXECUTE
 
    global void execute(Database.BatchableContext bc, List<Enrollment_Activity__c> scope) {
 
        List<String> empIdList = new List<String>();
        for (Enrollment_Activity__c ea : scope) {
            if (ea.Req_Initiator_2__c != null) {
                empIdList.add(ea.Req_Initiator_2__c);
            }
        }
        Map<String, User> userByEmpId = new Map<String, User>();
        for (User u : [
            SELECT Id,truist__Truist_User_ID__c,Email FROM user WHERE truist__Truist_User_ID__c IN :empIdList
        ]) {
            userByEmpId.put(u.truist__Truist_User_ID__c, u);
        }
 

        // US2146699 / US2146708 / US2146711: a Force Enroll, Force Pay or Reward Reversal is checked
        // only from the next business day after it was sent to Zafin. Other types keep today's behavior.
        Map<Id, Enrollment_Activity__c> activityDetails = new Map<Id, Enrollment_Activity__c>([
            SELECT Id, CreatedDate, Transaction_Type__c, Zafin_Request_DateTime__c, Case_Number__c,
                   Req_Offer_Code__c, Req_Promo_Code__c, Req_Reward_Code__c, Req_Tier_Rank__c
            FROM Enrollment_Activity__c
            WHERE Id IN :scope
        ]);
        Date todayEastern = testToday != null ? testToday : eastDate(System.now());
        Boolean businessDayToday = testBusinessDay != null ? testBusinessDay : isBusinessDay(todayEastern);
        List<Enrollment_Activity__c> readyToCheck = new List<Enrollment_Activity__c>();
        for (Enrollment_Activity__c ea : scope) {
            Enrollment_Activity__c details = activityDetails.get(ea.Id);
            if (!hasCompletionRule(activityKind(details))) {
                readyToCheck.add(ea);
                continue;
            }
            Datetime sentAt = details.Zafin_Request_DateTime__c;
            if (sentAt == null || sentAt > System.now()) {
                sentAt = details.CreatedDate;
            }
            if (businessDayToday && eastDate(sentAt) < todayEastern) {
                readyToCheck.add(ea);
            } else {
                System.debug('EA ' + ea.Id + ' waits for the next business day.');
            }
        }
        // Q&A 17 Dec: never send on a Y that was already there. Note the activities whose flag
        // is already Y before this run's RADS refresh. These records keep waiting.
        Set<Id> alreadyYes = new Set<Id>();
        Set<Id> ruleCaseIds = new Set<Id>();
        for (Enrollment_Activity__c ea : readyToCheck) {
            if (hasCompletionRule(activityKind(activityDetails.get(ea.Id)))) {
                ruleCaseIds.add(ea.Case_Number__c);
            }
        }
        if (!ruleCaseIds.isEmpty()) {
            Map<Id, List<Promotion_Enrollment__c>> enrollmentsBefore = loadEnrollments(ruleCaseIds);
            Map<Id, List<Promotion_Rewards__c>> rewardsBefore = loadRewards(ruleCaseIds);
            for (Enrollment_Activity__c ea : readyToCheck) {
                Enrollment_Activity__c details = activityDetails.get(ea.Id);
                String kind = activityKind(details);
                if (hasCompletionRule(kind) && isActivityComplete(details, kind, enrollmentsBefore, rewardsBefore)) {
                    alreadyYes.add(ea.Id);
                }
            }
        }
        scope = readyToCheck;

        Map<Id, DataTracker> dataCaptureMap = new Map<Id, DataTracker>();
 
        for (Enrollment_Activity__c ea : scope) {
            try {
                HttpRequest req = new HttpRequest();
                req.setEndpoint('callout:Rads_Offers/retrievePromotionalDetails');
                req.setMethod('POST');
                req.setHeader('Content-Type', 'application/json');
                Map<String, Object> payload = new Map<String, Object>{
                    'channelId'     => 'CPR',
                    'cifKey'        => ea.Case_Number__r.Promotion_CIF__c,
                    'correlationId' => UUID.randomUUID().toString()
                };
                System.debug('RADS request payload: ' + payload);
                req.setBody(JSON.serialize(payload));
 
                HttpResponse res = new Http().send(req);
                System.debug('RADS response for EA ' + ea.Id + ': ' + res.getBody());
 
                RadsOffersClient.EnvelopeDTO dto =
                    (RadsOffersClient.EnvelopeDTO) JSON.deserialize(res.getBody(), RadsOffersClient.EnvelopeDTO.class);
 
                DataTracker tracker  = new DataTracker();
                tracker.caseId       = ea.Case_Number__c;
                tracker.logId        = dto.transactionId;
                dataCaptureMap.put(ea.Id, tracker);
                System.debug('dto.transactionId ' +dto.transactionId);
                System.debug('dto.transactionId ' +dto);
 
            } catch (Exception e) {
                System.debug('RADS callout failed for EA ' + ea.Id + ': '
                             + e.getMessage() + '\n' + e.getStackTraceString());
            }
        }
 
        Map<Id, String> caseToLogIdMap = new Map<Id, String>();
        List<Case> casesForSync        = new List<Case>();
 
        for (Enrollment_Activity__c ea : scope) {
            DataTracker tracker = dataCaptureMap.get(ea.Id);
            if (tracker != null && tracker.caseId != null) {
                caseToLogIdMap.put(tracker.caseId, tracker.logId); // keyed by Case Id
                casesForSync.add(new Case(Id = tracker.caseId));
            } else {
                System.debug('Skipping data sync for EA ' + ea.Id + ' — no RADS response captured.');
            }
        }
 
        if (!casesForSync.isEmpty()) {
            PromotionDataSyncService.bulkProcess(casesForSync, caseToLogIdMap);
        }

        // US2146699 / US2146708 / US2146711: send the email only when RADS shows the activity is complete.
        // The flag must be Y after this run's RADS refresh and must not have been Y before it.
        // Records that are not complete keep Zafin Post Processing = true and are checked again on the next run.
        Set<Id> checkCaseIds = new Set<Id>();
        for (Enrollment_Activity__c ea : scope) {
            checkCaseIds.add(ea.Case_Number__c);
        }
        Map<Id, List<Promotion_Enrollment__c>> enrollmentsByCase = loadEnrollments(checkCaseIds);
        Map<Id, List<Promotion_Rewards__c>> rewardsByCase = loadRewards(checkCaseIds);
        List<Enrollment_Activity__c> completedActivities = new List<Enrollment_Activity__c>();
        for (Enrollment_Activity__c ea : scope) {
            Enrollment_Activity__c details = activityDetails.get(ea.Id);
            String kind = activityKind(details);
            Boolean complete = false;
            if (!hasCompletionRule(kind)) {
                complete = true;
            } else if (alreadyYes.contains(ea.Id)) {
                System.debug('EA ' + ea.Id + ': the flag was already Y before this check. Waiting for new evidence.');
            } else if (dataCaptureMap.containsKey(ea.Id)) {
                complete = isActivityComplete(details, kind, enrollmentsByCase, rewardsByCase);
            }
            if (complete) {
                completedActivities.add(ea);
            } else {
                System.debug('EA ' + ea.Id + ' is not complete in RADS yet. It will be checked again.');
            }
        }
        scope = completedActivities;

        List<Messaging.SingleEmailMessage> emailList = new List<Messaging.SingleEmailMessage>();
 
        for (Enrollment_Activity__c ea : scope) {
            System.debug('Enrollment_Activity__c---->' +ea);
            System.debug('ea.Req_Initiator_2__c---->' + ea.Req_Initiator_2__c);
            User initiator = userByEmpId.get(ea.Req_Initiator_2__c);
            System.debug('userByEmpId---->' + userByEmpId);
            System.debug('initiator'+initiator);
            if (initiator == null || String.isBlank(initiator.Email) || emailTemplateId == null) {
            //if (initiator == null){
                System.debug('Skipping email for EA ' + ea.Id
                             + ' — missing user, email address, or email template.');
                System.debug('initiator---->' + initiator);
                continue;
            }
            try {
                Messaging.SingleEmailMessage rendered =
                    Messaging.renderStoredEmailTemplate(emailTemplateId, initiator.Id, ea.Id);
 
                Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
                email.setToAddresses(new List<String>{ initiator.Email });
                email.setSubject(rendered.getSubject());
                if (rendered.getHtmlBody() != null) {
                    email.setHtmlBody(rendered.getHtmlBody());
                } else {
                    email.setPlainTextBody(rendered.getPlainTextBody());
                }
                email.setSaveAsActivity(false);
                if (orgWideEmailId != null) {
                    email.setOrgWideEmailAddressId(orgWideEmailId);
                }
                emailList.add(email);
 
            } catch (Exception e) {
                System.debug('Email build failed for EA ' + ea.Id + ': ' + e.getMessage());
            }
        }
 
  
        for (Enrollment_Activity__c ea : scope) {
            ea.Zafin_Post_Processing__c = false;
        }
 
        if (!emailList.isEmpty()) {
            Messaging.sendEmail(emailList);
        }
        update scope; 
    }
 
    // FINISH
  
    global void finish(Database.BatchableContext bc) {
        System.debug('ZafinBatchJobService completed.');
    }
 
 
    public class DataTracker {
        public String caseId;
        public String logId;
    }

    // US2146699 / US2146708 / US2146711: helper methods

    @TestVisible
    private Date eastDate(Datetime value) {
        return Date.valueOf(value.format('yyyy-MM-dd', businessTimeZone));
    }

    @TestVisible
    private Boolean isBusinessDay(Date checkDate) {
        if (businessHoursId == null) {
            return true;
        }
        // 05:00 GMT is the start of the day in Eastern time (00:00 or 01:00)
        Datetime dayStart = Datetime.newInstanceGmt(checkDate, Time.newInstance(5, 0, 0, 0));
        Datetime nextOpen = BusinessHours.nextStartDate(businessHoursId, dayStart);
        return nextOpen != null && eastDate(nextOpen) == checkDate;
    }

    @TestVisible
    private static String activityKind(Enrollment_Activity__c details) {
        if (details == null || details.Transaction_Type__c == null) {
            return '';
        }
        return details.Transaction_Type__c.trim().toLowerCase();
    }

    // US2275007 (28A): Force Unenroll is monitored too
    @TestVisible
    private static Boolean hasCompletionRule(String kind) {
        return kind == 'force enroll' || kind == 'force pay' || kind == 'reward reversal'
            || kind == 'force unenroll';
    }

    @TestVisible
    private static Boolean isYes(String value) {
        return value != null && value.trim().equalsIgnoreCase('Y');
    }

    @TestVisible
    private static Boolean sameText(String textA, String textB) {
        return String.isNotBlank(textA) && String.isNotBlank(textB)
            && textA.trim().equalsIgnoreCase(textB.trim());
    }

    @TestVisible
    private static Boolean isEnrollComplete(Enrollment_Activity__c details, List<Promotion_Enrollment__c> enrollments) {
        if (details == null || enrollments == null) {
            return false;
        }
        Boolean useOfferCode = String.isNotBlank(details.Req_Offer_Code__c);
        for (Promotion_Enrollment__c pe : enrollments) {
            Boolean isMatch = useOfferCode
                ? sameText(pe.Offer_Code__c, details.Req_Offer_Code__c)
                : sameText(pe.Promo_Code__c, details.Req_Promo_Code__c);
            if (isMatch && isYes(pe.Enrollment_Flag__c)) {
                return true;
            }
        }
        return false;
    }

    // US2275007 (28A): Force Unenroll is complete when RADS shows Offer Status = TERMINATED
    // on the matching enrollment (same Offer Code, or same Promo Code when the request has no Offer Code)
    @TestVisible
    private static Boolean isUnenrollComplete(Enrollment_Activity__c details, List<Promotion_Enrollment__c> enrollments) {
        if (details == null || enrollments == null) {
            return false;
        }
        Boolean useOfferCode = String.isNotBlank(details.Req_Offer_Code__c);
        for (Promotion_Enrollment__c pe : enrollments) {
            Boolean isMatch = useOfferCode
                ? sameText(pe.Offer_Code__c, details.Req_Offer_Code__c)
                : sameText(pe.Promo_Code__c, details.Req_Promo_Code__c);
            if (isMatch && sameText(pe.Offer_Status__c, 'TERMINATED')) {
                return true;
            }
        }
        return false;
    }

    @TestVisible
    private static Boolean isRewardComplete(Enrollment_Activity__c details, List<Promotion_Rewards__c> rewards, Boolean forcePay) {
        if (details == null || rewards == null) {
            return false;
        }
        // Three-tier: RADS sends one reward with the flags on the reward, not on a tier.
        // The flags do not show which tier was paid or reversed, so a request for one tier keeps waiting.
        if (details.Req_Tier_Rank__c != null) {
            return false;
        }
        for (Promotion_Rewards__c pr : rewards) {
            String rewardOfferCode = pr.Promotion_Enrollment_Number__r == null
                ? null : pr.Promotion_Enrollment_Number__r.Offer_Code__c;
            Boolean offerMatch = String.isBlank(details.Req_Offer_Code__c)
                || String.isBlank(rewardOfferCode)
                || sameText(rewardOfferCode, details.Req_Offer_Code__c);
            // Each flag is checked on its own: Force Pay = payout flag, Reward Reversal = reversal flag
            String flag = forcePay ? pr.Force_Payout_Flag__c : pr.Reward_Reversal_Flag__c;
            if (offerMatch && isYes(flag) && sameText(pr.Reward_Code__c, details.Req_Reward_Code__c)) {
                return true;
            }
        }
        return false;
    }

    @TestVisible
    private static Boolean isActivityComplete(Enrollment_Activity__c details, String kind,
            Map<Id, List<Promotion_Enrollment__c>> enrollmentsByCase, Map<Id, List<Promotion_Rewards__c>> rewardsByCase) {
        if (details == null || enrollmentsByCase == null || rewardsByCase == null) {
            return false;
        }
        if (kind == 'force enroll') {
            return isEnrollComplete(details, enrollmentsByCase.get(details.Case_Number__c));
        }
        if (kind == 'force unenroll') {
            return isUnenrollComplete(details, enrollmentsByCase.get(details.Case_Number__c));
        }
        if (kind == 'force pay' || kind == 'reward reversal') {
            return isRewardComplete(details, rewardsByCase.get(details.Case_Number__c), kind == 'force pay');
        }
        return false;
    }

    @TestVisible
    private static Map<Id, List<Promotion_Enrollment__c>> loadEnrollments(Set<Id> caseIds) {
        Map<Id, List<Promotion_Enrollment__c>> byCase = new Map<Id, List<Promotion_Enrollment__c>>();
        for (Promotion_Enrollment__c pe : [
            SELECT Id, Case_Number__c, Offer_Code__c, Promo_Code__c, Enrollment_Flag__c, Offer_Status__c
            FROM Promotion_Enrollment__c
            WHERE Case_Number__c IN :caseIds
        ]) {
            if (!byCase.containsKey(pe.Case_Number__c)) {
                byCase.put(pe.Case_Number__c, new List<Promotion_Enrollment__c>());
            }
            byCase.get(pe.Case_Number__c).add(pe);
        }
        return byCase;
    }

    @TestVisible
    private static Map<Id, List<Promotion_Rewards__c>> loadRewards(Set<Id> caseIds) {
        Map<Id, List<Promotion_Rewards__c>> byCase = new Map<Id, List<Promotion_Rewards__c>>();
        for (Promotion_Rewards__c pr : [
            SELECT Id, Case_Number__c, Reward_Code__c, Force_Payout_Flag__c, Reward_Reversal_Flag__c,
                   Promotion_Enrollment_Number__r.Offer_Code__c
            FROM Promotion_Rewards__c
            WHERE Case_Number__c IN :caseIds
        ]) {
            if (!byCase.containsKey(pr.Case_Number__c)) {
                byCase.put(pr.Case_Number__c, new List<Promotion_Rewards__c>());
            }
            byCase.get(pr.Case_Number__c).add(pr);
        }
        return byCase;
    }
}