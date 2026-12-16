@IsTest
private class ZafinBatchJobServiceEmailTest {

    // RADS reply with no transaction id: the data sync runs but changes no test records
    private class RadsMock implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest req) {
            HttpResponse res = new HttpResponse();
            res.setHeader('Content-Type', 'application/json');
            res.setStatusCode(200);
            res.setBody('{"statusCode":200,"statusDescription":"OK"}');
            return res;
        }
    }

    private static Case newCase() {
        Case c = new Case(Subject = 'PromoX email notification test', Promotion_CIF__c = '12345678');
        insert c;
        return c;
    }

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

    private static void newTierReward(Id caseId, Id enrollmentId, Integer tierRank, String payFlag) {
        insert new Promotion_Rewards__c(
            Case_Number__c = caseId,
            Promotion_Enrollment_Number__c = enrollmentId,
            Reward_Code__c = 'REWARD1',
            Tier_Rank__c = tierRank,
            Force_Payout_Flag__c = payFlag,
            Reward_Reversal_Flag__c = 'N'
        );
    }

    private static void runBatch(Boolean businessDay) {
        ZafinBatchJobService job = new ZafinBatchJobService();
        job.testBusinessDay = businessDay;
        Test.setMock(HttpCalloutMock.class, new RadsMock());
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

    @IsTest
    static void forceEnrollCompleteStopsChecking() {
        Case c = newCase();
        newEnrollment(c.Id, 'Y');
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', 'OFFER1', threeDaysAgo());
        runBatch(true);
        System.assertEquals(false, stillWaiting(ea.Id), 'Force Enroll with flag Y should be complete');
    }

    @IsTest
    static void forceEnrollNotCompleteKeepsWaiting() {
        Case c = newCase();
        newEnrollment(c.Id, 'N');
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', 'OFFER1', threeDaysAgo());
        runBatch(true);
        System.assertEquals(true, stillWaiting(ea.Id), 'Force Enroll with flag N should keep waiting');
    }

    @IsTest
    static void forceEnrollWithPromoCodeOnly() {
        Case c = newCase();
        newEnrollment(c.Id, 'Y');
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', null, threeDaysAgo());
        runBatch(true);
        System.assertEquals(false, stillWaiting(ea.Id), 'Match on Promo Code when there is no Offer Code');
    }

    @IsTest
    static void forcePayComplete() {
        Case c = newCase();
        Promotion_Enrollment__c pe = newEnrollment(c.Id, 'N');
        newReward(c.Id, pe.Id, 'Y', 'N');
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Pay', 'OFFER1', threeDaysAgo());
        runBatch(true);
        System.assertEquals(false, stillWaiting(ea.Id), 'Force Pay with payout flag Y should be complete');
    }

    @IsTest
    static void rewardReversalNotComplete() {
        Case c = newCase();
        Promotion_Enrollment__c pe = newEnrollment(c.Id, 'N');
        newReward(c.Id, pe.Id, 'Y', 'N');
        Enrollment_Activity__c ea = newActivity(c.Id, 'Reward Reversal', 'OFFER1', threeDaysAgo());
        runBatch(true);
        System.assertEquals(true, stillWaiting(ea.Id), 'Reward Reversal with reversal flag N should keep waiting');
    }

    @IsTest
    static void rewardReversalComplete() {
        Case c = newCase();
        Promotion_Enrollment__c pe = newEnrollment(c.Id, 'N');
        newReward(c.Id, pe.Id, 'N', 'Y');
        Enrollment_Activity__c ea = newActivity(c.Id, 'Reward Reversal', 'OFFER1', threeDaysAgo());
        runBatch(true);
        System.assertEquals(false, stillWaiting(ea.Id), 'Reward Reversal with reversal flag Y should be complete');
    }

    @IsTest
    static void sentTodayIsNotCheckedYet() {
        Case c = newCase();
        newEnrollment(c.Id, 'Y');
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', 'OFFER1', System.now());
        runBatch(true);
        System.assertEquals(true, stillWaiting(ea.Id), 'A record sent today waits for the next business day');
    }

    @IsTest
    static void notCheckedOnNonBusinessDay() {
        Case c = newCase();
        newEnrollment(c.Id, 'Y');
        Enrollment_Activity__c ea = newActivity(c.Id, 'Force Enroll', 'OFFER1', threeDaysAgo());
        runBatch(false);
        System.assertEquals(true, stillWaiting(ea.Id), 'Nothing is checked on a weekend or holiday');
    }

    @IsTest
    static void forcePayTierChecksOnlyThatTier() {
        // Tier 1 is paid, Tier 2 is not. Both use the same reward code.
        Case caseTier2 = newCase();
        Promotion_Enrollment__c pe2 = newEnrollment(caseTier2.Id, 'N');
        newTierReward(caseTier2.Id, pe2.Id, 1, 'Y');
        newTierReward(caseTier2.Id, pe2.Id, 2, 'N');
        Enrollment_Activity__c eaTier2 = newActivity(caseTier2.Id, 'Force Pay', 'OFFER1', threeDaysAgo());
        eaTier2.Req_Tier_Rank__c = 2;
        update eaTier2;

        Case caseTier1 = newCase();
        Promotion_Enrollment__c pe1 = newEnrollment(caseTier1.Id, 'N');
        newTierReward(caseTier1.Id, pe1.Id, 1, 'Y');
        newTierReward(caseTier1.Id, pe1.Id, 2, 'N');
        Enrollment_Activity__c eaTier1 = newActivity(caseTier1.Id, 'Force Pay', 'OFFER1', threeDaysAgo());
        eaTier1.Req_Tier_Rank__c = 1;
        update eaTier1;

        runBatch(true);
        System.assertEquals(true, stillWaiting(eaTier2.Id), 'Tier 2 is not paid yet, even though Tier 1 is');
        System.assertEquals(false, stillWaiting(eaTier1.Id), 'Tier 1 is paid');
    }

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
        System.assertEquals(false, ZafinBatchJobService.isRewardComplete(null, null, true));
        Date todayEastern = job.eastDate(System.now());
        System.assertNotEquals(null, todayEastern);
        Boolean businessDay = job.isBusinessDay(todayEastern);
        System.assertNotEquals(null, businessDay);
    }

    @IsTest
    static void schedulerStartsTheBatch() {
        Test.setMock(HttpCalloutMock.class, new RadsMock());
        Test.startTest();
        new ZafinBatchJobServiceScheduler().execute(null);
        Test.stopTest();
        System.assertEquals(1, [SELECT COUNT() FROM AsyncApexJob WHERE ApexClass.Name = 'ZafinBatchJobService' AND JobType = 'BatchApex']);
    }
}
