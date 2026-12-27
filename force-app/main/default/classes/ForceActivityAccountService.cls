/*
 * US2230811 (DR-4350-4) - Account Selection in Force Activity
 * getSelectableAccounts : accounts of the client, with the same source and rules as Select Account on the Case page
 * getSelectedAccount    : status, product code, open date and primary CIF of the selected account
 * There is no DML in this class. The callouts must run before the Enrollment Activity is saved.
 * Test class: ForceActivityAccountServiceTest
 */
public with sharing class ForceActivityAccountService {

    private static final String SEPARATOR = '::';

    public class SelectedAccount {
        public String accountNumber;
        public String accountType;
        public String status;
        public String productCode;
        public Date openDate;
        public String primaryCif;
    }

    // Accounts for the Select Account list. Value = "accountNumber::accountType"
    public static List<PromoEnrollmentActionController.ComboboxOption> getSelectableAccounts(Id caseId) {
        List<PromoEnrollmentActionController.ComboboxOption> options = new List<PromoEnrollmentActionController.ComboboxOption>();
        Case c = getCase(caseId);
        if (String.isBlank(c.CIF__c)) {
            return options;
        }

        // Hide the types that the Case page removes, and the types with only the last 4 digits (Zafin needs the full number)
        Set<String> hiddenTypes = new Set<String>();
        for (Account_Mapping_for_CIF__mdt mapping : [SELECT DeveloperName, isRemove__c, isFourDigits__c FROM Account_Mapping_for_CIF__mdt]) {
            if (mapping.isRemove__c == true || mapping.isFourDigits__c == true) {
                hiddenTypes.add(mapping.DeveloperName);
            }
        }

        Set<String> addedValues = new Set<String>();
        for (CIFSearchClient_Controller.CifAccount cifAccount : callAccountList(c.CIF__c)) {
            if (String.isBlank(cifAccount.accountNum) || String.isBlank(cifAccount.appCD) || hiddenTypes.contains(cifAccount.appCD)) {
                continue;
            }
            String accountNumber = PromoEnrollmentActionController.dropLeadingZeros(cifAccount.accountNum);
            String value = accountNumber + SEPARATOR + cifAccount.appCD;
            if (addedValues.add(value)) {
                options.add(new PromoEnrollmentActionController.ComboboxOption(
                    accountNumber + ' - ' + cifAccount.appCD, value, cifAccount.appCD, accountNumber));
            }
        }
        return options;
    }

    // Details of the selected account, read again from CIF. This also checks that the account belongs to the client.
    public static SelectedAccount getSelectedAccount(Id caseId, String selectedValue) {
        if (String.isBlank(selectedValue)) {
            throw userError('Please select an account.');
        }
        Case c = getCase(caseId);
        String accountNumber = PromoEnrollmentActionController.dropLeadingZeros(selectedValue.substringBefore(SEPARATOR));
        String accountType = selectedValue.substringAfter(SEPARATOR);

        CIFClientAccountListSchema.AccountDetail_element detail = findAccount(c.CIF__c, accountNumber, accountType);
        if (detail == null) {
            throw userError('The details of the selected account were not found in CIF. Please try again or select another account.');
        }

        SelectedAccount selected = new SelectedAccount();
        selected.accountNumber = accountNumber;
        selected.accountType = detail.ApplicationCD;
        selected.status = detail.AccountStatusDesc;
        selected.productCode = detail.ProductCD;
        selected.openDate = toDate(detail.OpenDate);
        selected.primaryCif = findPrimaryCif(c, detail, accountNumber, accountType);
        if (String.isBlank(selected.primaryCif)) {
            throw userError('The primary CIF of the selected account was not found. Please try again or select another account.');
        }
        return selected;
    }

    private static Case getCase(Id caseId) {
        return [SELECT Id, CIF__c, Account_Number__c, Promotion_CIF__c FROM Case WHERE Id = :caseId LIMIT 1];
    }

    // Same service as Select Account on the Case page (CIFSearchClient_Controller)
    private static List<CIFSearchClient_Controller.CifAccount> callAccountList(String cif) {
        try {
            HttpRequest req = new HttpRequest();
            req.setEndpoint('callout:CIFAllAccounts/' + Client360Utility.getCIFConfigMetadataMapFields().get('CIFAllAccountService'));
            req.setMethod('POST');
            req.setHeader('Content-Type', 'application/json');
            req.setHeader('Accept', 'application/json');
            req.setTimeout(60000);
            Map<String, Object> requestBody = new Map<String, Object>();
            requestBody.put('searchType', 'C');
            requestBody.put('accountNum', 'null');
            requestBody.put('appCD', '');
            requestBody.put('cifStaticKey', Integer.valueOf(cif));
            req.setBody(JSON.serialize(requestBody));

            HttpResponse res = new Http().send(req);
            if (res.getStatusCode() == 200) {
                CIFSearchClient_Controller.CifResponse reply =
                    (CIFSearchClient_Controller.CifResponse) JSON.deserialize(res.getBody(), CIFSearchClient_Controller.CifResponse.class);
                if (reply != null && reply.cifaccounts != null) {
                    return reply.cifaccounts;
                }
                return new List<CIFSearchClient_Controller.CifAccount>();
            }
            System.debug('ForceActivityAccountService account list status: ' + res.getStatusCode());
        } catch (Exception e) {
            System.debug('ForceActivityAccountService account list error: ' + e.getMessage());
        }
        throw userError('The accounts could not be loaded from CIF. Please close the form and try again.');
    }

    private static CIFClientAccountListSchema.AccountDetail_element findAccount(String cif, String accountNumber, String accountType) {
        if (String.isBlank(cif)) {
            return null;
        }
        CIFClientAccountListSchema.CIFAccountListReply_element reply = CIFFinancialAccountListController.retrieveCIFFinancialAccount(cif);
        if (reply == null || reply.AccountDetail == null) {
            return null;
        }
        for (CIFClientAccountListSchema.AccountDetail_element detail : reply.AccountDetail) {
            if (String.isNotBlank(detail.AccountNumber)
                    && PromoEnrollmentActionController.dropLeadingZeros(detail.AccountNumber) == accountNumber
                    && (String.isBlank(accountType) || detail.ApplicationCD == accountType)) {
                return detail;
            }
        }
        return null;
    }

    // Same rule as ResolvePrimaryCIF (PRI / PRIMARY), but the Case is not updated
    private static String findPrimaryCif(Case c, CIFClientAccountListSchema.AccountDetail_element detail, String accountNumber, String accountType) {
        if (isPrimary(detail)) {
            return PromoEnrollmentActionController.dropLeadingZeros(c.CIF__c);
        }
        // Case account: the primary CIF is already on the Case
        if (String.isNotBlank(c.Promotion_CIF__c) && String.isNotBlank(c.Account_Number__c)
                && PromoEnrollmentActionController.dropLeadingZeros(c.Account_Number__c) == accountNumber) {
            return PromoEnrollmentActionController.dropLeadingZeros(c.Promotion_CIF__c);
        }
        try {
            ResolvePrimaryCIF resolver = new ResolvePrimaryCIF();
            resolver.findRelatedAccountElements(detail.AccountNumber);
            if (resolver.accountResults != null && resolver.accountResults.AccountDetails != null) {
                for (CIFAccountSearchDefine.AccountDetails_element owner : resolver.accountResults.AccountDetails) {
                    CIFClientAccountListSchema.AccountDetail_element ownerDetail = findAccount(owner.CIFStaticKey, accountNumber, accountType);
                    if (ownerDetail != null && isPrimary(ownerDetail)) {
                        return PromoEnrollmentActionController.dropLeadingZeros(owner.CIFStaticKey);
                    }
                }
            }
        } catch (Exception e) {
            System.debug('ForceActivityAccountService primary CIF error: ' + e.getMessage());
        }
        return null;
    }

    private static Boolean isPrimary(CIFClientAccountListSchema.AccountDetail_element detail) {
        return detail.Relationship == 'PRI' || detail.RelationshipDesc == 'PRIMARY';
    }

    // CIF sends MM/DD/YYYY. Some account types have no open date.
    private static Date toDate(String cifDate) {
        if (String.isBlank(cifDate)) {
            return null;
        }
        List<String> parts = cifDate.trim().split('/');
        if (parts.size() != 3 || !parts[0].isNumeric() || !parts[1].isNumeric() || !parts[2].isNumeric() || Integer.valueOf(parts[2]) == 0) {
            return null;
        }
        return Date.newInstance(Integer.valueOf(parts[2]), Integer.valueOf(parts[0]), Integer.valueOf(parts[1]));
    }

    private static AuraHandledException userError(String message) {
        AuraHandledException e = new AuraHandledException(message);
        e.setMessage(message);
        return e;
    }
}