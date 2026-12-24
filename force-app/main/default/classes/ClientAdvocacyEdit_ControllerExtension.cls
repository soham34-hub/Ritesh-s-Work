@SuppressWarnings('PMD.ApexCRUDViolation')
//Extends keyword added for CMI Release 2015 Iteration2
public with sharing class ClientAdvocacyEdit_ControllerExtension extends CMIBaseClass
{
    
    public final Case cr;
    private ApexPages.StandardController stdcontroller;
    
    private boolean otherHighRiskTerms=false;
    
    
    public boolean renderOtherHighRiskTerms
    {
        get
        {
            return otherHighRiskTerms;
        }
        set
        {
            otherHighRiskTerms=value;
        }
    }
    
    
    
    public String exceptionDispositionValue
    {
        get
        {
            return exceptionDispositionPreviousValue;
        }
        set
        {
            exceptionDispositionPreviousValue=value;
        }
    }  
    
    
    private Boolean optInPreviousValue = false;
    private String referralOptInPrevVal;
    private String exceptionDispositionPreviousValue; 
    
    private String messageForInvestigationDisposition;
    private String messageForInvestigationComments;
    
    private List<ComplianceReferral> complianceReferralRecord=new List<ComplianceReferral>();
    
    
    public string ErrorDisplaySubmitterCategory {get; set;} 
    public string ErrorDisplaySubmitterSubCategory {get; set;}         
    public string ErrorDisplayCatLevel3 {get; set;}
    public String AlertNumber {get; set;}
    public String ownername {get; set;}
    
    public List<ComplianceReferral> assignComplianceReferralRecord
    {
        get
        {
            return complianceReferralRecord;
        }
        set
        {
            complianceReferralRecord=value;
        }
    }
    
    //Manoj reasearch on compliance table
    private List<Compliance_Evaluation_Summary__c> ceSummary=new List<Compliance_Evaluation_Summary__c>();
     public List<Compliance_Evaluation_Summary__c> assignCESummary
    {
        get
        {
            return ceSummary;
        }
        set
        {
            ceSummary=value;
        }
    }
    
    
    private List <SelectOption > options = new List <SelectOption>();
    public List <SelectOption > regLawValues
    {
        get
        {
            return options;
        }
        set
        {
            options=value;
        }
    }
    
    //Changes start for April 2024
    private List <SelectOption > subTopicoptions = new List <SelectOption>();
    public List <SelectOption > subTopicValues
    {
        get
        {
            return subTopicoptions;
        }
        set
        {
            subTopicoptions=value;
        }
    }
    
    
    //Changes End for April 2024
    
    private boolean disableAddButton=false;
    public boolean disableAddButtonValue
    {
        get
        {
            return disableAddButton;
        }
        set
        {
            disableAddButton=value;
        }
    }

    public Boolean makeArcherRequired{get; set;}
    
    //Social Media for CMI May 2021 Release
    /* private boolean socialMediaBypassed=false;
public boolean socialMediaBypassedValue
{
get
{
return socialMediaBypassed;
}
set
{
socialMediaBypassed=value;
}
}
*/
    private boolean prevValueOfExmpComment;
    public boolean previousValueForExempt
    {
        get
        {
            return prevValueOfExmpComment;
        }
        set
        {
            prevValueOfExmpComment=value;
        }
    }
    
    private String catLevel4OldValue;
    private String catLevel5OldValue;
    private Datetime Closeddate;
    private String teammateSearchOldValue;
    public List<String> regLaws = new List<String>();
    private String personAccount; 
    
    //changes for February 2023
    CIFSearchResult fetchCompleteSearchResult = new CIFSearchResult();
    private boolean searchByAccount{get;set;}
    private boolean performCreateAccount = False;
    
    private boolean IsIndividual{get;set;}
    private List<CIFSearchResult> searchResults;
    private string resultsMessage;
    private Integer countOfSearchAttempts=0;  
    private Map<string, CIFSearchResult> resultsMap{get;set;}
    public boolean bypaassClientSearchValue{get;set;}
    private String selectedCIF;
    private String address; 
    private string invocationPoint;
    
    private string accountNumber;
    //This property is used to assign Account Number
    public string assignAccountNumber
    {
        get
        {
            return accountNumber;
        }
        set
        {
            accountNumber=value;
        }
    }
    
    private Arrangement modalStatus;
    public Arrangement assignModalStatus
    {
        get
        {
            return modalStatus;
        }
        set
        {
            modalStatus=value;
        }
    }
    
    private List<Arrangement> arrangements;
    //This property is used to assign arrangements
    public List<Arrangement> assignArrangements
    {
        get
        {
            return arrangements;
        }
        set
        {
            arrangements=value;
        }
    }
    
    private boolean displayCreateComplaintButton;
    //This property is used to assign the property to render the create client button     
    public boolean isCreateButtonDisplayed
    {
        get
        {
            return displayCreateComplaintButton;
        }
        set
        {
            displayCreateComplaintButton=value;
        }
    }
    
    //This property is used to assign invocation Point
    public string assignInvocationPoint
    {
        get
        {
            return invocationPoint;
        }
        set
        {
            invocationPoint=value;    
        }
    }     
    
    
    //This property is used to assign results message
    public string assignResultsMessage
    {
        get
        {
            return resultsMessage;
        }
        set
        {
            resultsMessage=value;
        }
    }
    //changes for February 2023
   
    public string checkStatus; 
    public string checkStatusValue
    {
        get
        {
            return checkStatus;
        }
        set
        {
            checkStatus=value;
        }
    }
    
    private String sectiontoshow;
    public String showSection
    {
        get
        {
            return sectiontoshow;
        }
        set
        {
            sectiontoshow=value;
        }
    }  
    
    
    public ClientAdvocacyEdit_ControllerExtension(ApexPages.StandardController controller)    
    {        
        cr = (Case)controller.getRecord();
        stdcontroller = controller;
        Closeddate=cr.ClosedDate;
        
        string userProfileName = '';        
        try {
            userProfileName = [select u.Profile.Name from User u where u.id = :Userinfo.getUserId()].Profile.Name;
            userProfile = userProfileName;            
        }  catch (dmlexception e) {
            userProfileName = null;
        }        
        
        
        if (userProfileName == 'CRT Quality Assurance Specialist') {
            CRTQualityAssuranceSpecialist = true;
        } 
        
        if (userProfileName == 'CPR Manager' || userProfileName == 'CPR User') {
            CACPRManagerProfile = true;
        }
        
        if(cr.Other_High_Risk_Terms__c!=Null && cr.Other_High_Risk_Terms__c!='')
        {
            otherHighRiskTerms=true;
        }
        else
        {
            otherHighRiskTerms=false;
        }          
        
        if(cr.Exempt_from_CAO_Reporting_Override__c!=Null && cr.Exempt_from_CAO_Reporting_Override__c !='')
        {
            prevValueOfExmpComment =true;
        }
        else
        {
            prevValueOfExmpComment =false;
        }
        
        if (cr.Origin == 'Email' && ( cr.Type == '' || cr.Type == null || cr.Type == '--None--'))
        {
            cr.PCQ_Q1__c = null;
        }
        
        
        if(cr.Compliance_Opt_In__c || (cr.Referral_Opt_In__c != null && cr.Referral_Opt_In__c != ''))
        {
            optInPreviousValue = true;
            if(cr.Referral_Opt_In__c != null && cr.Referral_Opt_In__c != '')    
                referralOptInPrevVal = cr.Referral_Opt_In__c;
        }                
        exceptionDispositionPreviousValue = cr.CL_Exception_Review_Disposition__c;
        complianceReferralRecord=populateCEReferral(cr);
        
        Cases_After_M04_2024__mdt[] casesAfterM042024 = [SELECT DeveloperName, Created_Date__c FROM Cases_After_M04_2024__mdt];
                         
        if (cr.createddate >= casesAfterM042024[0].Created_Date__c)
        {
            sectiontoshow='section2';
        }
        else
        {
            sectiontoshow='section1';
        }
        
        if(complianceReferralRecord.size()==1 && complianceReferralRecord[0].assignRegLawName=='No Reg/Law Exception Found' && sectiontoshow=='section1')        
        {                
            disableAddButton=true;
        }
        nullifyCMIDeletedCaseField(cr);
        catLevel4OldValue = cr.Cat_level_4__c;
        catLevel5OldValue = cr.Cat_level_5__c;
        teammateSearchOldValue=cr.Teammate_Search__c;
        checkStatus=cr.status;
        // changes start for February 2023 -- to get the client details for VOC cases based on CIF
        //Added AWS cases condition to get the client details for AWS cases based on CIF.M10 2025.
        if((cr.CIF__c != Null && cr.CIF__c != '' && cr.Origin == 'Survey' && cr.Case_Group_Assignment__c == 'Voice of the Client' && cr.Call_Source__c == 'Survey' && cr.Client_Name__c == Null)
        || (cr.CIF__c != Null && cr.CIF__c != '' && (cr.Source_System__c == 'Model-Create Tier 1-CIF' || cr.Source_System__c == 'Model-Create Tier 2-CIF' || cr.Source_System__c == 'Model-Edit Tier 1') && cr.Client_Name__c == Null)){
            cr.Is_this_a_Client__c = 'Yes';
            
            
            string editedCIF = cr.CIF__c;
            integer cifLength = editedCIF.Trim().Length();     
            if (cifLength > 0 && cifLength < 11) 
            { 
                integer paddingLength = 11 - cifLength; 
                string tempStr = ''; 
                for (integer i=0; i<paddingLength; i++) tempStr += '0'; 
                editedCIF = tempStr + editedCIF.Trim(); 
            }
            invocationPoint = 'fromCase';
            CIFClientSearchServiceSchema.ClientSearchReply_element res;
            res = CIFSearchWebServiceComponent.retrieveCIFClientSearchResults('CIF',editedCIF,'');
                CreateSearchResults(res);
            if(res != Null && res.Status != null && res.Status.StatusDesc == Label.CIF_SUCCESS_CODE){
                selectCIFAccountAndRedirect();
                performCreateAccount = True;
            }
           
        }
        
        //MARCH 2023
        if(cr.Alerts_Number__c <> Null){
             AlertNumber = [Select Name from Alert__C where Id = :cr.Alerts_Number__c].Name;
        }
        //MARCH 2023
        // changes start for February 2023 -- to get the client details for VOC cases based on CIF 
       
        if(!Test.isRunningTest())
        {
            Case SobjLst = [select id,owner.name from case where id=:cr.id];
            ownername=SobjLst.owner.name;
        }
        
        if (Schema.sObjectType.Compliance_Evaluation_Summary__c.fields.SME_Review_Needed__c.isAccessible())
        {
            ceSummary=[select id,Case_Number__c, SME_Assigned__c, SME_Target_Date__c, SME_Review_Needed__c, Exception_LOB__c, Reg_Law_Exception__c, Reg_Law_Name__c, Reg_Law_Sub_Topic__c, Remove__c, SME_Review_Completed__c from Compliance_Evaluation_Summary__c where Case_Number__c=:cr.id];
        }
        makeArcherRequired = false;
        if(ceSummary.size()>0){
            for (Compliance_Evaluation_Summary__c CES:ceSummary){
                if(CES.Reg_Law_Sub_Topic__c == '' || CES.Reg_Law_Sub_Topic__c == null){
                CES.Reg_Law_Sub_Topic__c = ' ';
                }
                
                 //Changes start December 2024 US1449752: Error found in TC921829: US1290170 - DR-4135 - Under Review Fields NOT Required
                if((CES.Reg_Law_Exception__c=='Exception' || CES.Reg_Law_Exception__c=='Non-Reg Exception') && makeArcherRequired == False)
                {
                    makeArcherRequired = True;
                }
                //Changes end December 2024 US1449752: Error found in TC921829: US1290170 - DR-4135 - Under Review Fields NOT Required
            }
            
            if(ceSummary.size()==1 && ceSummary[0].Reg_Law_Name__c =='No Reg/Law Exception Found' && sectiontoshow=='section2')        
            {                
                disableAddButton=true;
            }
            
        }
        
    }
    
    //changes for February 2023
    
    public void CreateSearchResults(CIFClientSearchServiceSchema.ClientSearchReply_element response)
    {
        System.debug('CreateSearchResults Method Starts Here------------->');
        SearchResults = new List<CIFSearchResult>();
        resultsMap = new Map<string, CIFSearchResult>();
        
        //Verify the successfull response
        if(response != null && response.Status != null && response.Status.StatusDesc == Label.CIF_SUCCESS_CODE) 
        {   
            try
            {
                //Deserializing the response to our wrapper object
                for(CIFClientSearchServiceSchema.ClientRecord_element client: response.ClientRecord)
                {
                    
                    CIFSearchResult result = new CIFSearchResult();
                    
                    result.CIF = !String.isBlank(client.CIFStaticKey) ? client.CIFStaticKey : '';
                    result.Name = !string.isBlank(client.NameLine1) ? client.NameLine1 : '';
                    if(result.Name != ''){
                        String[] names = result.Name.split(' ',2);
                        result.firstName = names.size()>=1 ? names[0] : '';
                        result.LastName = names.size()>=2 ? names[1] : '';                        
                    }
                    //TIN
                    result.TIN = !string.isBlank(client.SSN_TIN) ? client.SSN_TIN.replaceAll('\\w(?=\\w{4})', '*') : ''; 
                    //Check for which account dob needs to be shown
                    if(!string.isBlank(client.PersBusinessInd)){
                        this.IsIndividual = client.PersBusinessInd == 'B' ? false : true; 
                    }
                    
                    result.DOB = this.IsIndividual && !string.isBlank(client.DateOfBirth) ? date.parse(client.DateOfBirth) : null;
                    result.individual = this.IsIndividual ? true : false;                    
                    
                    if(client.AddressDetail != null)
                    {
                        result.AddressLine1 = !String.isBlank(client.AddressDetail.Address1) ? client.AddressDetail.Address1 : '';
                        result.City = !string.isBlank(client.AddressDetail.City) ? client.AddressDetail.City : '';
                        result.State = !string.isBlank(client.AddressDetail.State) ? client.AddressDetail.State : '';
                        result.Country = !string.isBlank(client.AddressDetail.CountryCD) ? client.AddressDetail.CountryCD : ''; 
                        if (!string.isBlank(client.AddressDetail.Zip))
                        {
                            result.Zip = ((client.AddressDetail.Zip).length() >5 ) ? (client.AddressDetail.Zip.substring(0,5)+'-'+(client.AddressDetail.Zip.substring(5,+client.AddressDetail.Zip.length()))) : client.AddressDetail.Zip;
                        }
                    }
                    if(client.AddressDetail != null){
                        
                        result.address =result.AddressLine1+' ,'+result.City+' ,'+result.State+' ,'+result.Country+' - '+result.Zip;
                        
                    }
                    
                    result.phone = !(String.isBlank(client.HomePhoneNum)) ? client.HomePhoneNum: '';
                    system.debug('Result123'+ResultsMap);
                    this.SearchResults.add(result);
                    this.ResultsMap.put(result.cif, result);
                    system.debug('Result123 MAP'+ResultsMap);                    
                }
            }
            Catch(exception ex){
                system.debug('Excpetion in CIF Search======'+ex.getMessage()+ex.getStackTraceString());   
                this.ResultsMessage =  'Fatal Error '+ ex.getMessage(); //needs to be removed
                
            }
        }else if(response != null && response.status != null && response.Status.StatusCD == Label.CIF_Error_Code){
            //Error Messages Assignments
            //If twice an invalid search is attempted - bypass option is enabled
            //Different error msgs for different flows
            system.debug('Response Exception is - ' +response.Status.StatusDesc); 
            countOfSearchAttempts=countOfSearchAttempts+1;
            this.ResultsMessage = Label.CIF_SEARCH_ERROR_MSG;
            if((invocationPoint == 'fromCase') &&  countOfSearchAttempts>1){
                modalStatus.byPassSearchProcess=true;
                this.ResultsMessage = Label.CIF_ERR_MSG_BYPASS;        
            }
            
        }else{
            //Error Msgs when CIF is down.
            countOfSearchAttempts=countOfSearchAttempts+1;
            if(invocationPoint == 'fromCase' && countOfSearchAttempts >0){
                this.ResultsMessage = Label.CIF_DOWN_BACK_TO_CASE;
                modalStatus.byPassSearchProcess=true;
            }
            
        }
        System.debug('CreateSearchResults Method Ends Here------------->');
    }
    
    public PageReference selectCIFAccountAndRedirect()
    {   
        selectedCIF = cr.CIF__c;
        
        fetchCompleteSearchResult = new CIFSearchResult();
        
        system.debug('result12345'+this.ResultsMap.get(selectedCIF));
        fetchCompleteSearchResult= this.ResultsMap.get(selectedCIF);
        if(fetchCompleteSearchResult != null){
            
            address=fetchCompleteSearchResult.AddressLine1+' ,'+fetchCompleteSearchResult.City+' ,'+fetchCompleteSearchResult.State+' ,'+fetchCompleteSearchResult.Country+' - '+fetchCompleteSearchResult.Zip;
            
        }
        //Assignments to case records 
        //Credit Dispute Changes
        if((invocationPoint == 'fromCase') && fetchCompleteSearchResult != null){
            this.cr.Client_Name__c=fetchCompleteSearchResult.Name;
            this.cr.CIF__c=selectedCIF; 
            this.cr.CIN__c= null;
            
            this.cr.Contact_Address__c=fetchCompleteSearchResult.AddressLine1+' ,'+fetchCompleteSearchResult.City+' ,'+fetchCompleteSearchResult.State+' ,'+fetchCompleteSearchResult.Country+' - '+fetchCompleteSearchResult.Zip;
            if(cr.Origin != 'CMI WHL Salesforce' && cr.Origin != 'CMI WHL Standalone')
            {   
                this.cr.Client_Contact_Number__c=fetchCompleteSearchResult.Phone;
            }
            //Start changes for CMI 2014 Release 2.When Searching for a client Second time,these values should be cleared
            cr.Relationship_ID__c='';
            cr.Officer_Search__c=Null;
            cr.Officers_Employee_ID__c='';
            
            if(fetchCompleteSearchResult.Individual)
            {
                this.cr.Business_or_Personal__c='Personal';
            }
            else
            { 
                this.cr.Business_or_Personal__c='Business';                    
            }
            
            String cifKey  = fetchCompleteSearchResult.cif;
            arrangements = retrieveArrangementSummariesForParty(cifKey,'1');
            system.debug('$$PS Case Record -' + this.cr.Contact_Address__c + this.cr.Client_Contact_Number__c );
            
        } 
        
        //changes start for JULY 2022
        if(fetchCompleteSearchResult.cif != null){
            //clientSegmentationCallOut(fetchCompleteSearchResult.cif); 
            ClientSegmentationAPICallout.clientSegmentationCallOut(cr, fetchCompleteSearchResult.cif);
        }       
        //changes start for JULY 2022
        
        //if(fetchCompleteSearchResult != null){
          //  createAccount(fetchCompleteSearchResult);    
        //}     
        
        
        PageReference p;
        
        System.debug('SelectCIFAccount Method Ends Here------------->');
        return p;     
    }
    
        //Method used to create or update the Account in Salesforce based on the CIF
    private void createAccount(CIFSearchResult SearchResult)
    {
        System.debug('createAccount Method Starts Here------------>');
        //Upserting the account record on the basis of CIF field
        Account accountRecord = new Account();
        
        if(SearchResult.individual)
        {                    
            personAccount = 'P';
            accountRecord.RecordTypeId = [select Id from RecordType where sObjectType='Account' AND Name='Person Account'].Id;
            accountRecord.lastName = SearchResult.Name;
            User u = [select id from User where id = :UserInfo.getUserId()];
            accountRecord.Owner = u;
        }
        else
        {                    
            accountRecord.RecordTypeId = [select Id from RecordType where sObjectType='Account' AND Name='Standard Model Account'].id;
            accountRecord.Name = SearchResult.Name;              
        }
        if(selectedCIF != null && selectedCIF != ''){
            accountRecord.CIF__c = selectedCIF;          
        }
        else{
            accountRecord.CIF__c = SearchResult.CIF;   
        }
        
        system.debug('Account Details123'+accountRecord.CIF__c);
        system.debug('Account Details123'+accountRecord);
        accountRecord.Type = 'Customer';
        upsert accountRecord CIF__c;
        
        //Account id will associate with case only from the Case flows
        ////Added CD Condition
        if(invocationPoint=='fromCase' || invocationPoint == 'fromCreditDispute')
        {
            cr.Account_For_Open_Cases__c = accountRecord.id;
            cr.Is_This_a_Client__c = 'Yes';
        }
        
        // START Credit Dispute Release 1. Added invocation point check in if condition. END
        /*if(invocationPoint == 'fromCase' || invocationPoint == 'fromCreditDispute')
        {
            clearAllData();
            this.searchBy = '--NONE--';
        } */               
        System.debug('createAccount Method Ends Here------------>');
        
    }
    
        //This Method is used to retrieve all the Account Details for a particular Cleint from CIF
    public List<Arrangement> retrieveArrangementSummariesForParty(string cifKey, string currentPageNumber)
    {
        //Financial account search, brining accout details --
        system.debug('Account Financial search starts----');
        
        CIFClientAccountListSchema.CIFAccountListReply_element response = CIFFinancialAccountListController.retrieveCIFFinancialAccount(cifKey);
        system.debug('Account Financial search response ----' + response.AccountDetail);
        Arrangement arr=new Arrangement();
        String accountNumber;
        String accountType; 
        String accountTypeAccountNumberCombination;
        String productDesc;
        
        
        if(arrangements==null){
            arrangements=new List<Arrangement>();  
        }
        
        arrangements.clear();
        
        if( response.AccountDetail<>null && response.AccountDetail.size() != 0)
        {   
            //arrangements.clear();
            Account_Mapping_for_CIF__mdt[] accountMappingList = [SELECT DeveloperName, isRemove__c, isFourDigits__c
                                                                 FROM Account_Mapping_for_CIF__mdt];
            Set<String> removeAccounts = new Set<String>();
            Set<String> fourDigitsAcc = new Set<String>();
            
            if(accountMappingList!=null && !accountMappingList.IsEmpty()){
                for(Account_Mapping_for_CIF__mdt accMapping : accountMappingList)
                {
                    if(accMapping.isRemove__c) {
                        removeAccounts.add(accMapping.DeveloperName);
                    }else if(accMapping.isFourDigits__c){
                        fourDigitsAcc.add(accMapping.DeveloperName);
                    }
                }
            }
            
            this.searchByAccount = false;
            
            for(CIFClientAccountListSchema.AccountDetail_element accDetail : response.AccountDetail)
            {   
                
                
                if(this.searchByAccount == false){
                    accountNumber = accDetail.AccountNumber;
                    accountType = accDetail.ApplicationCD; // this holds Product Code
                    productDesc = accDetail.ApplicationDesc; // this holds Product Description
                    
                    if(removeAccounts != null && removeAccounts.contains(accDetail.ApplicationCD)){
                        continue;    
                    }else if(fourDigitsAcc != null && fourDigitsAcc.contains(accDetail.ApplicationCD) 
                             && accDetail.AccountNumber != null && accDetail.AccountNumber.length()>4){ 
                                 accountNumber=accDetail.AccountNumber.substring(accDetail.AccountNumber.length()-4,accDetail.AccountNumber.length());   
                             }
                    accountTypeAccountNumberCombination = accountNumber+' - '+accountType; 
                    //this.caseRecord.Account_Number__c = this.accountNumber;
                    //this.caseRecord.Account_Type__c = this.accountType;
                    arr = new Arrangement(accountNumber, accountType, productDesc, accountTypeAccountNumberCombination,1); 
                    arrangements.add(arr);
                    system.debug('arrangements :- Select Account List'+arrangements);                
                }else{
                   
                    if(accDetail.AccountNumber.contains(this.AccountNumber.replaceFirst('^0+', ''))){
                        accountNumber = accDetail.AccountNumber;
                        accountType = accDetail.ApplicationCD; // this holds Product Code
                        
                        List<Account_Type_Mapping__c> accountTypeForAccount=[SELECT CMI_Account_Type__c FROM Account_Type_Mapping__c WHERE CIS_Account_Type__c=:accDetail.ApplicationCD];
                        if(accountTypeForAccount.size()>0)
                        {
                            this.cr.Account_Type__c=accountTypeForAccount[0].CMI_Account_Type__c;
                        }       
                        else
                        {
                            this.cr.Account_Type__c='Other';
                        }
                        productDesc = accDetail.ApplicationDesc; // this holds Product Description
                        
                        if(removeAccounts != null && removeAccounts.contains(accDetail.ApplicationCD)){
                            continue;    
                        }else if(fourDigitsAcc != null && fourDigitsAcc.contains(accDetail.ApplicationCD) 
                                 && accDetail.AccountNumber != null && accDetail.AccountNumber.length()>4){ 
                                     accountNumber=accDetail.AccountNumber.substring(accDetail.AccountNumber.length()-4,accDetail.AccountNumber.length());   
                                     this.cr.Account_Number__c = accountNumber;
                                 }
                        accountTypeAccountNumberCombination = accountNumber+' - '+accountType; 
                        //this.caseRecord.Account_Number__c = this.accountNumber;
                        //this.caseRecord.Account_Type__c = this.accountType;
                        arr = new Arrangement(accountNumber, accountType, productDesc, accountTypeAccountNumberCombination,1); 
                        arrangements.add(arr);    
                    }}                              
            }} 
        //Financial Account search code ends here-----        
        System.debug('Retreive Account Details Method Ends Here------------->');
        return arrangements;            
    }
    //Changes for February 2023
    
    //changes start for June 2022
    //Nullify IRM fields on change of Reported in IRM value
    //added same code validate method 
    /*public void nullifyIRMFieldsOnChange()
{
if(cr.Reported_in_IRM__c=='No Archer Issue Required' || cr.Reported_in_IRM__c==null || cr.Reported_in_IRM__c=='')
{
cr.IRM__c='';
cr.Other_IRM_s__c='';
cr.Control__c='';
}
}*/
    //changes end for June 2022
    
    public void clearAndAssignValueOnCaseTypeChange()     
    {
        if (cr.Type == 'Service Request')
        {
            cr.High_Risk_Terms__c=Null;
            cr.Other_High_Risk_Terms__c='';
        }
        else if(cr.Type == 'Complaint'){
            cr.High_Risk_Terms__c = 'Client Described Issue As \'Complaint\'';
        }
    }
    //changes start for June 2024
    public void clearRootCause()     
    {
        cr.Root_Cause_Detail__c = '';
    }
    //Changes end for June 2024
    
    public boolean CRTQualityAssuranceSpecialist {get; set;}
    public boolean CACPRManagerProfile{get; set;}    
    public String UserProfile {get; set;}
    
    public void SourceOfFeedbackChanges(){
        cr.AG_State__c = null;
        cr.Agency_Name__c = null;
        cr.CFPB_Case_Number__c = null;
        cr.CFPB_Product__c = null;
        cr.CFPB_Company_Status__c = null;
        cr.CFPB_Respond_by_Date__c = null;
        cr.CFPB_Issue__c = null;
        cr.CFPB_Status__c = null;
        cr.Without_Relief_Details__c = null;
        cr.CFPB_Relief_Amount__c = null;
        cr.CFPB_Relief_Description__c = null;
        cr.Consumer_Narrative_Made_Public__c=null;
        if(cr.Call_Source__c =='CFPB' || cr.Call_Source__c=='CFPB Follow UP')
        {
            cr.SunTrust_Public_Response__c='No public response';
        }
        else
        {
            cr.SunTrust_Public_Response__c=null;
        
        
            
            
        }
        
        if(cr.Call_Source__c == 'Client Attorney'){
            cr.FROM_an_Attorney__c = 'Yes';
        }else{
            cr.FROM_an_Attorney__c = 'No';    
        }  
        // December 2024 - US1465265- (DR-4167) L.6 - Set FROM a Regulator/Govt Agency/Agency? To Yes
        if(cr.Call_Source__c == 'Agency' || cr.Call_Source__c == 'Attorney General'
           || cr.Call_Source__c == 'CFPB' || cr.Call_Source__c == 'Congressional Non-Fed' || cr.Call_Source__c == 'DOJ'
           || cr.Call_Source__c == 'FDIC' || cr.Call_Source__c == 'FRB' || cr.Call_Source__c == 'FRB Congressional'
           || cr.Call_Source__c == 'HUD' || cr.Call_Source__c == 'NCCOB' || cr.Call_Source__c == 'US District Court'
           || cr.Call_Source__c == 'CFTC' || cr.Call_Source__c == 'FINRA' || cr.Call_Source__c == 'MSRB'
           || cr.Call_Source__c == 'NFA' || cr.Call_Source__c == 'SEC' || cr.Call_Source__c == 'CFPB Follow Up'
           || cr.Call_Source__c == 'FDIC Follow Up' || cr.Call_Source__c == 'FRB Follow Up' || cr.Call_Source__c == 'NCCOB Follow Up'
           || cr.Call_Source__c == 'HUD Follow Up' || cr.Call_Source__c == 'CFTC Follow Up' || cr.Call_Source__c == 'FINRA Follow Up'
           || cr.Call_Source__c == 'MSRB Follow Up' || cr.Call_Source__c == 'NFA Follow Up' || cr.Call_Source__c == 'SEC Follow Up'
           || cr.Call_Source__c == 'FDIC Appeal' || cr.Call_Source__c == 'FDIC Congressional'){
               cr.FROM_a_Regulator_Govt_Agency_Agency__c = 'Yes';
           }else{
               cr.FROM_a_Regulator_Govt_Agency_Agency__c = 'No';    
           }
    } 
    
    public void resetPPQue(){
        //Changes start for June 2023
        if(cr.Alleged_UDAAP_Issue__c != 'Yes'){
            cr.Policies_Procedures_Working_as_Designed__c = '';
        }
        if(cr.Alleged_Improper_Sales_Bus_Practice__c != 'Yes'){
            cr.Research_Supports_SalesBus_Concern__c = '';
        }
        //Changes end for June 2023
    }
    // Added below method to nullify Abusive Contact TypE IN JAN22 Release
    public void nullifyAbusiveContactType(){
        if(cr.Abusive_Contact__c != 'Yes'){
            cr.Abusive_Contact_Type__c = '';
        }
    }
    
    
    
    //Social Media for CMI May 2021 Release  
    /*
public void onChangeCaseTypeCaseGroup(){
system.debug('@@ test ');
if(cr.Type =='Service Request' && cr.Call_Source__c=='Social Media'){
system.debug('@@ test 1');
socialMediaBypassed = true;
}else if( socialMediaBypassed == true){
system.debug('@@ test 2');
socialMediaBypassed = false;
cr.BypassSearchProcess__c = false;
}else{
system.debug('@@ test 3');
socialMediaBypassed = false; 
}
system.debug('@@ test 4 '+socialMediaBypassed);
}
*/
    public void  ClientFollowUpChanges()
    {       
        if( (cr.Client_Follow_Up_Needed__c == 'No' || cr.Client_Follow_Up_Needed__c == Null))
        {
            cr.Contact_Method__c=null;
            cr.Best_Time_To_Call__c = null;
            
        }
        else if(cr.Client_Follow_Up_Needed__c == 'Yes' && cr.Contact_Method__c=='Phone')
        {
            // April 2025 - US1547305 - (DR-4203) C.3 - Best Time to Call Default Value Client Advocacy Screen
            // April 2025 - DE163221 - Error found in TC1300947: US1547305 - DR-4203 - Best Time to Call Default Value Client Advocacy Screen
            System.debug('******* Best_Time_To_Call__c  ' + cr.Best_Time_To_Call__c);
            if (cr.Best_Time_To_Call__c == null){
                cr.Best_Time_To_Call__c = 'No Preference (8am-5pm EST)'; 
            }
        }
        else if(cr.Client_Follow_Up_Needed__c == 'Yes' && cr.Contact_Method__c=='Mail')
        {
            cr.Best_Time_To_Call__c = null;
            
            
        }
        else if(cr.Client_Follow_Up_Needed__c == 'Yes' && cr.Contact_Method__c=='Email')
        {
            cr.Best_Time_To_Call__c = null;
            
        }
    }
    
    public boolean CECheck()
    {
        boolean validCE=true;
        
        if((cr.Type == 'Complaint') && cr.Special_Initiatives__c!=Null && cr.PCQ_Q1__c==Null)
        {
            ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'Resolved by Point of Contact?: You must enter a value');
            ApexPages.addMessage(message); 
            validCE=false;
        }
        
        if(cr.Type=='Complaint' && cr.Special_Initiatives__c!=null && cr.Law_or_Regulation_Violated__c==Null && cr.PCQ_Q2_A__c =='Yes')
        {
            ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'Select All Reg/Law Cited or Implied: You must enter a value');
            ApexPages.addMessage(message); 
            validCE=false;
        }
        
        if(cr.Type=='Complaint' && cr.Special_Initiatives__c!=null && cr.High_Risk_Terms__c==Null)
        {
            ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'Select specific Complaint Indicator Terms: You must enter a value');
            ApexPages.addMessage(message); 
            validCE=false;
        }
        /*
if((cr.Referral_Opt_In__c !=null || cr.Compliance_Override_Reason__c !=null) && (cr.Alleged_Discrimination__c == 'N/A') ){
ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'Discrimination Concern? cant be N/A');
ApexPages.addMessage(message); 
validCE=false;
}
if((cr.Referral_Opt_In__c !=null || cr.Compliance_Override_Reason__c !=null) && (cr.Alleged_UDAAP_Issue__c == 'N/A') ){
ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'UDAAP, Fair Banking & Fair Lending Concern? cant be N/A');
ApexPages.addMessage(message); 
validCE=false;
}
if((cr.Referral_Opt_In__c !=null || cr.Compliance_Override_Reason__c !=null) && (cr.Alleged_Improper_Sales_Bus_Practice__c == 'N/A') ){
ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'Sales or Business Practice Concern? cant be N/A');
ApexPages.addMessage(message); 
validCE=false;
}
if((cr.Referral_Opt_In__c !=null || cr.Compliance_Override_Reason__c !=null) && (cr.Identified_as_Miltary_Service__c == 'N/A') ){
ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'Military/Servicemember Concern? cant be N/A');
ApexPages.addMessage(message); 
validCE=false;
}
if((cr.Referral_Opt_In__c !=null || cr.Compliance_Override_Reason__c !=null) && (cr.Identified_as_Elder_Disabled__c == 'N/A') ){
ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'Elder/Disabled Adult Concern? cant be N/A');
ApexPages.addMessage(message); 
validCE=false;
}
if((cr.Referral_Opt_In__c !=null || cr.Compliance_Override_Reason__c !=null) && (cr.FROM_an_Attorney__c == 'N/A') ){
ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'FROM an Attorney? cant be N/A');
ApexPages.addMessage(message); 
validCE=false;
}
if((cr.Referral_Opt_In__c !=null || cr.Compliance_Override_Reason__c !=null) && (cr.FROM_a_Regulator_Govt_Agency_Agency__c == 'N/A') ){
ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'FROM a Regulator/Govt Agency/Agency? cant be N/A');
ApexPages.addMessage(message); 
validCE=false;
}
if((cr.Referral_Opt_In__c !=null || cr.Compliance_Override_Reason__c !=null) && (cr.PCQ_Q2_A__c == 'N/A') ){
ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'Law/Regulation Cited or Implied? cant be N/A');
ApexPages.addMessage(message); 
validCE=false;
}*/
        return validCE;
    }
    public void populateSupplierRelatedFields()
    {
        CMIBaseClass.commonMethodtoPopulateSupplier(cr);
    }
    
        
    private void clearNotNeededFields()
    {
        //changes start for June 2024
        if(cr.Root_Cause_Detail__c <> Null && cr.Root_Cause__c <> 'Truist Impact' && cr.Root_Cause__c <> 'Undetermined'){
            cr.Root_Cause_Detail__c = '';
        }
        //changes end for June 2024

        if(cr.Is_This_a_Client__c == 'Yes' && cr.Type!='Complaint' && cr.Type!='Service Request' && !cr.BypassSearchProcess__c)
        {            
            cr.Is_This_An_Authorized_Third_Party__c = 'No';
            cr.Contact_Phone__c = '';
        }
        
        String supplierSearch=cr.Vendor_Search__c;
        if(supplierSearch==Null || supplierSearch=='')
        {
            
            cr.Supplier_Services__c=Null;
            cr.Supplier_Id__c = null;
            cr.Business_Owner__c='';
            cr.Service_Manager__c='';
            cr.Supplier_Manager__c='';
        }
        if(cr.Is_Feedback_regarding_a_TM_Dept__c=='No' || cr.Is_Feedback_regarding_a_TM_Dept__c==Null || cr.Is_Feedback_regarding_a_TM_Dept__c=='')
        {
            cr.Servicing_Challenges_Reported__c='';
            cr.Complaint_From_or_About_A_Supplier__c=Null;
            cr.Supplier_Id__c = null;
            //Changes start for December 2024
            cr.Vendor_Search__c =null;
            cr.Truist_Department_Search__c=Null;
            cr.Secondary_Teammate_Search__c=Null;
            cr.Teammate_Search__c=Null;
            cr.Dealer_Search__c = Null;
            
            //supplier fields
            cr.Supplier_Services__c = '';
            
            cr.Supplier_Name__c = '';
            cr.LOB_Function__c = '';
            cr.Supplier_Sub_LOB__c = '';
            cr.Archer_ID__c = '';
            cr.Compliance_SME__c = '';
            
            cr.Business_Owner__c='';
            cr.Service_Manager__c='';
            cr.Supplier_Manager__c='';
            cr.Supplier_ID__c = '';
            
            cr.Supplier_Service_Provided__c = '';
            //cr.Issue_Category__c = Null;
            //Changes End for December 2024

        }
        /*if(cr.Is_Feedback_regarding_a_TM_Dept__c=='No' || cr.Is_Feedback_regarding_a_TM_Dept__c==Null || cr.Is_Feedback_regarding_a_TM_Dept__c=='' || cr.Is_Feedback_regarding_a_TM_Dept__c != 'SunTrust Teammate' )
{
cr.Srvc_Interaction_Disposition__c = null;
cr.Srvc_Interaction_Comments__c = '';
}*/
        
        //changes start for June 2022
        if(cr.Reported_in_IRM__c=='No Archer Issue Required' || cr.Reported_in_IRM__c==null || cr.Reported_in_IRM__c=='')
        {
            cr.IRM__c='';
            cr.Other_IRM_s__c='';
            cr.Control__c='';
        } 
        //changes END for June 2022
        
        if(cr.Refund__c!='Closed With Monetary Relief' && cr.Refund__c!='Monetary Relief')        
        {   
            system.debug('inside the Clear Not needed Field'+cr.Refund__c);
            cr.Refund_Amount__c=Null;
            cr.Remediation__c=Null;                        
            
        }     
        
        CMIHelper.nullifyFieldsForPWMClients(cr);
        
        CMIHelper.nullifyBypassSearchRelatedFields(cr);            
        
        if(cr.Is_This_An_Authorized_Third_Party__c == null && !cr.BypassSearchProcess__c && cr.Business_or_Personal__c == 'Personal')
        {
            cr.Contact_Name__c='';
            cr.Contact_Phone__c='';
        } 
    }
    
    private Boolean messageNotSeen;
    
    private String message;
    
    private Integer countOfComments;
    
    public boolean messageNotSeenByUser
    {        
        get
        {
            return messageNotSeen;
        }
        set
        {
            messageNotSeen=value;
        }
    }
    
    public String messageBody
    {        
        get
        {
            return message;
        }
        set
        {
            message=value;
        }
    }
    public void renderOtherHighRiskTerms()
    {
        if((cr.High_Risk_Terms__c<>null) && (!(cr.High_Risk_Terms__c.contains('Other'))))
        {
            cr.Other_High_Risk_Terms__c='';
        }
        otherHighRiskTerms=CMIHelper.renderOtherHighRiskTerms(cr);
    }
    
    //Changes start for October 2024
    public void changeRegLawCited()
    {
        if(cr.PCQ_Q2_A__c == 'No')         
        {
            cr.Law_or_Regulation_Violated__c = 'No Law/Regulation Cited or Implied';
        }
        else         
        {
            
            cr.Law_or_Regulation_Violated__c = '';
        }
    }
    //Changes start for October 2024
    
    
    private boolean validateData()
    {
        boolean validsave = true;
        
        ErrorDisplayCatLevel3 = '';         
        ErrorDisplaySubmitterCategory = ''; 
        ErrorDisplaySubmitterSubCategory = '';
        
        if(cr.Cat_Ref_Name__c == 'ZTEST')
        {
            validsave = false;
        }  
        
        //Feb 2025
        if((cr.Refund__c=='Closed With Monetary Relief') && (cr.Remediation__c==Null))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Remediation/Relief Amount is required.');
            ApexPages.addMessage(message); 
            validsave=false;
        }
        
        if((cr.Refund__c=='Closed With Monetary Relief' || cr.Refund__c=='Closed With Non-Monetary Relief' || cr.Refund__c=='Closed With Explanation') && (cr.Type_of_Refund__c==Null ))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Relief Type error - Please validate entry and SAVE again.');
            ApexPages.addMessage(message); 
            validsave=false;
        }
        //Feb 2025
        
        if((cr.Type == 'Complaint' || cr.Type == 'Service Request') && (cr.Cat_Level_3__c=='--NONE--' || cr.Cat_Level_3__c=='' || cr.Cat_Level_3__c==null))
        {            
            ErrorDisplayCatLevel3 = 'Please select a Cat Level 3 value.';
            validsave = false;                    
        }           
        if((cr.Type == 'Complaint' || cr.Type == 'Service Request') && (cr.Cat_Level_4__c=='--NONE--' || cr.Cat_Level_4__c=='' || cr.Cat_Level_4__c==null || cr.Cat_Level_4__c=='CLEAR VALUES'))
        {            
            ErrorDisplaySubmitterCategory = 'Please select a Cat Level 4 value.';
            validsave = false;                    
        }        
        if((cr.Type == 'Complaint' || cr.Type == 'Service Request') && (cr.Cat_Level_5__c=='--NONE--' || cr.Cat_Level_5__c=='' || cr.Cat_Level_5__c==null || cr.Cat_Level_5__c=='CLEAR VALUES'))
        {            
            ErrorDisplaySubmitterSubCategory = 'Please select a Cat Level 5 value.';
            validsave = false;                   
        }
 
        //26.M02 Changes to display the Error message if any SubCategories are missing
         if((cr.Type == 'Complaint' || cr.Type == 'Service Request') && (cr.Cat_Level_3__c=='--NONE--' || cr.Cat_Level_3__c=='' || cr.Cat_Level_3__c==null || cr.Cat_Level_3__c=='CLEAR VALUES' || cr.Cat_Level_4__c=='--NONE--' || cr.Cat_Level_4__c=='' || cr.Cat_Level_4__c==null || cr.Cat_Level_4__c=='CLEAR VALUES' || cr.Cat_Level_5__c=='--NONE--' || cr.Cat_Level_5__c=='' || cr.Cat_Level_5__c==null || cr.Cat_Level_5__c=='CLEAR VALUES'))
        {            
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Cat Level 3, 4, and 5: You must enter a value in all fields.');
            ApexPages.addMessage(message); 
            validsave=false;
                
        }
        Id OwnerId = cr.OwnerId;
        if(OwnerId != null && OwnerId.getSObjectType() == User.SObjectType){
            User u = [Select id, IsActive  from User where Id =:OwnerId];
            if(u.IsActive == False){            
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Case cannot be saved due to Inactive Case Owner, please update.');
            ApexPages.addMessage(message); 
            validsave=false;
                
        }
        }
          

        // End of 26.M02 Changes      
        
        if((cr.Is_this_a_Client__c == 'Yes')&&  (cr.Client_name__c == Null || cr.Client_name__c == '') && cr.Special_Initiatives__c == 'CMI' && (!cr.ByPassSearchProcess__c) && cr.Origin != 'CMI WHL Salesforce' && cr.Origin != 'CMI WHL Standalone')
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'For a Case creation, selection of a Client using "Search Client" button is Required.');
            ApexPages.addMessage(message);                        
            validsave = false;
        }
        if(cr.Account_Type__c=='' || cr.Account_Type__c==Null)
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Select Account: Value is required');        
            ApexPages.addMessage(message);                        
            validsave = false;
        }
        
        String CARecordName = Schema.SObjectType.Case.getRecordTypeInfosById().get(cr.recordtypeid).getname();
        
        if((cr.Is_this_a_Client__c == 'No') && (cr.CIN__c==Null || cr.CIN__c=='') && cr.Special_Initiatives__c=='CMI' && (!cr.ByPassSearchProcess__c))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'For non-client case creation, “Bypass Client Search” is required.');
            ApexPages.addMessage(message);                        
            validsave = false;
        }
        if(cr.CIF__c!=Null && (!cr.CIF__c.isNumeric()) && cr.CIF__c != '')
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'CIF# : Enter valid CIF# no.');        
            ApexPages.addMessage(message);                        
            validsave = false;    
        }
        //Changes start for August 2024
        // October 2024 - US1382037 - (DR-4159) Archer Issue # Error Message
        //if(cr.Reported_in_IRM__c!=null && cr.Reported_in_IRM__c!='' && (cr.IRM__c == null || cr.IRM__c == '' || cr.Control__c == '' || cr.Control__c==null) && (cr.Reported_in_IRM__c.contains('New Archer Issue Opened') || cr.Reported_in_IRM__c.contains('Existing Archer Issue') || cr.Reported_in_IRM__c.contains('Risk Accepted in Archer')))
        if(cr.Reported_in_IRM__c!=null && cr.Reported_in_IRM__c!='' && (cr.IRM__c == null || cr.IRM__c == '') && (cr.Reported_in_IRM__c.contains('New Archer Issue Opened') || cr.Reported_in_IRM__c.contains('Existing Archer Issue') || cr.Reported_in_IRM__c.contains('Risk Accepted in Archer')))
        {
            // October 2024 - US1382037 - (DR-4159) Archer Issue # Error Message
            //ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Archer Issue #, Archer Control #(s) values are required.');
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Archer Issue # value is required.'); 
            ApexPages.addMessage(message);                        
            validsave = false;    
        }
        // October 2024 - US1382037 - (DR-4159) Archer Issue # Error Message
        // October 2024 - US1405115 - (DR-4159) E.1 - Archer Control # field
        // if(cr.Reported_in_IRM__c!=null && cr.Reported_in_IRM__c!='' && (cr.Control__c == '' || cr.Control__c==null) && (cr.Reported_in_IRM__c.contains('New Archer Issue Opened') || cr.Reported_in_IRM__c.contains('Existing Archer Issue') || cr.Reported_in_IRM__c.contains('Risk Accepted in Archer')))
        // February 2025 - US1527769 - (DR-4209) Z.1 Redress Record in Reported in Archer Workflow Logic
         if(cr.Reported_in_IRM__c!=null && cr.Reported_in_IRM__c!='' && (cr.Control__c == '' || cr.Control__c==null) && (cr.Reported_in_IRM__c.contains('Redress Record in Archer')))
        {
        //    ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Archer Control #(s) value is required.');        
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Archer Redress # value is required.');        
            ApexPages.addMessage(message);                        
            validsave = false;    
        }
        
         if(cr.Reported_in_IRM__c!=null && cr.Reported_in_IRM__c!='' && cr.Reported_in_IRM__c.contains('Incident/Issue - Tracked outside of Archer') && (cr.Other_IRM_s__c == '' || cr.Other_IRM_s__c==null))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Non-Archer Tracking #(s): Value is required');        
            ApexPages.addMessage(message);                        
            validsave = false;    
        }
        //Changes end for August 2024
        
        if ((cr.Cat_Level_4__c != null && cr.Cat_Level_4__c.trim().length() > 0 && cr.Cat_Level_4__c != '--NONE--' && cr.Cat_Level_4__c != 'CLEAR VALUES') &&
            (cr.Cat_Level_5__c != null && cr.Cat_Level_5__c.trim().length() > 0 && cr.Cat_Level_5__c != '--NONE--' && cr.Cat_Level_5__c != 'CLEAR VALUES') &&
            ((catLevel4OldValue != cr.Cat_Level_4__c) || (catLevel5OldValue != cr.Cat_Level_5__c)))
        {
            try
            {
                if(!CMIHelper.populateCategoryFields(cr))
                {
                    ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'An error has occured while trying to find the Category/Subcategory selection.  Please re-select and try again.');         
                    ApexPages.addMessage(message);             
                    validsave = false;         
                }
            }
            catch(System.DmlException e)
            {
                ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'An error has occured while trying to find the Category/Subcategory selection.  Please re-select and try again.');        
                ApexPages.addMessage(message);            
                validsave = false;        
            }
            catch(System.QueryException e) 
            { 
                ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'An error has occurred in the selection of category values. Clear out all existing category values and re-select.');         
                ApexPages.addMessage(message);             
                validsave = false;         
            }
        }
        
        if (cr.Is_Feedback_regarding_a_TM_Dept__c == 'Branch' || cr.Is_Feedback_regarding_a_TM_Dept__c == 'STOLI'|| cr.Is_Feedback_regarding_a_TM_Dept__c == 'Branch/Department' )
        {
            
            String testDeptSearch; 
            string truistDepartmentSearch = cr.Truist_Department_Search__c;
            if(truistDepartmentSearch != Null && truistDepartmentSearch != ''){
                testDeptSearch = cr.Truist_Department_Search__c; 
            }else{
                testDeptSearch = cr.Department_Search__c;    
            }
            if(testDeptSearch =='' || testDeptSearch ==null)
            {            
                ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'A selection for Department Search is required.');        
                ApexPages.addMessage(message);            
                validsave = false;        
            }
            
            try
            {
                Id testDeptSearchId = cr.Truist_Department_Search__c;
            }   
            catch(System.StringException e)                    
            {            
                ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'A selection for Department Search is required.');        
                ApexPages.addMessage(message);            
                validsave = false;        
            }                
        }
        
        if (cr.Is_Feedback_regarding_a_TM_Dept__c == 'STOLI Teammate' ||
            cr.Is_Feedback_regarding_a_TM_Dept__c == 'Branch Teammate' ||
            cr.Is_Feedback_regarding_a_TM_Dept__c == 'Other Teammate'|| cr.Is_Feedback_regarding_a_TM_Dept__c == 'Truist Teammate')
        {
            String testTeammateSearch = cr.Teammate_Search__c; 
            if(testTeammateSearch =='' || testTeammateSearch ==null)
            {            
                ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'A selection for Teammate Search is required.');        
                ApexPages.addMessage(message);            
                validsave = false;        
            }
        }
        if ((cr.Is_Feedback_regarding_a_TM_Dept__c == 'Dealer - Regional Acceptance Corp' || cr.Is_Feedback_regarding_a_TM_Dept__c == 'Dealer - Sheffield Financial, LLC')) 
        { 
              //start changes for CMI pilot 
              //check if Department search is provided 
              String testDealerSearch = cr.Dealer_Search__c; 
              if(testDealerSearch =='' || testDealerSearch ==null) 
              {             
                 ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'A selection for Dealer Search is required.');         
                 ApexPages.addMessage(message);             
                 validsave = false;         
              } 
              //end changes for CMI pilot              
        }
        if (cr.Is_Feedback_regarding_a_TM_Dept__c == 'Other Department' &&
            (cr.Other_Department_List__c == null ||
             cr.Other_Department_List__c == '' ||
             cr.Other_Department_List__c == '--NONE--' ))
        {
            ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'A selection for Other Department List is required.');        
            ApexPages.addMessage(message);            
            validsave = false;        
        }
        
        if (cr.Status == 'Closed' && (cr.Origin != 'Third Party' && cr.Source_System__c !='')  && (cr.Type == 'Complaint') &&               
            ((cr.Cat_Level_4__c == null || cr.Cat_Level_4__c.trim().length() == 0 || cr.Cat_Level_4__c == '--NONE--' || cr.Cat_Level_4__c == 'CLEAR VALUES') ||
             (cr.Cat_Level_5__c == null || cr.Cat_Level_5__c.trim().length() == 0 || cr.Cat_Level_5__c == '--NONE--' || cr.Cat_Level_5__c == 'CLEAR VALUES')))
        {
            ApexPages.Message message = new ApexPages.message(ApexPages.severity.ERROR,'When saving with a closed Status, Cat Level 4 and Cat Level 5 must be selected.');        
            ApexPages.addMessage(message);            
            validsave = false;        
        }
        
        if(CECheck()==false)
        {
            validsave=false;
        }
        if(!validateCFPBFields(cr))
        {
            validsave=false;
        }
        
        if(!validateLitigationFieldsOnMERTEdit(cr))
        {
            validsave = false;
        }
        
        if(!validateAndNullifyIsFeedbackFieldValues(cr))        
        {            
            validsave = false;        
        }
        if(!validateSRDFieldOnEditLayout(cr))        
        {            
            validsave = false;        
        }
        if(sectiontoshow=='section1' && !validateCEReferral(complianceReferralRecord,cr))        
        {            
            validsave = false;        
        }
        if(sectiontoshow=='section2' && !validateCESummary(ceSummary,cr))        
        {            
            validsave = false;        
        }
        
        if((cr.Account_type__c == 'Consumer Loan' || cr.Account_type__c == 'Affiliate/Subsidiary' || cr.Account_type__c == 'Corporate and Institutional Group (CIG)'
            || cr.Account_type__c == 'Credit Card' || cr.Account_type__c == 'Private Wealth Mgmt' || cr.Account_type__c == 'Treasury & Payment Solutions' || cr.Account_type__c == 'Trust Account (Fiduciary)' || cr.Account_type__c == 'Debit Card' || cr.Account_type__c == 'Deposit' || cr.Account_type__c == 'Merchant Services' || cr.Account_type__c == 'Mortgage Loan' || cr.Account_type__c == 'Wholesale Other') 
           &&  (cr.Account_type_detail__c == '--None--' || cr.Account_type_detail__c == '' || cr.Account_type_detail__c == Null))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Account type detail: Value is required');
            ApexPages.addMessage(message);                        
            validsave = false;
        }
        
        if((((assignDisplayExemptOverride)|| (assignDisplayExemptOverrideforACKoverride) || (assignDisplayExemptOverrideforRESPoverride)) && (Schema.sObjectType.Case.fields.Exempt_from_CAO_Reporting_Override__c .isUpdateable()) && ((cr.Exempt_from_CAO_Reporting_Override__c == null || cr.Exempt_from_CAO_Reporting_Override__c == ''))) || (!((assignDisplayExemptOverride)|| (assignDisplayExemptOverrideforACKoverride) || (assignDisplayExemptOverrideforRESPoverride)) && (Schema.sObjectType.Case.fields.Exempt_from_CAO_Reporting_Override__c .isUpdateable()) && ((cr.Exempt_from_CAO_Reporting_Override__c == null || cr.Exempt_from_CAO_Reporting_Override__c == '')) && ((prevValueOfExmpComment)) ) )
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'CAO Management Override Comments: Value is Required.');
            ApexPages.addMessage(message);                        
            validsave = false;
        }
        if(cr.Acknowledgement_Date_Time_Sent__c!=null && cr.Mandated_Acknowledgement_SLA_Date__c!=null && cr.Acknowledgement_Date_Time_Sent__c.date() > cr.Mandated_Acknowledgement_SLA_Date__c.date() && ( cr.SLA_Missed_Comments__c==null || cr.If_SLA_Missed_Provide_Reason_s__c==null))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'If SLA is Missed, Provide Reason(s) and SLA Missed Comments fields are required.');
            ApexPages.addMessage(message);                        
            validsave = false;
            
        } 
        
        else if(cr.Mandated_Response_Extension_SLA_Date__c!=null && cr.Response_Date_Time_Sent__c!=null && cr.Response_Date_Time_Sent__c.date() > cr.Mandated_Response_Extension_SLA_Date__c.date()  && ( cr.SLA_Missed_Comments__c==null || cr.If_SLA_Missed_Provide_Reason_s__c==null))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'If SLA is Missed, Provide Reason(s) and SLA Missed Comments fields are required.');
            ApexPages.addMessage(message);                        
            validsave = false;
        }    
        
        
        else if(Closeddate!=null && cr.Mandated_Response_Extension_SLA_Date__c!=null && cr.Response_Date_Time_Sent__c==null && cr.status=='Closed' && (cr.Origin != 'Third Party' && cr.Source_System__c !='') && Closeddate.date() > cr.Mandated_Response_Extension_SLA_Date__c.date()  && ( cr.SLA_Missed_Comments__c==null || cr.If_SLA_Missed_Provide_Reason_s__c==null))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'If SLA is Missed, Provide Reason(s) and SLA Missed Comments fields are required.');
            ApexPages.addMessage(message);                        
            validsave = false;
        }    
        
        else if(cr.Mandated_Response_Extension_SLA_Date__c==null && cr.Response_Date_Time_Sent__c!=null && cr.Mandated_Response_SLA_Date__c!=null && cr.Response_Date_Time_Sent__c.date() > cr.Mandated_Response_SLA_Date__c.date()  && ( cr.SLA_Missed_Comments__c==null || cr.If_SLA_Missed_Provide_Reason_s__c==null))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'If SLA is Missed, Provide Reason(s) and SLA Missed Comments fields are required.');
            ApexPages.addMessage(message);                        
            validsave = false;
        }
        
        else if(Closeddate!=null && cr.Mandated_Response_Extension_SLA_Date__c==null && cr.Response_Date_Time_Sent__c==null && cr.status=='Closed' && (cr.Origin != 'Third Party' && cr.Source_System__c !='') && cr.Mandated_Response_SLA_Date__c!=null && Closeddate.date() > cr.Mandated_Response_SLA_Date__c.date() && ( cr.SLA_Missed_Comments__c==null || cr.If_SLA_Missed_Provide_Reason_s__c==null))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'If SLA is Missed, Provide Reason(s) and SLA Missed Comments fields are required.');
            ApexPages.addMessage(message);                        
            validsave = false;
        }
        
        if(cr.CAP_Card_Fulfillment_Number__c != Null && cr.CAP_Card_Fulfillment_Number__c != ''){
            if(((cr.Client_Acknowledgement_Requested__c != Null && cr.Client_Acknowledgement_Requested__c != '' && cr.Client_Acknowledgement_Requested__c != 'N/A')) && (!(cr.CAP_Card_Fulfillment_Number__c.isNumeric()) || (cr.CAP_Card_Fulfillment_Number__c != Null && cr.CAP_Card_Fulfillment_Number__c != '' && cr.CAP_Card_Fulfillment_Number__c.length() != 16))){
                ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'CAP Card Fulfillment # should be a 16 digit number.');
                ApexPages.addMessage(message);                        
                validsave = false;
            }    
        }
        //September 2022 -- added third party condition
        if((cr.Client_Acknowledgement_Requested__c != Null && cr.Client_Acknowledgement_Requested__c != '' && cr.Client_Acknowledgement_Requested__c != 'N/A') && cr.Status == 'Closed' && (cr.Origin != 'Third Party' && cr.Source_System__c !='') && (cr.CAP_Card_Fulfillment_Number__c == Null || cr.CAP_Card_Fulfillment_Number__c == '')){
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'CAP Card Fulfillment # field is required on case closure, when Client Acknowledgement Requested ($) field is selected.');
            ApexPages.addMessage(message);                        
            validsave = false;  
        }
        
        if((cr.Client_Acknowledgement_Requested__c != Null && cr.Client_Acknowledgement_Requested__c != '' && cr.Client_Acknowledgement_Requested__c != 'N/A') && cr.Status == 'Closed' && (cr.Origin != 'Third Party' && cr.Source_System__c !='') && cr.CAP_Card_Fulfillment_Date__c == Null){
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'CAP Card Fulfillment Date field is required on case closure, when Client Acknowledgement Requested ($) field is selected.');
            ApexPages.addMessage(message);                        
            validsave = false;  
        }
        // Added below code for March'22 Release
        // Changes start for June 2023
            if(cr.Status == 'Closed' && cr.Sales_or_Business_Practice_Concern__c == 'Yes' && (cr.Research_Supports_SalesBus_Concern__c == Null || cr.Research_Supports_SalesBus_Concern__c == '') ){
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Research Denotes Sales Practice Concern field is required on case closure, when Sales Practice Concern? is selected.');
            ApexPages.addMessage(message);                        
            validsave = false;  
        }
        // Changes end for June 2023
        // Added Referral Opt in and Compliance override NOT NUll condition as well in Apr'22 Release
        if(cr.Type == 'Complaint' && (cr.Origin != 'Third Party' && cr.Source_System__c !='') && (cr.Status == 'Closed' || 
                                                                                                  (cr.Referral_Opt_In__c !=null && cr.Referral_Opt_In__c !='') || (cr.Compliance_Override_Reason__c !=null && cr.Compliance_Override_Reason__c !='')) && 
           ((cr.Alleged_Discrimination__c != 'Yes' && cr.Alleged_Discrimination__c != 'No') ||
            (cr.Alleged_UDAAP_Issue__c != 'Yes' && cr.Alleged_UDAAP_Issue__c != 'No') ||
            (cr.Alleged_Improper_Sales_Bus_Practice__c != 'Yes' && cr.Alleged_Improper_Sales_Bus_Practice__c != 'No') ||
            (cr.Identified_as_Miltary_Service__c != 'Yes' && cr.Identified_as_Miltary_Service__c != 'No') ||
            (cr.Identified_as_Elder_Disabled__c != 'Yes' && cr.Identified_as_Elder_Disabled__c != 'No') ||
            (cr.FROM_an_Attorney__c != 'Yes' && cr.FROM_an_Attorney__c != 'No') ||
            (cr.FROM_a_Regulator_Govt_Agency_Agency__c != 'Yes' && cr.FROM_a_Regulator_Govt_Agency_Agency__c != 'No') ||
            (cr.PCQ_Q2_A__c != 'Yes' && cr.PCQ_Q2_A__c != 'No'))){
                ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'For Complaint Case Type: Discrimination Concern?, Sales Practice Concern?, UDAAP, Fair Banking & Fair Lending Concern?, Military/Servicemember Concern?, Elder/Disabled Adult Concern?, Law/Regulation Cited or Implied?,  FROM an Attorney? and FROM a Regulator/Govt Agency/Agency? can only be Yes or No.');
                ApexPages.addMessage(message);                        
                validsave = false;
            }
        //October changes start --> changed error msg
        if(cr.Type=='Complaint' && cr.Special_Initiatives__c=='CMI' && cr.PCQ_Q2_A__c == 'Yes'  && cr.Law_or_Regulation_Violated__c != null && cr.Law_or_Regulation_Violated__c.contains('No Law/Regulation Cited or Implied'))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'You may not select a value of "No Law/Regulation Cited or Implied" when you have indicated "Yes" in the field Law/Regulation Cited or Implied?');
            ApexPages.addMessage(message); 
            validsave=false;
        }
        
        if(cr.Type=='Complaint' && cr.Special_Initiatives__c=='CMI' && cr.PCQ_Q2_A__c == 'No' && cr.Law_or_Regulation_Violated__c != null){
            regLaws = cr.Law_or_Regulation_Violated__c.split(';');
        }
        
        //October changes start --> changed error msg
        if(cr.Type=='Complaint' && cr.Special_Initiatives__c=='CMI' && cr.PCQ_Q2_A__c == 'No'  && ((cr.Law_or_Regulation_Violated__c != null && cr.Law_or_Regulation_Violated__c.contains('No Law/Regulation Cited or Implied') && regLaws.size() > 1) || (cr.Law_or_Regulation_Violated__c == null) || (cr.Law_or_Regulation_Violated__c != null && !(cr.Law_or_Regulation_Violated__c.contains('No Law/Regulation Cited or Implied')) && regLaws.size() >=1)))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'You may not select a value other than "No Law/Regulation Cited or Implied" when you have indicated "No" in the field Law/Regulation Cited or Implied?');
            ApexPages.addMessage(message); 
            validsave=false;
        }
        
        if(cr.Type=='Complaint' && cr.Special_Initiatives__c=='CMI' && cr.Client_Follow_Up_Needed__c=='Yes' && cr.PCQ_Q1__c=='Yes')
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'The selection of ‘Client Follow-up Needed’ = ‘Yes’ is not valid when ‘Resolved at POC’ is ‘Yes’. (Case cannot be resolved if follow up is required)');
            ApexPages.addMessage(message);                        
            validsave = false;
        }
        if(cr.Legal_Review_of_Case_Needed__c=='Yes' && (cr.Legal_Review_Disposition__c=='' || cr.Legal_Review_Disposition__c==null || cr.Legal_Review_Disposition__c=='--None--'))
        {
            ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Legal Review Disposition? is required.');
            ApexPages.addMessage(message);                        
            validsave = false;
        }
        if(cr.Description != '' && cr.Description!= Null){
            if(cr.Description.replaceAll( '\\s+', '').length() < 10)
            {
                ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Client Feedback should be a minimum of 10 characters.');
                ApexPages.addMessage(message); 
                validsave=false;
            }
        }
        if(cr.Resolution_Comments__c != '' && cr.Resolution_Comments__c!= Null){
            if(cr.Resolution_Comments__c.replaceAll( '\\s+', '').length() < 10)
            {
                ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Resolution Comments should be a minimum of 10 characters.');
                ApexPages.addMessage(message); 
                validsave=false;
            }
        }
        if(cr.Submitter_Feedback__c != null && (cr.Submitter_Feedback__c.contains ('Allegation Tracking') || cr.Submitter_Feedback__c.contains('Client/Case Profile')||cr.Submitter_Feedback__c.contains ('Comments')||cr.Submitter_Feedback__c.contains ('Resolved at POC')||cr.Submitter_Feedback__c.contains ('Other')) && (cr.Submitter_Feedback_Comments__c == null ||cr.Submitter_Feedback_Comments__c == '') ){
                ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Submitter Feedback Comments :You must enter a value');
                ApexPages.addMessage(message); 
                validsave=false;
        }
        
        
        if(cr.Submitter_Feedback__c != null && (cr.Submitter_Feedback__c.contains ('Allegation Tracking') || cr.Submitter_Feedback__c.contains('Client/Case Profile')||cr.Submitter_Feedback__c.contains ('Comments')||cr.Submitter_Feedback__c.contains ('Resolved at POC')||cr.Submitter_Feedback__c.contains ('Other')) && (cr.Submitter_Feedback_Details__c == null ||cr.Submitter_Feedback_Details__c == '') ){
                ApexPages.Message message=new ApexPages.message(ApexPages.severity.ERROR,'Submitter Feedback Details :You must enter a value');
                ApexPages.addMessage(message); 
                validsave=false;
        }
        
        

        return validsave;
    }
    
    private void assignValueToCaseRecord()
    {
        
        if ((cr.Cat_Level_1__c == null || cr.Cat_Level_1__c == '' || cr.Cat_Level_1__c == '--NONE--' ||
             cr.Cat_Level_2__c == null || cr.Cat_Level_2__c == '' || cr.Cat_Level_2__c == '--NONE--' ||
             cr.Cat_Level_3__c == null || cr.Cat_Level_3__c == '' || cr.Cat_Level_3__c == '--NONE--' ||
             cr.Cat_Level_4__c == null || cr.Cat_Level_4__c == '' || cr.Cat_Level_4__c == '--NONE--' || cr.Cat_Level_4__c == 'CLEAR VALUES' ||
             cr.Cat_Level_5__c == null || cr.Cat_Level_5__c == '' || cr.Cat_Level_5__c == '--NONE--' || cr.Cat_Level_5__c == 'CLEAR VALUES')) 
        {
            cr.Cat_Ref_Name__c = null;
        }
        
        if (cr.CIN__c != null) {                
            
            integer cinLength = cr.CIN__c.Trim().Length();
            if (cinLength > 0 && cinLength < 11) {
                integer paddingLength = 11 - cinLength;
                string tempStr = '';
                for (integer i=0; i<paddingLength; i++) tempStr += '0';
                cr.CIN__c = tempStr + cr.CIN__c.Trim();
            }
        }
        
        if (cr.Root_Cause__c == null || cr.Root_Cause__c.trim().length() == 0) {
            cr.Root_Cause__c = cr.Submitter_s_Root_Cause__c;
        }
        
        if (cr.Type!= 'Complaint' && cr.Type != 'Service Request')
        {
            cr.Source_Received_Date__c=Null;
            cr.Service_Standard_Type__c=Null;
        }
        
        if (cr.Type!= 'Complaint')
        {
            cr.PCQ_Q1__c=Null;
            cr.PCQ_Q2__c=Null;
            cr.PCQ_Q2_A__c=Null;
            cr.Law_or_Regulation_Violated__c=Null;
            cr.Other_Regulation_Law__c='';
            cr.PCQ_Q2_B__c=Null;
            cr.High_Risk_Terms__c=Null;
            cr.Other_High_Risk_Terms__c='';
        }
        
        if((cr.Law_or_Regulation_Violated__c<>null) && (CMIHelper.nullifyOtherRegulationLaw(cr)))
        {
            cr.Other_Regulation_Law__c='';
        }
        
        if((cr.High_Risk_Terms__c<>null) && (!(cr.High_Risk_Terms__c.contains('Other'))))
        {
            cr.Other_High_Risk_Terms__c='';//Added for CMI 2014
        }
        
        if(cr.Type!='Complaint' && cr.Special_Initiatives__c==Null)
        {            
            cr.PCQ_Q1__c=Null;
            cr.PCQ_Q2__c=Null;
            cr.PCQ_Q2_A__c=Null;
            cr.Law_or_Regulation_Violated__c=Null;
            cr.Other_Regulation_Law__c='';
            cr.PCQ_Q2_B__c=Null;
            cr.High_Risk_Terms__c=Null;
            cr.Other_High_Risk_Terms__c='';//Added for CMI 2014
        }
        if(cr.status=='Closed' && countOfComments!=null && countOfComments==0)
        {
            cr.Case_Comments_Reviewed__c=true;
        }
    }   
    public PageReference save()     
    {
        clearNotNeededFields();
        if(cr.Origin == 'CMIServiceFinanceStandalone'){
            CMIClientManagement_ControllerExtension CMIClientM = new CMIClientManagement_ControllerExtension(stdController);
            CMIClientM.counterPartyvalueChange();
        }
        //manoj added for feb 2023
        if(cr.Product_Code__c!=null && cr.Product_Code__c!='')
        {
            //List<Default_Account_Type_Detail__mdt> AD = Default_Account_Type_Detail__mdt.getAll().values();
            Default_Account_Type_Detail__mdt[] AD = [SELECT DeveloperName, Account_Type_Detail_Value__c
                                                                 FROM Default_Account_Type_Detail__mdt];
            for(Default_Account_Type_Detail__mdt ADvalue:AD)
            {
                if(ADvalue.DeveloperName==cr.Product_Code__c)
                {
                    cr.Account_Type_Detail__c=ADvalue.Account_Type_Detail_Value__c;    
                }
                
            }
        }
        
        if (validateData()) 
        {
            
            CMIHelper.nullifyServicingFields(cr);
            assignValueToCaseRecord();
            /*if(cr.PCQ_Q2_A__c!='Yes')
{
cr.Law_or_Regulation_Violated__c='No Law/Regulation Cited or Implied';
cr.Other_Regulation_Law__c='';  
}*/         
            if(fetchCompleteSearchResult != null && performCreateAccount == True){
                createAccount(fetchCompleteSearchResult);    
            }  
            
            if(
                cr.Type == 'Complaint')
            {
                defaultCAPCQQuestions(cr);
                
                populateLowValueHRT(cr); 
                
                populateIsHRTTriggeringCEForUncommonIssue(cr);
            }
            /*if(cr.CIF__c!=Null && cr.CIF__c!= '' ){
cr.Client_Indicator__c = 'hBBT';
} 
else if(cr.CIN__c!=Null && cr.CIN__c!= '' ){
cr.Client_Indicator__c = 'hST';
}*/  
            
            try
            {
                if(cr.Special_Initiatives__c <> null && cr.Special_Initiatives__c <> 'CMI Pilot 2013')
                {                    
                    VerifyClientHelper.createOrUpdateAccountRecordWithCRSData(cr);  
                    CMIHelper.linkAccountCaseAndSTProduct(cr);
                    
                    
                }
            }
            catch(DmlException err)
            {
                ApexPages.addMessages(err);
            }
            
            if(cr.Referral_Opt_In__c != null && cr.Referral_Opt_In__c !='' && cr.SME_Target_Date__c==Null)
            {
                BusinessHours busHrs = [select id, name from businesshours where name='Mandated Days'];
                Integer noOfBDToAdd;
                if(cr.Referral_Opt_In__c=='Third Party Complaint Log' && cr.Origin=='Third Party' &&  cr.Source_System__c!=Null)
                {
                    noOfBDToAdd=20;
                    assignTargetDate(busHrs,noOfBDToAdd);
                }
                else
                {
                    noOfBDToAdd=7;
                    assignTargetDate(busHrs,noOfBDToAdd);
                }
            }
            if(sectiontoshow=='section1')
            {
                saveCEReferral(complianceReferralRecord,cr);
            }
            if(sectiontoshow=='section2')
            {
                saveComplianceEvaluation(ceSummary,cr);
            }
            
            CMIHelper.changeCategoryToNone(cr);
            
            updateExceptionDisposition(cr);
            
            if(cr.Referral_Opt_In__c!='' && cr.Referral_Opt_In__c!=null && cr.Referral_Opt_In__c!='Reputational Risk Review' &&  cr.CL_Exception_Review_Disposition__c!='Investigation Required' && cr.CL_Exception_Review_Disposition__c!='No Investigation Required' && (cr.CL_Exception_Review_Disposition__c!='Pending Review'||(cr.CL_Exception_Review_Disposition__c=='Pending Review'&&(cr.Referral_Opt_In__c.contains('Tier 3 Complaint Review'))||(cr.Referral_Opt_In__c.contains('General Compliance Concern'))||(cr.Referral_Opt_In__c.contains('Technology/System/Data Issue'))||(cr.Referral_Opt_In__c.contains('ACADIA Alert/Production Incident'))||(cr.Referral_Opt_In__c.contains('Sales Practice Review'))))&& cr.Fair_Banking_C_L_Disposition__c!='Pending Review' && cr.Fair_Credit_C_L_Disposition__c!='Pending Review' && cr.Lending_Savings_C_L_Disposition__c!='Pending Review' && cr.Other_Mortgage_CL_Only_C_L_Disposition__c!='Pending Review'&& cr.SCRA_C_L_Disposition__c!='Pending Review' && cr.Deposit_Others_C_L_Disposition__c!='Pending Review' && cr.WHL_Exception_Disposition__c!='Pending Review' && cr.PWM_Exception_Disposition__c!='Pending Review')
            {                
                checkOptInAndUpdateExceptionDisposition(optInPreviousValue,exceptionDispositionPreviousValue,cr,referralOptInPrevVal);
                system.debug('inside populating compliance referral trigger');
            }            
            else
            {
                updateComplianceReferralDispositionForReferralOptIn(cr,referralOptInPrevVal);
            }
            /*if(cr.Referral_Opt_In__c != null && cr.Referral_Opt_In__c.contains('Reputational Risk Review') && cr.Reputational_Risk_Disposition__c!='Investigation Required' && cr.Reputational_Risk_Disposition__c!='No Investigation Required')
{
cr.Reputational_Risk_Disposition__c='Pending Review';
}

else if((cr.Referral_Opt_In__c == null || cr.Referral_Opt_In__c =='') || (cr.Referral_Opt_In__c != null && cr.Referral_Opt_In__c !='' && !cr.Referral_Opt_In__c.contains('Reputational Risk Review')) )
{
cr.Reputational_Risk_Disposition__c='';
}*/
            
            if(cr.CE_Submission_Reassignment__c!=null)
            {
                cr.CE_Submission_Process__c=cr.CE_Submission_Reassignment__c;
            }
            commonMethodToNullifyContact(cr,teammateSearchOldValue);
            commonMethodForCaseCreationOrEdit(cr);
            CMIBaseClass.clearAccountTypeDetail(cr);
            
            /*if(cr.status=='Closed' && cr.origin=='Survey' && checkStatus!='Closed')
            {
                Tlog__c log= new Tlog__c();
                insert log;
                Concentrix__e con=new Concentrix__e();
                con.Truist_Control_Transaction_Log_Id__c=log.id;
                con.CIF__c=cr.CIF__c;
                Database.SaveResult sr = EventBus.publish(con);
                if (sr.isSuccess()) 
                {
                    System.debug('Successfully published event.');
                }
                
            }*/
            
            PageReference pSave;
            //return this.stdcontroller.save(); 
            pSave=this.stdcontroller.save();
            if(pSave!=null)
            {
                
                if(cr.Alerts_Number__c!=null && cr.status=='Closed' && cr.origin=='Survey' && checkStatus!='Closed')
                {
                    Tlog__c log= new Tlog__c();
                    log.Case__c=cr.id;
                    log.Integration_Status__c='Initiated';
                    log.Retry_Count__c=0;
                    insert log;
                    Concentrix__e con=new Concentrix__e();
                    con.Truist_Control_Transaction_Log_Id__c=log.id;
                    con.Acknowledgement_Date_Time_Sent__c=cr.Acknowledgement_Date_Time_Sent__c;
                    con.Acknowledgement_Methods__c=cr.Acknowledgement_Method__c;
                    con.Alert_Type__c=cr.Alert_Type__c;
                    //con.Case_Owner__c=cr.ownerid;
                    con.Case_Owner__c=ownername;
                    con.CIF__c=cr.CIF__c;
                    con.Case_Type__c=cr.Type;
                    con.Client_Satisfaction_Level__c=cr.Was_Client_Satisfied_with_Resolution__c;
                    con.Date_Time_Closed__c=cr.ClosedDate;
                    con.Date_Time_Opened__c=cr.CreatedDate;
                    con.Extension_Notification_Date_Time_Sent__c=cr.Extension_Notification_Date_Time_Sent__c;
                    con.Final_Response_Date_Tme__c=cr.Response_Date_Time_Sent__c;
                    con.Is_Feedback_Regarding_a_TM_Dept_Supp__c=cr.Is_Feedback_regarding_a_TM_Dept__c;
                    con.ProjectDB__c=cr.ProjectDB__c;
                    con.Relief_Provided__c=cr.Refund__c;
                    con.Relief_Type__c=cr.Type_of_Refund__c;
                    con.Resolution_Comments__c=cr.Resolution_Comments__c;
                    con.Resolution_Methods__c=cr.Resolution_Method__c;
                    con.Resolved_by_Point_of_Contact__c=cr.PCQ_Q1__c;
                    con.Root_Cause_Details__c=cr.Root_Cause_Detail__c;
                    con.Root_Cause__c=cr.Root_Cause__c;
                    con.Source_Case_ID__c=cr.Source_Case_ID__c;
                    con.Source_Received_Date__c=cr.Source_Received_Date__c;
                    con.Status__c=cr.Status;
                    con.Was_Mandated_ACK_SLA_Met__c=cr.Was_Mandated_Acknowledgement_SLA_Met__c;
                    con.Was_Mandated_Response_SLA_Met__c=cr.Was_Mandated_Response_SLA_Met__c;
                    Database.SaveResult sr = EventBus.publish(con);
                    if (sr.isSuccess()) 
                    {
                        System.debug('Successfully published event.');
                    }
                    
                }
                system.debug('ceSummary'+ceSummary);
                cr.Reg_Law_Sub_Topic__c = Null;
                cr.Compliance_Exception_LOB_s_Assigned__c = Null;
                List<Compliance_Evaluation_Summary__c> ceNew= new List<Compliance_Evaluation_Summary__c>();
                List<Compliance_Evaluation_Summary__c> ceEdit= new List<Compliance_Evaluation_Summary__c>();
                for(Compliance_Evaluation_Summary__c CES:ceSummary)
                {   
                    
                    if(CES.Reg_Law_Exception__c == null || CES.Reg_Law_Exception__c =='No Exception'){
                        CES.Reg_Law_Sub_Topic__c = null;
                        CES.Exception_LOB__c = null;
                        if(CES.Reg_Law_Exception__c == null){
                            CES.SME_Review_Completed__c = false;
                        }
                    }
                    
                    //changes start for April 2024 --> logic to popuate subtopic values on case
                    
                    /*if(CES.Reg_Law_Sub_Topic__c == ' '){
                        CES.Reg_Law_Sub_Topic__c = null;
                    }*/
                    
                    system.debug('SMEAssigned:123'+CES.SME_Assigned__c);
                    
                    if((cr.Reg_Law_Sub_Topic__c == null || cr.Reg_Law_Sub_Topic__c == '') && CES.Reg_Law_Sub_Topic__c != null){
                        cr.Reg_Law_Sub_Topic__c = CES.Reg_Law_Sub_Topic__c;
                    }else if(cr.Reg_Law_Sub_Topic__c != null && cr.Reg_Law_Sub_Topic__c != '' && CES.Reg_Law_Sub_Topic__c != null){
                        cr.Reg_Law_Sub_Topic__c += +';'+CES.Reg_Law_Sub_Topic__c;
                    }
                    
                     if((cr.Compliance_Exception_LOB_s_Assigned__c == null || cr.Compliance_Exception_LOB_s_Assigned__c == '') && CES.Exception_LOB__c != null){
                        cr.Compliance_Exception_LOB_s_Assigned__c = CES.Exception_LOB__c;
                    }else if(cr.Compliance_Exception_LOB_s_Assigned__c != null && cr.Compliance_Exception_LOB_s_Assigned__c != '' && CES.Exception_LOB__c != null){
                        cr.Compliance_Exception_LOB_s_Assigned__c += +';'+CES.Exception_LOB__c;
                    }
                    
                    //changes end for April 2024
                     
                     if(CES.id==Null)
                     {                         
                         
                         if(cr.SME_Target_Date__c!=Null)
                         {
                             CES.SME_Target_Date__c=cr.SME_Target_Date__c;
                         }
                            
                         ceNew.add(CES);
                     }
                     else
                     {
                         if(cr.SME_Target_Date__c!=Null && CES.SME_Target_Date__c!=Null)
                         {
                             CES.SME_Target_Date__c=cr.SME_Target_Date__c;
                         }
                         ceEdit.add(CES);
                     }
                     
                }
                
                if(ceNew!=Null && ceNew.size() > 0 && (Schema.sObjectType.Compliance_Evaluation_Summary__c.fields.SME_Review_Needed__c.isUpdateable()))
                {  
                    upsert ceNew;
                }
                if(ceEdit!=Null && ceEdit.size() > 0 && (Schema.sObjectType.Compliance_Evaluation_Summary__c.fields.SME_Review_Needed__c.isUpdateable()))
                {
                    update ceEdit;
                }
                
                if(ceSummary.size()>0){
                    update cr;    
                }
                
                
            }
            return pSave;
            
        }
        else 
        {
            
            
            PageReference pageRef = ApexPages.currentPage();
            pageRef.setRedirect(false);
            return pageRef;
        } 
    } 
    
    public void insertRow()
    {
        insertNewRow(complianceReferralRecord,options); 
    }
   
    //Manoj research on Compliance Table 
    public void insertRow1()
    {   
        
         
        if(ceSummary.size() > 0){
            if(ceSummary.get(ceSummary.size() - 1).Reg_Law_Sub_Topic__c == '--None--'){ 
            ceSummary.get(ceSummary.size() - 1).Reg_Law_Sub_Topic__c = ' ';  
            }
        }
        
        Compliance_Evaluation_Summary__c summaryRecord=new Compliance_Evaluation_Summary__c();
        summaryRecord.Case_Number__c=cr.id;
        //summaryRecord.SME_Review_Needed__c = 'Yes';
         if(cr.SME_Target_Date__c!=Null)
         {
              summaryRecord.SME_Target_Date__c=cr.SME_Target_Date__c;
         }

        // US1728998 - (DR-4275) C.1 - Set Default SME Review Needed to Yes
        if(summaryRecord.Reg_Law_Name__c!='No Reg/Law Exception Found' ) {
            summaryRecord.SME_Review_Needed__c='Yes';
        }           

        ceSummary.add(summaryRecord); 
        insertNewRow1(ceSummary,options);
        //disableAddButton=actionOnRegLaw1(ceSummary,subTopicoptions);
    }
    
    public void deleteRow()
    {
        disableAddButton=false;        
        deleteAddedRow(complianceReferralRecord);        
    }  
    
    public void deleteRow1()
    {
        disableAddButton=false;
        //August changes start        
        makeArcherRequired = deleteAddedRow1(ceSummary); 
        //August changes start
    }  
    
    public void actionOnRegLawException()
    {        
        
        actionOnRegLawException(complianceReferralRecord);       
    }
    
    public void actionOnRegLawExceptionCES()
    {        
        
        makeArcherRequired = actionOnRegLawExceptionCES(ceSummary);   
        //makeArcherRequired = True;
    }
    
    public void actionOnSmeReviewNeeded(){
        actionOnSMERvwNeededCES(ceSummary);    
    }
    
    public void actionOnRegLaw()
    {
         system.debug('Action on reg lawabove');
        disableAddButton=actionOnRegLaw(complianceReferralRecord);
    }
   //Changes start for April 2024
   public void actionOnRegLaw1()
    {
       
        disableAddButton=actionOnRegLaw1(ceSummary);
        
    }
   //Changes End for April 2024 
   
    
    public void checkOptInAndNullifyReferralDisposition()
    {        
        checkOptInAndNullifyReferralDisposition(cr,exceptionDispositionPreviousValue);             
    }
    public void nullifyCAP(){
        if(cr.Client_Acknowledgement_Requested__c == 'N/A' || cr.Client_Acknowledgement_Requested__c == '' || cr.Client_Acknowledgement_Requested__c == Null){
            cr.CAP_Card_Fulfillment_Number__c = Null;
            cr.CAP_Card_Fulfillment_Date__c = Null;
        }
    }
    public void legalReviewDepToNone(){
        cr.Legal_Review_Disposition__c=null;
    }
    
    
    public void assignTargetDate(BusinessHours bhDefault,Integer noOfBDToAdd)
    {       
        
        DateTime dt;                
        dt  = system.now();    
        
        integer dayCounter = 0;
        
        //Changes start for August 2024 :- US1328948: (DR-4144) D.1 - SME Target Date
        //Added this logic so that if case created before 8 Am, it should take same day in count while
        //calculating SLA Target Date. As business hours are 8 Am to 6 PM.
        integer hourFromTime = dt.hour();
        system.debug('hours'+hourFromTime);
        
        //code to make time 6 PM if Reg/Law created after time
        if((hourFromTime < 8) || (hourFromTime >= 18)){
            dt = Datetime.newInstance(Date.today(),Time.newInstance(18, 0, 0, 0));
        }
        
        if(hourFromTime < 8){
            noOfBDToAdd = noOfBDToAdd - 1;
        }
        //Changes End for August 2024 :- US1328948: (DR-4144) D.1 - SME Target Date
        
        DateTime newTargetDate = dt+1;
        
        dayCounter = dayCounter + 1;
        
        boolean endofWhile = false;
        
        system.debug('before 1st do newSLADate'+newTargetDate);
        do
        {
          boolean a=BusinessHours.isWithin(bhDefault.id,newTargetDate);
          if(a==false)
          newTargetDate=newTargetDate+1;   
        }
        while(BusinessHours.isWithin(bhDefault.id,newTargetDate)==false);
        
        system.debug('After first do newTargetDate'+newTargetDate);
        
        do
        {
          boolean a=BusinessHours.isWithin(bhDefault.id,newTargetDate+1);
          system.debug('2nd While loop old SLA Date'+newTargetDate);
          if(a==true)
          {    
              newTargetDate=newTargetDate+1;
              system.debug('2nd While loop new SLA Date'+newTargetDate);
              dayCounter = dayCounter + 1;
          } 
          if((a == false))
          {
                newTargetDate=newTargetDate+1;
             //Changes start for August 2024 :- US1328948: (DR-4144) D.1 - SME Target Date
              a=BusinessHours.isWithin(bhDefault.id,newTargetDate);
             /* if(a == true){
                dayCounter = dayCounter + 1;    
              }*/
              //Changes End for August 2024 :- US1328948: (DR-4144) D.1 - SME Target Date
          }
          if(dayCounter >= noOfBDToAdd)
          {
                endofWhile = true;    
          }
        }
        while(endofWhile == false);   
                      
        cr.SME_Target_Date__c = newTargetDate;
        
   
     }
    
    //changes for February 2023
    public class CIFSearchResult
    {
        private boolean assignIndividual = false;
        //private string assignPartyId;
        private string assignName;
        private string assignTIN;
        private string assignTINType;
        private Date assignDOB;
        private string assignAddressLine1;
        private string assignCity;
        private string assignState;
        private string assignZip;
        private string assignCountry;
        private string assignPhone;
        private string assignEmail;
        private boolean isPrimaryAccountType;
        private string assignFirstName;
        private string assignEntityName;
        private string assignLastName;
        private string assignCIF;
        public string address{get;set;}
        //This property is used to assign the value of Primary Account Type for more than one Client linked to a particular Account Number
        public boolean assignIsPrimaryAccountType
        {
            get
            {
                return isPrimaryAccountType;
            }
            set
            {
                isPrimaryAccountType=value;
            }
            
        }
        
        //This property is used to assign value to Indiviual mentioning whether the client is Business or Individual 
        public boolean Individual
        {
            get
            {
                return assignIndividual;   
            }
            set
            {
                assignIndividual=value;
            }
        }        
        
        //This property is used to assign Name 
        public string Name
        {
            get
            {
                return assignName;
            }
            set
            {
                assignName = value;
            }
        }
        
        //This property is used to assign TIN 
        public string TIN
        {
            get
            {
                return assignTIN;
            }
            set
            {
                assignTIN = value;
            }
        }
        
        //This property is used to assign TINType
        public string TINType
        {
            get
            {
                return assignTINType;
            }
            set
            {
                assignTINType = value;
            }
        }
        
        //This property is used to assign DOB for the Individual Client
        public Date DOB
        {
            get
            {
                return assignDOB;
            }
            set
            {
                assignDOB = value;
            }
        }
        
        //This property is used to assign Address Line 1
        public string AddressLine1
        {
            get
            {
                return assignAddressLine1;
            }
            set
            {
                assignAddressLine1 = value;
            }
        }
        
        //This property is used to assign City
        public string City
        {
            get
            {
                return assignCity;
            }
            set
            {
                assignCity = value;
            }
        }
        
        //This property is used to assign State
        public string State
        {
            get
            {
                return assignState;
            }
            set
            {
                assignState = value;
            }
        }
        
        //This property is used to assign Zip
        public string Zip
        {
            get
            {
                return assignZip;
            }
            set
            {
                assignZip = value;
            }
        }
        
        //This property is used to assign Country
        public string Country
        {
            get
            {
                return assignCountry;
            }
            set
            {
                assignCountry = value;
            }
        }
        
        //This property is used to assign Phone
        public string Phone
        {
            get
            {
                return assignPhone;
            }
            set
            {
                assignPhone = value;
            }
        }
        
        //This property is used to assign Email
        public string Email
        {
            get
            {
                return assignEmail;
            }
            set
            {
                assignEmail = value;
            }
        }        
        
        //This property is used to assign CIF of the Individual or Organization
        public string CIF
        {
            get
            {
                return assignCIF;
            }
            set
            {
                assignCIF = value;
            }
        }
        //START Credit Dispute Release 1
        public string FirstName
        {
            get
            {
                return assignFirstName;
            }
            set
            {
                assignFirstName = value;
            }
        }
        
        //Use the property to assign Last Name
        public string LastName
        {
            get
            {
                return assignLastName;
            }
            set
            {
                assignLastName = value;
            }
        }
        
        // END Credit Dispute Release 1
        
        
        
    }
    //changes for February 2023
    
    /*public void toMakeSelecteAllRegLawCitedToNull(){
cr.Law_or_Regulation_Violated__c = '';    
}*/

//Feb 2025
public void clearReliefFields()
{
    cr.Remediation__c =Null;
    cr.Type_of_Refund__c=Null;    
}
//Feb 2025
public void defaultSelectSpecificComplaintIndicatorTerm(){
    
    
    String priorContacts = cr.Number_of_Prior_Contacts__c;
    String highRiskTerms = cr.High_Risk_Terms__c;
    String complaint = 'Client Described Issue As \'Complaint\'';
    String prior = 'Prior issue not resolved as expected';
    
    List<String> selectedValues = new List<String>();
    if(!string.isBlank(highRiskTerms)){
        selectedValues = highRiskTerms.split(';');
    }
    
    
    Boolean hasComplaint = selectedValues.contains(complaint);
    Boolean hasPrior     = selectedValues.contains(prior);
    
    if(priorContacts == null || String.isBlank(priorContacts) || priorCOntacts == 'No Prior Contacts Noted' ||  priorCOntacts == 'None'){
        if(!hasComplaint){
            selectedValues.add(complaint);
        }
        if(hasPrior){
            selectedValues.remove(selectedValues.indexof(prior));
        }
            
        
    }
    else{
        if(!hasComplaint){
            selectedValues.add(complaint);
        }
        if(!hasPrior){
            selectedValues.add(prior);
        }
        
    }
      cr.High_Risk_Terms__c = String.join(selectedValues, ';');
    
    String priorContactsUtilized = cr.Prior_Contacts_Utilized__c;
    Set<String> existingPriorContactsUtilizedValues = new Set<String>();
    
    if(!String.isBlank(priorContactsUtilized)){
        existingPriorContactsUtilizedValues.addAll(priorContactsUtilized.split(';'));
    }
    
    String noPriorValue ='No Prior Contacts Noted' ;
        
        if(cr.Number_of_Prior_Contacts__c == 'No Prior Contacts Noted'){
            existingPriorContactsUtilizedValues.add(noPriorValue);
        }
        else{
            existingPriorContactsUtilizedValues.remove(noPriorValue);
        }
        cr.Prior_Contacts_Utilized__c = string.join(new List<string>(existingPriorContactsUtilizedValues),';');
        
        
    }
    public void clearDependentFields(){
        if(cr.Reported_in_IRM__c != '' || cr.Reported_in_IRM__c != null){
            cr.IRM__c = null;
            cr.Other_IRM_s__c = null;
            cr.Control__c = null;
        }
    }
    
    
}