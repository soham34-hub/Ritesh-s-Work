@IsTest
private class PromoXThreeTierOption1Test {

    private static Id createCase() {
        // If your org needs more Case fields, copy the Case setup from the existing PromotionDataCapture test class.
        Case c = new Case(Subject = 'Three-tier test', Promotion_CIF__c = '54361536');
        insert c;
        return c.Id;
    }

    // Option 1 staging data: per tier one reward, one account, one Condition, one Rule Set, two rules with one progress each
    private static Id createStaging() {
        API_RADS_Transaction_Log__c log = new API_RADS_Transaction_Log__c();
        insert log;

        API_Promotion_Enrollment__c enr = new API_Promotion_Enrollment__c(
            API_RADS_Transaction_Log__c = log.Id, CIF__c = '54361536',
            Offer_Code__c = '8893466', Offer_Name__c = 'SIT Consumer 3TIER Offer', Offer_Prefix__c = 'TIER');
        insert enr;

        List<API_Promotion_Rewards__c> rewards = new List<API_Promotion_Rewards__c>();
        for (Integer t = 1; t <= 3; t++) {
            rewards.add(new API_Promotion_Rewards__c(
                API_Promotion_Enrollment__c = enr.Id, API_RADS_Transaction_Log__c = log.Id,
                Reward_Code__c = '1-CashBonus', Reward_Name__c = 'Cashbonus Reward',
                Tier_Rank__c = t, Tier_Header__c = 'Earn ' + (t * 100)));
        }
        insert rewards;

        List<API_Account__c> accounts = new List<API_Account__c>();
        for (API_Promotion_Rewards__c rw : rewards) {
            accounts.add(new API_Account__c(
                API_Promotion_Rewards__c = rw.Id, API_RADS_Transaction_Log__c = log.Id,
                Last_4__c = '8862', Account_Type__c = 'DDA'));
        }
        insert accounts;

        List<API_Promotion_Conditions__c> conditions = new List<API_Promotion_Conditions__c>();
        for (Integer i = 0; i < 3; i++) {
            conditions.add(new API_Promotion_Conditions__c(
                API_Account__c = accounts[i].Id, API_RADS_Transaction_Log__c = log.Id,
                Condition_Code__c = 'TIER-' + (i + 1), Condition_Name__c = 'Earn ' + ((i + 1) * 100)));
        }
        insert conditions;

        List<API_Promotion_Rule_Set__c> ruleSets = new List<API_Promotion_Rule_Set__c>();
        for (Integer i = 0; i < 3; i++) {
            ruleSets.add(new API_Promotion_Rule_Set__c(
                API_Promotion_Conditions__c = conditions[i].Id, API_RADS_Transaction_Log__c = log.Id,
                Rule_Set_Code__c = 'TIER-' + (i + 1)));
        }
        insert ruleSets;

        List<API_Promotion_Rules__c> rules = new List<API_Promotion_Rules__c>();
        for (Integer i = 0; i < 3; i++) {
            for (String code : new List<String>{ 'DEPOSIT', 'MAINTAIN' }) {
                rules.add(new API_Promotion_Rules__c(
                    API_Promotion_Rule_Set__c = ruleSets[i].Id, API_RADS_Transaction_Log__c = log.Id,
                    Rule_Code__c = code, Rule_Name__c = code, Progress_Type__c = 'standard',
                    Rule_Order__c = i + 1));
            }
        }
        insert rules;

        List<API_Promotion_Rule_Progress__c> progress = new List<API_Promotion_Rule_Progress__c>();
        for (API_Promotion_Rules__c ru : rules) {
            progress.add(new API_Promotion_Rule_Progress__c(
                API_Promotion_Rules__c = ru.Id, API_RADS_Transaction_Log__c = log.Id,
                Actual_Value__c = '0', Rule_Pass_Flag__c = 'N'));
        }
        insert progress;

        return log.Id;
    }

    @IsTest
    static void refreshTwiceKeepsOneRewardPerTierAndNoDuplicateRules() {
        Id caseId = createCase();
        Id logId = createStaging();

        Test.startTest();
        // Refresh / Case creation path
        PromotionDataCapture.processRecords(new Case(Id = caseId), logId);
        // Batch path on the same data must update, not duplicate
        PromotionDataSyncService.bulkProcess(new List<Case>{ new Case(Id = caseId) }, new Map<Id,String>{ caseId => logId });
        Test.stopTest();

        List<Promotion_Rewards__c> prws = [SELECT Id, Tier_Rank__c, Tier_Header__c FROM Promotion_Rewards__c
                                           WHERE Case_Number__c = :caseId ORDER BY Tier_Rank__c];
        System.assertEquals(3, prws.size(), 'One reward per tier');
        System.assertEquals(1, prws[0].Tier_Rank__c.intValue());
        System.assertEquals(3, prws[2].Tier_Rank__c.intValue());
        System.assertEquals('Earn 100', prws[0].Tier_Header__c);

        List<Promotion_Rule__c> savedRules = [
            SELECT Id, Rule_Order__c,
                   Promotion_Rule_Set__r.Promotion_Condition__r.Promotion_Account__r.Promotion_Rewards__r.Tier_Rank__c
            FROM Promotion_Rule__c WHERE Case_Number__c = :caseId];
        System.assertEquals(6, savedRules.size(), 'Two rules per tier, no duplicates after the second run');
        for (Promotion_Rule__c ru : savedRules) {
            System.assertEquals(ru.Rule_Order__c,
                ru.Promotion_Rule_Set__r.Promotion_Condition__r.Promotion_Account__r.Promotion_Rewards__r.Tier_Rank__c,
                'Each rule must sit under its own tier');
        }
        System.assertEquals(6, [SELECT COUNT() FROM Promotion_Rule_Progress__c WHERE Case_Number__c = :caseId]);
    }

    @IsTest
    static void rewardsTabAndAccountTransactionsShowEachTier() {
        Id caseId = createCase();
        Id logId = createStaging();
        PromotionDataCapture.processRecords(new Case(Id = caseId), logId);

        Test.startTest();
        PromoXRewardsController.RewardData tree = PromoXRewardsController.CreateRewardStructure(caseId);
        List<PromoXAccountTransactionsController.RewardTransactions> tabs =
            PromoXAccountTransactionsController.getRewardTransactions(caseId);
        Test.stopTest();

        System.assertEquals(3, tree.rewardList.size());
        for (PromoXRewardsController.RewardAccountGroupingData rag : tree.rewardList) {
            System.assertEquals(1, rag.accountList[0].conditionList.size(), 'One condition per tier');
            System.assertEquals(2, rag.accountList[0].conditionList[0].ruleSetList[0].rulesList.size(), 'Two rules per tier');
        }

        System.assertEquals(3, tabs.size());
        Set<String> labels = new Set<String>();
        for (PromoXAccountTransactionsController.RewardTransactions rt : tabs) {
            labels.add(rt.label);
        }
        System.assert(labels.contains('Cashbonus Reward Tier 1'), 'Label must include the tier');
        System.assert(labels.contains('Cashbonus Reward Tier 3'), 'Label must include the tier');
    }
}
