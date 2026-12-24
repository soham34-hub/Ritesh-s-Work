/*
 * Author : Poorva Sinha And Kajal Singh
 * Date   : 15/10/20202
 * Description : This class perform the webservice call for cif financial acccount search : Service Name - CIFAccountListService
 * Test Class - CIFClientAccountListStubTest
 * Include Mock class - CIFClientAccountListSchemaMock
 * CIF Interim Search M11 2020
*/

public class CIFFinancialAccountListController {

    
    Public Static String currentApexClassName = 'CIFSearchController'; //This constant is used to hold current apex class name
    Public Static Map<String,String> mapCustomMetadata360RecordType; //Map to read CustomMetata Record type names 
    
    // Read channel and userid values from CIF callout config metadata 
    Public Static Map<String,String> mapCIFConfigMetadata = Client360Utility.getCIFConfigMetadataMapFields();
    Public Static String ChannelUserID = mapCIFConfigMetadata.get('ChannelUserID');
    Public Static String Channel =  mapCIFConfigMetadata.get('Channel');
   
    @AuraEnabled(cacheable=true)
    public static CIFClientAccountListSchema.CIFAccountListReply_element retrieveCIFFinancialAccount(string strCIFStaticKey)
    {
        CIFClientAccountListSchema.CIFAccountListRequest_element request = new CIFClientAccountListSchema.CIFAccountListRequest_element();
        request.CIFStaticKey= strCIFStaticKey;//Only static key and Channel indicator are required for this callout. 
        request.ChannelInd = Channel;
        request.UserID = ChannelUserID;
        request.CIFShortName ='';
        request.FormatPhoneInd ='';
        request.BankNum = '' ;
        request.ApplicationCD = '';
        request.AccountNum = '';
        request.DetailCategoryInd = '';
        system.debug('CIF FinancialAccount List Request========' + request);
        CIFClientAccountListSchema.CIFAccountListReply_element response =  new CIFClientAccountListSchema.CIFAccountListReply_element();
        try{
            CIFClientAccountListStub.SOAPEventSource stub = CIFUtility.getCIFFinancialAccountListService();
            response = new CIFClientAccountListSchema.CIFAccountListReply_element();
            response = stub.CIFAccountListOperation( request.ChannelInd,request.UserID,request.CIFShortName,request.CIFStaticKey,request.FormatPhoneInd, request.BankNum, request.ApplicationCD,request.AccountNum,request.DetailCategoryInd);
            //system.debug('CIF FinancialAccount List Response======' + response); 
        }Catch(Exception ex)
        {
                System.debug('Exception on Client Profile Callout for FRANK========'+ex.getMessage());
        }
        return response;
    }
    
    Public static Map<String, Object> cifAccountApi(String CIFKey)
    {
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        Map<String, Object> responseMap= new Map<String, Object>();

        req.setEndpoint('callout:CIFAllAccounts/tdv1/salesforceproxysb/v1.0/cifaccountsapi/cifaccountsapi');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');
        req.setHeader('Accept', 'application/json');
        Map<String, Object> requestBody = new Map<String, Object>();
        requestBody.put('searchType', 'C');
        requestBody.put('accountNum', 'null');
        requestBody.put('appCD', '');
        requestBody.put('cifStaticKey',Integer.valueOf(CIFKey));
        req.setBody(JSON.serialize(requestBody));
        req.setTimeout(120000);
        try 
        {
            HttpResponse res = http.send(req);
            System.debug('STATUS CODE: ' + res.getStatusCode());
            System.debug('RESPONSE   : ' + res.getBody());
            responseMap= (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        } 
        catch (Exception e) 
        {
            System.debug('ERROR: ' + e.getMessage());
        }
        
        return responseMap;
        

    }
    
        //Changes for June 2024
    public static CifservicesEmailupSchemas.ClientEmailContactsResponse_element retrieveEmailForAccount(String CIFKey)
    {
        CifservicesEmailupSchemas.ClientEmailContactsRequest_element request_x = new CifservicesEmailupSchemas.ClientEmailContactsRequest_element();
            request_x.ProgramCode = 'RE';
            request_x.CIFStaticKey = CIFKey;
            request_x.UserID = 'OLBUSER';
            request_x.EmailAddress = '';
            request_x.PrimaryIndicator = 'Y';
            request_x.SourceChannel = '';
            request_x.ValidationCode = '';
            request_x.ValidationChannel = '';
            request_x.HighPriorityEmailInd = '';
            request_x.MarketingOptionsCode = '';
            request_x.EmailStatusCode = '';
            request_x.EmailID = '';
        system.debug('CIF Email Address Request========' + request_x);
        CifservicesEmailupSchemas.ClientEmailContactsResponse_element response =  new CifservicesEmailupSchemas.ClientEmailContactsResponse_element();
        try{
            CifservicesEmailupStub.ClientEmailContactsEndpoint1 stub = CIFUtility.getEmailForAccountService();
            response = new CifservicesEmailupSchemas.ClientEmailContactsResponse_element();
            response = stub.ClientEmailContacts(request_x.ProgramCode,request_x.CIFStaticKey,request_x.UserID,request_x.EmailAddress,request_x.PrimaryIndicator,request_x.SourceChannel,request_x.ValidationCode,request_x.ValidationChannel,request_x.HighPriorityEmailInd,request_x.MarketingOptionsCode,request_x.EmailStatusCode,request_x.EmailID);
            system.debug('CIF Email Response======' + response); 
        }Catch(Exception ex)
        {
                System.debug('Exception on Client Email Callout ========'+ex.getMessage());
        }
        return response;
    }
    
        
    //***************************************************************************************************
    // Alternate Adress API Service
    //***************************************************************************************************
    //Changes for June 2024
    public static CifservicesAltAddressSchemas.AltAddressServiceReply_element retrieveAccountAltAddress(String AccoutNumber, String ApplicationCd, string BankNumber)
    {
        CifservicesAltAddressSchemas.AltAddressServiceRequest_element request_x = new CifservicesAltAddressSchemas.AltAddressServiceRequest_element();
            request_x.ChannelInd = Channel;
            request_x.UserID = ChannelUserID;
            request_x.CIFStaticKey = '';
            request_x.CIFShortName = '';
            request_x.CustBankNum = String.valueOf('0000' + BankNumber).right(4);
            request_x.CustBranchNum = '';
            request_x.CustApplicationCode = ApplicationCd;
            request_x.CustAccountNumber = AccoutNumber;
            request_x.ActionInd = 'View';
            request_x.CustomerAddress = new CifservicesAltAddressSchemas.CustomerAddress_element();
            request_x.InquiryLevel = '';
            request_x.tsys_client_id = '';
            request_x.tsys_account_id = '';
            request_x.tsys_customer_id = '';
            CifservicesAltAddressSchemas.AltAddressServiceReply_element response_x;

        system.debug('CIF Alternate Address Request========' + request_x);
        CifservicesAltAddressSchemas.AltAddressServiceReply_element response =  new CifservicesAltAddressSchemas.AltAddressServiceReply_element ();
        try{
            CifservicesAltAddressStub.SOAPEventSource stub = CIFUtility.getAltAddrForAccountService();
            response = new CifservicesAltAddressSchemas.AltAddressServiceReply_element();
            response = stub.AltAddressOperation(request_x.ChannelInd,request_x.UserID,request_x.CIFStaticKey,request_x.CIFShortName,request_x.CustBankNum,request_x.CustBranchNum,request_x.CustApplicationCode,request_x.CustAccountNumber,request_x.ActionInd,request_x.CustomerAddress,request_x.InquiryLevel,request_x.tsys_client_id,request_x.tsys_account_id,request_x.tsys_customer_id);
            system.debug('CIF Alternate addrs API Response Response======' + response); 
        }Catch(Exception ex)
        {
                System.debug('Exception CIF Alternate addrs API error ========'+ex.getMessage());
        }
        return response;
    }
    //Changes for June 2024
    
}