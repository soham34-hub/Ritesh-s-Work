@IsTest
private class PromoXThreeTierForcePayTest {

    private static Id createCase() {
        // If your org needs more Case fields, copy the Case setup from the existing PromoEnrollmentActionController test class.
        Case c = new Case(Subject = 'Three-tier Force Pay test', Promotion_CIF__c = '54361536');
        insert c;
        return c.Id;
    }

    @IsTest
    static void tierPickIsSplitIntoRewardCodeAndTierRank() {
        Id caseId = createCase();

        Test.startTest();
        String eaId = PromoEnrollmentActionController.basicEARUpdates(
            null, caseId, '8893466', 'PROMO1', null, '1-CashBonus::2', 'Force Pay', 'Three-tier test', 'E0001');
        Test.stopTest();

        Enrollment_Activity__c ea = [SELECT Req_Reward_Code__c, Req_Tier_Rank__c FROM Enrollment_Activity__c WHERE Id = :eaId];
        System.assertEquals('1-CashBonus', ea.Req_Reward_Code__c, 'Reward code without the tier part');
        System.assertEquals(2, ea.Req_Tier_Rank__c.intValue(), 'Tier rank saved');
    }

    @IsTest
    static void normalRewardPickIsUnchanged() {
        Id caseId = createCase();

        Test.startTest();
        String eaId = PromoEnrollmentActionController.basicEARUpdates(
            null, caseId, 'OFFER1', 'PROMO1', null, 'NORMAL1', 'Force Pay', 'Normal test', 'E0001');
        Test.stopTest();

        Enrollment_Activity__c ea = [SELECT Req_Reward_Code__c, Req_Tier_Rank__c FROM Enrollment_Activity__c WHERE Id = :eaId];
        System.assertEquals('NORMAL1', ea.Req_Reward_Code__c);
        System.assertEquals(null, ea.Req_Tier_Rank__c, 'No tier rank for a normal reward');
    }

    @IsTest
    static void changingToNormalRewardClearsTierRank() {
        Id caseId = createCase();
        String eaId = PromoEnrollmentActionController.basicEARUpdates(
            null, caseId, '8893466', 'PROMO1', null, '1-CashBonus::2', 'Force Pay', 'Three-tier test', 'E0001');

        Test.startTest();
        PromoEnrollmentActionController.basicEARUpdates(
            Id.valueOf(eaId), caseId, 'OFFER1', 'PROMO1', null, 'NORMAL1', 'Force Pay', 'Changed to normal', 'E0001');
        Test.stopTest();

        Enrollment_Activity__c ea = [SELECT Req_Reward_Code__c, Req_Tier_Rank__c FROM Enrollment_Activity__c WHERE Id = :eaId];
        System.assertEquals('NORMAL1', ea.Req_Reward_Code__c);
        System.assertEquals(null, ea.Req_Tier_Rank__c, 'The old tier pick must be cleared');
    }
}
