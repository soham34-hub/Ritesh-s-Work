/*
 * US2230831 (DR-4350-5) - Payment amount and override for Force Pay and Reward Reversal
 * US2230833 (DR-4350-6) - Source amount, requested amount and override indicator kept on the Enrollment Activity
 * getRadsAmount : current RADS payment amount of one reward (Reward_Payment_Amount__c, same as the Rewards tab)
 * getPayment    : checks the entries and returns the amounts to save
 * There is no DML in this class.
 * Test class: ForceActivityPaymentServiceTest
 */
public with sharing class ForceActivityPaymentService {

    public class Payment {
        public Decimal sourceAmount;
        public Decimal requestedAmount;
        public Boolean isOverride;
    }

    public static Decimal getRadsAmount(Id caseId, Id rewardId) {
        return getReward(caseId, rewardId).Reward_Payment_Amount__c;
    }

    // The RADS amount is read again here, so the saved source amount never comes from the screen
    public static Payment getPayment(Id caseId, String offerCode, String selectedRewardCode, Id rewardId,
                                     Boolean overridePayment, Decimal requestedAmount, String comments) {
        Promotion_Rewards__c reward = getReward(caseId, rewardId);

        // The screen uses "rewardCode" or "rewardCode::tierRank"
        String rewardValue = reward.Reward_Code__c;
        if (reward.Tier_Rank__c != null) {
            rewardValue += '::' + reward.Tier_Rank__c.intValue();
        }
        if (rewardValue != selectedRewardCode || reward.Promotion_Enrollment_Number__r.Offer_Code__c != offerCode) {
            throw userError('The reward does not match the selected offer. Please select the reward again.');
        }

        Payment result = new Payment();
        result.sourceAmount = reward.Reward_Payment_Amount__c;
        result.isOverride = overridePayment == true;
        if (result.isOverride) {
            if (requestedAmount == null) {
                throw userError('Please enter the payment amount.');
            }
            if (String.isBlank(comments)) {
                throw userError('Comments are required when the payment amount is overridden.');
            }
            result.requestedAmount = requestedAmount;
        } else if (result.sourceAmount == null) {
            throw userError('RADS has no payment amount for this reward. Please use Override Payment Amount.');
        }
        // No override: requestedAmount stays blank, so MuleSoft sends no rewardValue and Zafin uses the default amount, as today
        return result;
    }

    // This also checks that the reward belongs to the Case
    private static Promotion_Rewards__c getReward(Id caseId, Id rewardId) {
        List<Promotion_Rewards__c> rewards = [
            SELECT Id, Reward_Code__c, Tier_Rank__c, Reward_Payment_Amount__c, Promotion_Enrollment_Number__r.Offer_Code__c
            FROM Promotion_Rewards__c
            WHERE Id = :rewardId AND Promotion_Enrollment_Number__r.Case_Number__c = :caseId
            LIMIT 1
        ];
        if (rewards.isEmpty()) {
            throw userError('The reward was not found. Please refresh the page and select the reward again.');
        }
        return rewards[0];
    }

    private static AuraHandledException userError(String message) {
        AuraHandledException e = new AuraHandledException(message);
        e.setMessage(message);
        return e;
    }
}