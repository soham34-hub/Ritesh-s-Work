@IsTest
private class ForceActivityPaymentServiceTest {

    // CIF account list with one account of the client
    private class CifMock implements WebServiceMock {
        public void doInvoke(Object stub, Object request, Map<String, Object> response, String endpoint, String soapAction,
                             String requestName, String responseNS, String responseName, String responseType) {
            CIFClientAccountListSchema.AccountDetail_element detail = new CIFClientAccountListSchema.AccountDetail_element();
            detail.ApplicationCD = 'DDA';
            detail.AccountNumber = '000001234567890';
            detail.AccountStatusDesc = 'ACTIVE';
            detail.ProductCD = '126';
            detail.OpenDate = '02/21/2017';
            detail.Relationship = 'PRI';
            CIFClientAccountListSchema.CIFAccountListReply_element reply = new CIFClientAccountListSchema.CIFAccountListReply_element();
            reply.AccountDetail = new List<CIFClientAccountListSchema.AccountDetail_element>{ detail };
            response.put('response_x', reply);
        }
    }

    private static Id createCase() {
        // If your org needs more Case fields, copy the Case setup from the existing PromoEnrollmentActionController test class.
        Case c = new Case(
            Subject = 'Force Activity payment test',
            CIF__c = '35402644',
            Promotion_CIF__c = '35402644',
            Account_Number__c = '000001234567890'
        );
        insert c;
        return c.Id;
    }

    private static Id createReward(Id caseId, String rewardCode, Decimal tierRank, Decimal amount) {
        Promotion_Enrollment__c offer = new Promotion_Enrollment__c(Case_Number__c = caseId, Offer_Code__c = 'OFFER1', Offer_Name__c = 'Test offer');
        insert offer;
        Promotion_Rewards__c reward = new Promotion_Rewards__c(
            Promotion_Enrollment_Number__c = offer.Id,
            Reward_Code__c = rewardCode,
            Reward_Name__c = 'Test reward',
            Tier_Rank__c = tierRank,
            Reward_Payment_Amount__c = amount
        );
        insert reward;
        return reward.Id;
    }

    private static String save(Id caseId, String transactionType, Id rewardId, Boolean isOverride, Decimal amount, String comments) {
        Test.setMock(WebServiceMock.class, new CifMock());
        return PromoEnrollmentActionController.saveWithPaymentAmount(
            null, caseId, 'OFFER1', null, null, 'REWARD1', transactionType, comments, 'E0001', '1234567890::DDA',
            rewardId, isOverride, amount);
    }

    private static Enrollment_Activity__c getActivity(String eaId) {
        return [SELECT Req_Source_Amount__c, Req_Reward_Value__c, Payment_Override__c, Req_Comments__c, Req_Account__c,
                       Req_Offer_Code__c, Req_Reward_Code__c, Transaction_Type__c
                FROM Enrollment_Activity__c WHERE Id = :eaId];
    }

    // Returns the message of the error, or null when there is no error
    private static String getPaymentError(Id caseId, String offerCode, String rewardCode, Id rewardId,
                                          Boolean isOverride, Decimal amount, String comments) {
        try {
            ForceActivityPaymentService.getPayment(caseId, offerCode, rewardCode, rewardId, isOverride, amount, comments);
        } catch (AuraHandledException e) {
            return e.getMessage();
        }
        return null;
    }

    @IsTest
    static void radsAmountOfTheRewardIsReturned() {
        Id caseId = createCase();
        Id rewardId = createReward(caseId, 'REWARD1', null, 300);

        System.assert(PromoEnrollmentActionController.getRadsPaymentAmount(caseId, rewardId) == 300);
    }

    @IsTest
    static void radsAmountIsSavedWithoutOverride() {
        Id caseId = createCase();
        Id rewardId = createReward(caseId, 'REWARD1', null, 300);

        Test.startTest();
        // The amount is ignored, because the override is not selected
        String eaId = save(caseId, 'Force Pay', rewardId, false, 999, null);
        Test.stopTest();

        Enrollment_Activity__c ea = getActivity(eaId);
        System.assert(ea.Req_Source_Amount__c == 300);
        System.assertEquals(null, ea.Req_Reward_Value__c, 'Blank without the override, so Zafin uses the default amount');
        System.assertEquals(false, ea.Payment_Override__c);
        System.assertEquals('1234567890', ea.Req_Account__c);
        System.assertEquals('OFFER1', ea.Req_Offer_Code__c);
        System.assertEquals('REWARD1', ea.Req_Reward_Code__c);
    }

    @IsTest
    static void overrideIsSavedAndKeptAfterSubmit() {
        Id caseId = createCase();
        Id rewardId = createReward(caseId, 'REWARD1', null, 300);
        // Only a Reviewer, an Approver or a System Administrator can override
        Boolean canOverride = PromoEnrollmentActionController.runingUserProfileAndPermissionSets().saveButton;
        String eaId;

        Test.startTest();
        try {
            eaId = save(caseId, 'Reward Reversal', rewardId, true, 125.50, 'Partial reversal');
        } catch (AuraHandledException e) {
            System.assertEquals(false, canOverride, 'A user who can save can also override');
        }
        Test.stopTest();

        if (!canOverride) {
            System.assertEquals(null, eaId);
            return;
        }
        // Submit and the Zafin response update the same record
        update new Enrollment_Activity__c(Id = eaId, Zafin_Request__c = 'Sent');
        Enrollment_Activity__c ea = getActivity(eaId);
        System.assert(ea.Req_Source_Amount__c == 300, 'RADS amount');
        System.assert(ea.Req_Reward_Value__c == 125.50, 'Amount entered by the user');
        System.assertEquals(true, ea.Payment_Override__c);
        System.assertEquals('Partial reversal', ea.Req_Comments__c);
        System.assertEquals('Reward Reversal', ea.Transaction_Type__c);
    }

    @IsTest
    static void overrideNeedsAmountAndComments() {
        Id caseId = createCase();
        Id rewardId = createReward(caseId, 'REWARD1', null, 300);

        System.assertEquals('Please enter the payment amount.',
            getPaymentError(caseId, 'OFFER1', 'REWARD1', rewardId, true, null, 'Reason'));
        System.assertEquals('Comments are required when the payment amount is overridden.',
            getPaymentError(caseId, 'OFFER1', 'REWARD1', rewardId, true, 50, ' '));
        System.assertEquals(null, getPaymentError(caseId, 'OFFER1', 'REWARD1', rewardId, true, 50, 'Reason'));
    }

    @IsTest
    static void missingRadsAmountNeedsTheOverride() {
        Id caseId = createCase();
        Id rewardId = createReward(caseId, 'REWARD1', null, null);

        System.assertEquals('RADS has no payment amount for this reward. Please use Override Payment Amount.',
            getPaymentError(caseId, 'OFFER1', 'REWARD1', rewardId, false, null, null));

        ForceActivityPaymentService.Payment payment =
            ForceActivityPaymentService.getPayment(caseId, 'OFFER1', 'REWARD1', rewardId, true, 50, 'Reason');
        System.assertEquals(null, payment.sourceAmount);
        System.assert(payment.requestedAmount == 50);
        System.assertEquals(true, payment.isOverride);
    }

    @IsTest
    static void rewardMustMatchTheCaseOfferAndTier() {
        Id caseId = createCase();
        Id rewardId = createReward(caseId, 'REWARD1', 2, 300);
        Id otherCaseId = createCase();

        System.assertEquals(null, getPaymentError(caseId, 'OFFER1', 'REWARD1::2', rewardId, false, null, null));
        String mismatch = 'The reward does not match the selected offer. Please select the reward again.';
        System.assertEquals(mismatch, getPaymentError(caseId, 'OFFER1', 'REWARD1::1', rewardId, false, null, null));
        System.assertEquals(mismatch, getPaymentError(caseId, 'OFFER2', 'REWARD1::2', rewardId, false, null, null));
        String notFound = 'The reward was not found. Please refresh the page and select the reward again.';
        System.assertEquals(notFound, getPaymentError(otherCaseId, 'OFFER1', 'REWARD1::2', rewardId, false, null, null));
        System.assertEquals(notFound, getPaymentError(caseId, 'OFFER1', 'REWARD1::2', null, false, null, null));
    }

    @IsTest
    static void forceEnrollHasNoPaymentAmount() {
        Id caseId = createCase();

        Test.startTest();
        String eaId = save(caseId, 'Force Enroll', null, false, null, null);
        Test.stopTest();

        Enrollment_Activity__c ea = getActivity(eaId);
        System.assertEquals(null, ea.Req_Source_Amount__c);
        System.assertEquals(null, ea.Req_Reward_Value__c);
        System.assertEquals(false, ea.Payment_Override__c);
    }
}