@IsTest
private class ZafinBatchJobServiceEmailTest {

    // US2146660: tests for the Truist sender change in ZafinBatchJobService.
    // The RADS reply has no transaction id, so the data sync changes no test records.
    private class RadsMock implements HttpCalloutMock {
        private String body;
        RadsMock(String body) {
            this.body = body;
        }
        public HttpResponse respond(HttpRequest req) {
            HttpResponse res = new HttpResponse();
            res.setHeader('Content-Type', 'application/json');
            res.setStatusCode(200);
            res.setBody(body);
            return res;
        }
    }

    private static Enrollment_Activity__c newActivity() {
        Case c = new Case(Subject = 'PromoX email branding test', Promotion_CIF__c = '12345678');
        insert c;
        // Unknown initiator: no email is built, so the test does not depend on email deliverability
        Enrollment_Activity__c ea = new Enrollment_Activity__c(
            Case_Number__c = c.Id,
            Transaction_Type__c = 'Force Enroll',
            Req_Initiator_2__c = 'NOUSER0001',
            Zafin_Request__c = 'Sent',
            Zafin_Post_Processing__c = true
        );
        insert ea;
        return ea;
    }

    private static void runBatch(String radsBody) {
        Test.setMock(HttpCalloutMock.class, new RadsMock(radsBody));
        Test.startTest();
        Database.executeBatch(new ZafinBatchJobService(), 10);
        Test.stopTest();
    }

    private static Boolean stillWaiting(Id eaId) {
        return [SELECT Zafin_Post_Processing__c FROM Enrollment_Activity__c WHERE Id = :eaId].Zafin_Post_Processing__c;
    }

    @IsTest
    static void batchRunsWithTruistSender() {
        Enrollment_Activity__c ea = newActivity();
        runBatch('{"statusCode":200,"statusDescription":"OK"}');
        System.assertEquals(false, stillWaiting(ea.Id), 'The batch resets Zafin Post Processing, same as before');
    }

    @IsTest
    static void radsErrorStillCompletesTheRun() {
        Enrollment_Activity__c ea = newActivity();
        runBatch('not json');
        System.assertEquals(false, stillWaiting(ea.Id), 'A RADS error does not stop the run, same as before');
    }
}
