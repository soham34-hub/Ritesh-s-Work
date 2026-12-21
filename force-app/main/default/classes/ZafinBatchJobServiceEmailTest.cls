@IsTest
private class ZafinBatchJobServiceEmailTest {

    // RADS reply. With a log Id, the data sync copies the staging records of that log,
    // the same way a real RADS refresh updates the Promotion records.
    private class RadsMock implements HttpCalloutMock {
        private String logId;
        RadsMock(String logId) {
            this.logId = logId;
        }
        public HttpResponse respond(HttpRequest req) {
            HttpResponse res = new HttpResponse();
            res.setHeader('Content-Type', 'application/json');
            res.setStatusCode(200);
            String body = '{"statusCode":200,"statusDescription":"OK"';
            if (logId != null) {
                body += ',"transactionId":"' + logId + '"';
            }
            res.setBody(body + '}');
            return res;
        }
    }

    // RADS reply that cannot be read, to test the error path
    private class BadRadsMock implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest req) {
            HttpResponse res = new HttpResponse();
            res.setStatusCode(500);
            res.setBody('not json');
            return res;
        }
    }

    private static Case newCase() {
        Case c = new Case(Subject = 'PromoX email notification test', Promotion_CIF__c = '12345678');
        insert c;
        return c;
    }

    // Unknown initiator: no email is built, so the tests do not depend on email deliverability
    private static Enrollment_Activity__c newActivity(Id caseId, String transactionType, String offerCode, Datetime sentAt) {
        Enrollment_Activity__c ea = new Enrollment_Activity__c(
            Case_Number__c = caseId,
            Transaction_Type__c = transactionType,
            Req_Offer_Code__c = offerCode,
            Req_Promo_Code__c = 'PROMO1',
            Req_Reward_Code__c = 'REWARD1',
            Req_Initiator_2__c = 'NOUSER0001',
            Zafin_Request__c = 'Sent',
            Zafin_Request_DateTime__c = sentAt,
            Zafin_Post_Processing__c = true
        );
        insert ea;
        return ea;
    }

    // Promotion records as they are before the check (from an earlier RADS refresh)
    private static Promotion_Enrollment__c newEnrollment(Id caseId, String enrollFlag) {
        Promotion_Enrollment__c pe = new Promotion_Enrollment__c(
            Case_Number__c = caseId,
            Offer_Code__c = 'OFFER1',
            Promo_Code__c = 'PROMO1',
            Enrollment_Flag__c = enrollFlag,
            Offer_Status__c = 'ACTIVE'
        );
        insert pe;
        return pe;
    }

    private static void newReward(Id caseId, Id enrollmentId, String payFlag, String reverseFlag) {
        insert new Promotion_Rewards__c(
            Case_Number__c = caseId,
            Promotion_Enrollment_Number__c = enrollmentId,
            Reward_Code__c = 'REWARD1',
            Force_Payout_Flag__c = payFlag,
            Reward_Reversal_Flag__c = reverseFlag
        );
    }

    // Staging records of one RADS refresh: what RADS sends in this run
    private static Id stageRads(String enrollFlag, String payFlag, String reverseFlag) {
        API_RADS_Transaction_Log__c log = new API_RADS_Transaction_Log__c();
        insert log;
        API_Promotion_Enrollment__c enr = new API_Promotion_Enrollment__c(
            API_RADS_Transaction_Log__c = log.Id,
            Offer_Code__c = 'OFFER1',
            Promo_Code__c = 'PROMO1',
            Enrollment_Flag__c = enrollFlag
        );
        insert enr;
        insert new API_Promotion_Rewards__c(
            API_Promotion_Enrollment__c = enr.Id,
            API_RADS_Transaction_Log__c = log.Id,
            Reward_Code__c = 'REWARD1',
            Force_Payout_Flag__c = payFlag,
            Reward_Reversal_Flag__c = reverseFlag
        );
        return log.Id;
    }

    // Staging records of one RADS refresh with an Offer Status (Force Unenroll)
    private static Id stageRadsOfferStatus(String offerStatus) {
        API_RADS_Transaction_Log__c log = new API_RADS_Transaction_Log__c();
        insert log;
        insert new API_Promotion_Enrollment__c(
            API_RADS_Transaction_Log__c = log.Id,
            Offer_Code__c = 'OFFER1',
            Promo_Code__c = 'PROMO1',
            Offer_Status__c = offerStatus
        );
        return log.Id;
    }

    private static void runBatch(Boolean businessDay, Id logId) {
        ZafinBatchJobService job = new ZafinBatchJobService();
        job.testBusinessDay = businessDay;
        Test.setMock(HttpCalloutMock.class, new RadsMock(logId));
        Test.startTest();
        Database.executeBatch(job, 10);
        Test.stopTest();
    }

    private static Boolean stillWaiting(Id eaId) {
        return [SELECT Zafin_Post_Processing__c FROM Enrollment_Activity__c WHERE Id = :eaId].Zafin_Post_Processing__c;
    }

    private static Datetime threeDaysAgo() {
        return System.now().addDays(-3);
    }

    // ---------- Force Enroll ----------

    @IsTest
    static void forceEnrollCompleteStopsChecking() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', 'OFFER1', threeDaysAgo());
        Id logId = stageRads('Y', null, null);
        runBatch(true, logId);
        System.assertEquals(false, stillWaiting(ea.Id), 'RADS now shows the enrollment flag Y: complete');
    }

    @IsTest
    static void forceEnrollNotCompleteKeepsWaiting() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', 'OFFER1', threeDaysAgo());
        Id logId = stageRads('N', null, null);
        runBatch(true, logId);
        System.assertEquals(true, stillWaiting(ea.Id), 'Enrollment flag N: keep waiting');
    }

    @IsTest
    static void forceEnrollWithPromoCodeOnly() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', null, threeDaysAgo());
        Id logId = stageRads('Y', null, null);
        runBatch(true, logId);
        System.assertEquals(false, stillWaiting(ea.Id), 'Match on Promo Code when there is no Offer Code');
    }

    @IsTest
    static void forceEnrollAlreadyYesKeepsWaiting() {
        // The flag was Y before the check, so it is not proof for this request
        Case c = newCase();
        newEnrollment(c.Id, 'Y');
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', 'OFFER1', threeDaysAgo());
        runBatch(true, null);
        System.assertEquals(true, stillWaiting(ea.Id), 'An old Y does not complete the request');
    }

    // ---------- Force Pay ----------

    @IsTest
    static void forcePayComplete() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Pay', 'OFFER1', threeDaysAgo());
        Id logId = stageRads('N', 'Y', 'N');
        runBatch(true, logId);
        System.assertEquals(false, stillWaiting(ea.Id), 'Payout flag Y: complete');
    }

    @IsTest
    static void forcePayIsCheckedOnItsOwnFlag() {
        // The two reward flags are checked separately: payout Y completes a Force Pay
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Pay', 'OFFER1', threeDaysAgo());
        Id logId = stageRads('N', 'Y', 'Y');
        runBatch(true, logId);
        System.assertEquals(false, stillWaiting(ea.Id), 'Payout flag Y: complete, whatever the reversal flag is');
    }

    @IsTest
    static void forcePayAlreadyYesKeepsWaiting() {
        // The reward was paid and reversed before: Y and Y before the check
        Case c = newCase();
        Promotion_Enrollment__c pe = newEnrollment(c.Id, 'N');
        newReward(c.Id, pe.Id, 'Y', 'Y');
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Pay', 'OFFER1', threeDaysAgo());
        runBatch(true, null);
        System.assertEquals(true, stillWaiting(ea.Id), 'An old payout Y does not complete the new Force Pay');
    }

    @IsTest
    static void tierRequestKeepsWaiting() {
        // The flags are on the reward, not on a tier, so they do not show which tier was paid
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Pay', 'OFFER1', threeDaysAgo());
        ea.Req_Tier_Rank__c = 2;
        update ea;
        Id logId = stageRads('N', 'Y', 'N');
        runBatch(true, logId);
        System.assertEquals(true, stillWaiting(ea.Id), 'A request for one tier keeps waiting');
    }

    // ---------- Reward Reversal ----------

    @IsTest
    static void rewardReversalComplete() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Reward Reversal', 'OFFER1', threeDaysAgo());
        Id logId = stageRads('N', 'Y', 'Y');
        runBatch(true, logId);
        System.assertEquals(false, stillWaiting(ea.Id), 'Reversal flag Y: complete');
    }

    @IsTest
    static void rewardReversalNotComplete() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Reward Reversal', 'OFFER1', threeDaysAgo());
        Id logId = stageRads('N', 'Y', 'N');
        runBatch(true, logId);
        System.assertEquals(true, stillWaiting(ea.Id), 'Reversal flag N: keep waiting');
    }

    // ---------- Force Unenroll (US2275007, 28A) ----------

    @IsTest
    static void forceUnenrollCompleteWhenTerminated() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Unenroll', 'OFFER1', threeDaysAgo());
        Id logId = stageRadsOfferStatus('TERMINATED');
        runBatch(true, logId);
        System.assertEquals(false, stillWaiting(ea.Id), 'Offer Status TERMINATED: complete');
    }

    @IsTest
    static void forceUnenrollNotTerminatedKeepsWaiting() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Unenroll', 'OFFER1', threeDaysAgo());
        Id logId = stageRadsOfferStatus('ACTIVE');
        runBatch(true, logId);
        System.assertEquals(true, stillWaiting(ea.Id), 'Offer Status not TERMINATED: keep waiting');
    }

    @IsTest
    static void forceUnenrollWithPromoCodeOnly() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Unenroll', null, threeDaysAgo());
        Id logId = stageRadsOfferStatus('TERMINATED');
        runBatch(true, logId);
        System.assertEquals(false, stillWaiting(ea.Id), 'Match on Promo Code when there is no Offer Code');
    }

    @IsTest
    static void forceUnenrollAlreadyTerminatedKeepsWaiting() {
        // The offer was TERMINATED before the check, so it is not proof for this request
        Case c = newCase();
        insert new Promotion_Enrollment__c(
            Case_Number__c = c.Id,
            Offer_Code__c = 'OFFER1',
            Promo_Code__c = 'PROMO1',
            Offer_Status__c = 'TERMINATED'
        );
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Unenroll', 'OFFER1', threeDaysAgo());
        runBatch(true, null);
        System.assertEquals(true, stillWaiting(ea.Id), 'An old TERMINATED does not complete the request');
    }

    // ---------- Timing and other types ----------

    @IsTest
    static void sentTodayIsNotCheckedYet() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', 'OFFER1', System.now());
        Id logId = stageRads('Y', null, null);
        runBatch(true, logId);
        System.assertEquals(true, stillWaiting(ea.Id), 'A record sent today waits for the next business day');
    }

    @IsTest
    static void notCheckedOnNonBusinessDay() {
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', 'OFFER1', threeDaysAgo());
        Id logId = stageRads('Y', null, null);
        runBatch(false, logId);
        System.assertEquals(true, stillWaiting(ea.Id), 'Nothing is checked on a weekend or holiday');
    }

    @IsTest
    static void otherTypesKeepTodaysBehavior() {
        // No completion rule for a blank type: handled the same as today, even when RADS fails
        Case c = newCase();
        Enrollment_Activity__c ea = newActivity(c.Id, null, 'OFFER1', System.now());
        Test.setMock(HttpCalloutMock.class, new BadRadsMock());
        Test.startTest();
        Database.executeBatch(new ZafinBatchJobService(), 10);
        Test.stopTest();
        System.assertEquals(false, stillWaiting(ea.Id), 'Same as today: Zafin Post Processing is reset');
    }

    // ---------- Helpers and scheduler ----------

    @IsTest
    static void helperMethods() {
        ZafinBatchJobService job = new ZafinBatchJobService();
        System.assertEquals(true, ZafinBatchJobService.isYes(' y '));
        System.assertEquals(false, ZafinBatchJobService.isYes('N'));
        System.assertEquals(false, ZafinBatchJobService.isYes(null));
        System.assertEquals(true, ZafinBatchJobService.sameText('Offer1 ', 'OFFER1'));
        System.assertEquals(false, ZafinBatchJobService.sameText(null, 'OFFER1'));
        System.assertEquals(false, ZafinBatchJobService.hasCompletionRule(''));
        System.assertEquals('', ZafinBatchJobService.activityKind(null));
        System.assertEquals(false, ZafinBatchJobService.isEnrollComplete(null, null));
        System.assertEquals(false, ZafinBatchJobService.isUnenrollComplete(null, null));
        System.assertEquals(true, ZafinBatchJobService.hasCompletionRule('force unenroll'));
        System.assertEquals(false, ZafinBatchJobService.isRewardComplete(null, null, true));
        System.assertEquals(false, ZafinBatchJobService.isActivityComplete(null, 'force pay', null, null));

        List<Promotion_Rewards__c> rewards = new List<Promotion_Rewards__c>{
            new Promotion_Rewards__c(Reward_Code__c = 'REWARD1', Force_Payout_Flag__c = 'Y', Reward_Reversal_Flag__c = 'N')
        };
        Enrollment_Activity__c normalRequest = new Enrollment_Activity__c(Req_Reward_Code__c = 'REWARD1');
        Enrollment_Activity__c tierRequest = new Enrollment_Activity__c(Req_Reward_Code__c = 'REWARD1', Req_Tier_Rank__c = 2);
        System.assertEquals(true, ZafinBatchJobService.isRewardComplete(normalRequest, rewards, true));
        System.assertEquals(false, ZafinBatchJobService.isRewardComplete(normalRequest, rewards, false));
        System.assertEquals(false, ZafinBatchJobService.isRewardComplete(tierRequest, rewards, true));

        Date todayEastern = job.eastDate(System.now());
        System.assertNotEquals(null, todayEastern);
        Boolean businessDay = job.isBusinessDay(todayEastern);
        System.assertNotEquals(null, businessDay);
    }

    @IsTest
    static void schedulerStartsTheBatch() {
        Test.setMock(HttpCalloutMock.class, new RadsMock(null));
        Test.startTest();
        new ZafinBatchJobServiceScheduler().execute(null);
        Test.stopTest();
        System.assertEquals(1, [SELECT COUNT() FROM AsyncApexJob WHERE ApexClass.Name = 'ZafinBatchJobService' AND JobType = 'BatchApex']);
    }
}