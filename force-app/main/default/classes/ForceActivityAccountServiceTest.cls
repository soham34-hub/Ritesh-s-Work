@IsTest
private class ForceActivityAccountServiceTest {

    // One mock for the three CIF services
    private class CifMock implements HttpCalloutMock, WebServiceMock {
        Integer httpStatus = 200;

        public HttpResponse respond(HttpRequest req) {
            HttpResponse res = new HttpResponse();
            res.setStatusCode(httpStatus);
            res.setBody('{"cifaccounts":['
                + '{"cifStaticKey":35402644,"accountNum":"000001234567890","appCD":"DDA","c2aRltTypCd":"PRI"},'
                + '{"cifStaticKey":35402644,"accountNum":"000001234567890","appCD":"DDA","c2aRltTypCd":"PRI"},'
                + '{"cifStaticKey":35402644,"accountNum":"000009876543210","appCD":"DDA","c2aRltTypCd":"PRI"},'
                + '{"cifStaticKey":35402644,"accountNum":"000005555555555","appCD":"DDA","c2aRltTypCd":"SEC"},'
                + '{"cifStaticKey":35402644,"accountNum":"004111111115995","appCD":"DBT","c2aRltTypCd":"PRI"},'
                + '{"cifStaticKey":35402644,"accountNum":"000000000000960","appCD":"OLB","c2aRltTypCd":"PRI"}]}');
            return res;
        }

        public void doInvoke(Object stub, Object request, Map<String, Object> response, String endpoint, String soapAction,
                             String requestName, String responseNS, String responseName, String responseType) {
            if (request instanceof CIFAccountSearchDefine.AccountSearchRequest_element) {
                CIFAccountSearchDefine.AccountDetails_element owner = new CIFAccountSearchDefine.AccountDetails_element();
                owner.CIFStaticKey = '00077777777';
                CIFAccountSearchDefine.AccountSearchResponse_element searchReply = new CIFAccountSearchDefine.AccountSearchResponse_element();
                searchReply.AccountDetails = new List<CIFAccountSearchDefine.AccountDetails_element>{ owner };
                response.put('response_x', searchReply);
                return;
            }
            Boolean isOwner = ((CIFClientAccountListSchema.CIFAccountListRequest_element) request).CIFStaticKey == '00077777777';
            CIFClientAccountListSchema.CIFAccountListReply_element listReply = new CIFClientAccountListSchema.CIFAccountListReply_element();
            listReply.AccountDetail = new List<CIFClientAccountListSchema.AccountDetail_element>{
                detail('000001234567890', 'ACTIVE', '126', '02/21/2017', 'PRI'),
                detail('000009876543210', 'CLOSED', '194', '04/16/2021', 'PRI'),
                detail('000005555555555', 'ACTIVE', '193', null, isOwner ? 'PRI' : 'SEC')
            };
            response.put('response_x', listReply);
        }

        private CIFClientAccountListSchema.AccountDetail_element detail(String accountNumber, String status, String product,
                                                                        String openDate, String relationship) {
            CIFClientAccountListSchema.AccountDetail_element d = new CIFClientAccountListSchema.AccountDetail_element();
            d.ApplicationCD = 'DDA';
            d.AccountNumber = accountNumber;
            d.AccountStatusDesc = status;
            d.ProductCD = product;
            d.OpenDate = openDate;
            d.Relationship = relationship;
            return d;
        }
    }

    private static Id createCase(String cif, Boolean overrideTicked) {
        // If your org needs more Case fields, copy the Case setup from the existing PromoEnrollmentActionController test class.
        Case c = new Case(
            Subject = 'Force Activity account selection test',
            CIF__c = cif,
            Promotion_CIF__c = '35402644',
            Account_Number__c = '000001234567890',
            Promotion_Account_Status__c = 'ACTIVE',
            Promotion_Account_Product_Code__c = '126',
            Force_Status_Active__c = overrideTicked
        );
        insert c;
        return c.Id;
    }

    private static void setMocks(CifMock mock) {
        Test.setMock(HttpCalloutMock.class, mock);
        Test.setMock(WebServiceMock.class, mock);
    }

    private static String save(Id caseId, String transactionType, String selectedAccount) {
        return PromoEnrollmentActionController.saveWithSelectedAccount(
            null, caseId, 'OFFER1', 'PROMO1', null, 'REWARD1', transactionType, 'Test', 'E0001', selectedAccount);
    }

    private static Enrollment_Activity__c getActivity(String eaId) {
        return [SELECT Req_Account__c, Req_Account_Status__c, Req_Product_Code__c, Req_Opening_Date__c, Req_Primary_CIF__c,
                       Req_First_Financial_Activity_Date__c, Req_Account_Cycle_Type__c, Account_Selected__c
                FROM Enrollment_Activity__c WHERE Id = :eaId];
    }

    @IsTest
    static void listHasOnlyAccountsWithFullNumber() {
        Id caseId = createCase('35402644', false);
        setMocks(new CifMock());

        Test.startTest();
        List<PromoEnrollmentActionController.ComboboxOption> options = PromoEnrollmentActionController.getSelectableAccounts(caseId);
        Test.stopTest();

        System.assertEquals(3, options.size(), 'DBT, OLB and the repeated account are not in the list');
        System.assertEquals('1234567890 - DDA', options[0].label);
        System.assertEquals('1234567890::DDA', options[0].value);
        System.assertEquals('1234567890', options[0].name);
    }

    @IsTest
    static void listIsEmptyWhenCaseHasNoCif() {
        Id caseId = createCase(null, false);
        setMocks(new CifMock());

        Test.startTest();
        System.assertEquals(0, PromoEnrollmentActionController.getSelectableAccounts(caseId).size());
        Test.stopTest();
    }

    @IsTest
    static void listShowsErrorWhenCifFails() {
        Id caseId = createCase('35402644', false);
        CifMock mock = new CifMock();
        mock.httpStatus = 500;
        setMocks(mock);
        Boolean failed = false;

        Test.startTest();
        try {
            PromoEnrollmentActionController.getSelectableAccounts(caseId);
        } catch (AuraHandledException e) {
            failed = true;
        }
        Test.stopTest();

        System.assert(failed, 'The user must see an error when CIF does not answer');
    }

    @IsTest
    static void selectedAccountIsSavedAndKeptOnLaterUpdates() {
        Id caseId = createCase('35402644', false);
        setMocks(new CifMock());

        Test.startTest();
        String eaId = save(caseId, 'Force Pay', '9876543210::DDA');
        Test.stopTest();

        Enrollment_Activity__c ea = getActivity(eaId);
        System.assertEquals('9876543210', ea.Req_Account__c, 'Selected account without leading zeros');
        System.assertEquals('CLOSED', ea.Req_Account_Status__c);
        System.assertEquals('194', ea.Req_Product_Code__c);
        System.assertEquals(Date.newInstance(2021, 4, 16), ea.Req_Opening_Date__c);
        System.assertEquals(Date.newInstance(2021, 4, 16), ea.Req_First_Financial_Activity_Date__c);
        System.assertEquals('35402644', ea.Req_Primary_CIF__c);
        System.assertEquals('CALENDAR', ea.Req_Account_Cycle_Type__c);
        System.assertEquals(true, ea.Account_Selected__c);

        // Submit and the Zafin response update the same record
        update new Enrollment_Activity__c(Id = eaId, Zafin_Request__c = 'Sent');
        ea = getActivity(eaId);
        System.assertEquals('9876543210', ea.Req_Account__c, 'The Case account must not replace the selected account');
        System.assertEquals('CLOSED', ea.Req_Account_Status__c);
    }

    @IsTest
    static void overrideWorksOnSelectedAccountOnly() {
        Id caseId = createCase('35402644', true);
        setMocks(new CifMock());
        Boolean canOverride = PromoEnrollmentActionController.runingUserProfileAndPermissionSets().submitButton;

        Test.startTest();
        String eaId = save(caseId, 'Reward Reversal', '9876543210::DDA');
        Test.stopTest();

        System.assertEquals(canOverride ? 'ACTIVE' : 'CLOSED', getActivity(eaId).Req_Account_Status__c);
    }

    @IsTest
    static void overrideIsNotUsedForForceUnenroll() {
        Id caseId = createCase('35402644', true);
        setMocks(new CifMock());

        Test.startTest();
        String eaId = save(caseId, 'Force Unenroll', '9876543210::DDA');
        Test.stopTest();

        System.assertEquals('CLOSED', getActivity(eaId).Req_Account_Status__c);
    }

    @IsTest
    static void primaryCifComesFromThePrimaryOwner() {
        Id caseId = createCase('35402644', false);
        setMocks(new CifMock());

        Test.startTest();
        String eaId = save(caseId, 'Force Enroll', '5555555555::DDA');
        Test.stopTest();

        Enrollment_Activity__c ea = getActivity(eaId);
        System.assertEquals('77777777', ea.Req_Primary_CIF__c, 'The client is not the primary owner of this account');
        System.assertEquals(null, ea.Req_Opening_Date__c, 'CIF sent no open date');
    }

    @IsTest
    static void saveIsStoppedForMissingOrUnknownAccount() {
        Id caseId = createCase('35402644', false);
        setMocks(new CifMock());
        Integer errors = 0;

        Test.startTest();
        for (String selectedAccount : new List<String>{ '', '1111111111::DDA' }) {
            try {
                save(caseId, 'Force Pay', selectedAccount);
            } catch (AuraHandledException e) {
                errors++;
            }
        }
        Test.stopTest();

        System.assertEquals(2, errors);
        System.assertEquals(0, [SELECT COUNT() FROM Enrollment_Activity__c WHERE Case_Number__c = :caseId]);
    }

    @IsTest
    static void oldSaveStillUsesTheCaseAccount() {
        Id caseId = createCase('35402644', false);

        Test.startTest();
        String eaId = PromoEnrollmentActionController.basicEARUpdates(
            null, caseId, 'OFFER1', 'PROMO1', null, 'REWARD1', 'Force Pay', 'Test', 'E0001');
        Test.stopTest();

        Enrollment_Activity__c ea = getActivity(eaId);
        System.assertEquals('1234567890', ea.Req_Account__c);
        System.assertEquals('ACTIVE', ea.Req_Account_Status__c);
        System.assertEquals(false, ea.Account_Selected__c);
    }
}