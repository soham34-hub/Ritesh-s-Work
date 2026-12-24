@SuppressWarnings('PMD.ApexCRUDViolation')
/*
* Author : IBM
* Date: 10 October 2020
* Description: This controller is linked to the Search Component which handles Web-Service invocation 
* for searching an existing Client in CIF.
* CIF Interim Search M11 2020
* This Component is used when the User comes from 2  flows for Client Advocacy
* 1. AS Client Advocacy User from Home screen.
* 2. As Client Advocacy User from New Case.    
* 
*/
global without sharing class CIFSearchClient_Controller
{   
    //Search By variable
    private string searchBy;
    
    //start of code comparison changes
    public String SessionId{get;set;}
    public String IpAddress{get;set;}
    public String RACFID{get;set;}
    public String UserName{get;set;}    
    public Boolean renderPage{get;set;}
    public Boolean renderRedirectPage{get;set;}
    public String wrapperUrl{get;set;}
    public String browser{get;set;}
    private String selectedCIF ;
    private boolean searchByAccount{get;set;}
    
    private String transactionDetails;
    //end of code comparison changes
    
    //This property is used to find the Search By criteria set by the User
    public string assignSearchBy
    {
        get
        {
            return searchBy;
        }
        set
        {
            searchBy=value;
        }
    }    
    
    private string firstName;
    
    //This property is used to assign first name 
    public string assignFirstName
    {
        get
        {
            return firstName;
        }
        set
        {
            firstName = value;
        }
    } 
    private string lastName;
    //This property is used to assign last name
    public string assignLastName
    {
        get
        {
            return lastName;
        }
        set
        {
            lastName = value;
        }
    }
    
    private string entityName;
    public string assignEntityName
    {
        get
        {
            return entityName;
        }
        set
        {
            entityName = value;
        }
    } 
    
    
    //PageBlock Section Rendering Variables     
    private string TIN;
    //This property is used for assigning TIN
    public string assignTIN
    {
        get
        {
            return TIN;
        }
        set
        {
            TIN = value;
        }
    }
    
    private string CIF;
    //This property is used to assign CIF provided by the User -Kajal
    public string assignCIF
    {
        get
        {
            return CIF;
        }
        set
        {
            CIF=value;
        }
    }
    
    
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
    
    private string accountType;
    //This property is used to assign Account Type
    public string assignaccountType
    {
        get
        {
            return accountType;
        }
        set
        {
            accountType=value;
        }
    }
    
    private string bankNumber;
    //This property is used to assign Bank Number
    public string assignBankNumber
    {
        get
        {
            return bankNumber;
        }
        set
        {
            bankNumber=value;
        }
    }
    
    private boolean isAccountNumberVisible;
    //This property is used to assign whether Account Number is visible or not
    public boolean assignIsAccountNumberVisible
    {
        get
        {
            return isAccountNumberVisible;
        }
        set
        {
            isAccountNumberVisible=value;
        }
    } 
    private boolean isPersonNameVisible;
    //This property is used to assign whether person name is visible or not
    public boolean assignIsPersonNameVisible
    {
        get
        {
            return isPersonNameVisible;
        }
        set
        {
            isPersonNameVisible=value;
        }
    } 
    
    
    private boolean isTINVisible;
    //This property is used to assign whether TIN is visible or not
    public boolean assignIsTINVisible
    {
        get
        {
            return isTINVisible;
        }
        set
        {
            isTINVisible=value;
        }
    } 
    
    private boolean isEntityNameVisible;
    //This property is used to assign whether CIF is visible or not
    public boolean assignIsEntityNameVisible
    {
        get
        {
            return isEntityNameVisible;
        }
        set
        {
            isEntityNameVisible=value;
        }
    } 
    
    
    private boolean isCIFVisible;
    //This property is used to assign whether CIF is visible or not
    public boolean assignIsCIFVisible
    {
        get
        {
            return isCIFVisible;
        }
        set
        {
            isCIFVisible=value;
        }
    } 
    
    
    private boolean IsCreateDisabled;
    //This property is used to assign whether Create is disable or not
    public boolean assignIsCreateDisabled
    {
        get
        {
            return isCreateDisabled;
        }
        set
        {
            isCreateDisabled=value;
        }
    }     
    
    //Component Attributes Assigning Variables
    
    private Case caseRecord;
    //This property is used to assign case record
    public Case assignCaseRecord
    {
        get
        {
            return caseRecord;
        }
        set
        {
            caseRecord=value;
        }
    }     
    
    private string invocationPoint;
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
    
    private string resultsMessage;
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
    
    //Start Changes for CMI 2014 Release 2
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
    
    //End Changes for CMI 2014 Release 2 
    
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
    
    //Account Related Variable
    
    private account accountRecord;    
    private String address;    
    private String personAccount;    
    private boolean IsIndividual{get;set;}
    
    //Wrapper Class variable and Map Variable stores Party Id as key and Wrapper Object as Value
    private List<CIFSearchResult> searchResults;
    
    //This property is used to assign CIF search result 
    public List<CIFSearchResult> assignSearchResults
    {
        get
        {
            return searchResults;
        }
        set
        {
            searchResults =value;
        }
    }
    
    //This variable and its property is used to close the Modal after the user selects a value   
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
    
    private Map<string, CIFSearchResult> resultsMap{get;set;}       
    
    //Variable to track the number of times the user has attempted search
    private Integer countOfSearchAttempts=0;    
    
    //variable to hold the exception while searching client
    private String errorMessage='';
    
    //This variable is used to hold the Description for the Account Types.
    private String accountTypeDescription;
    
    //This property is used to display the Account Type Description on Visualforce Page.
    /*public String displayAccountTypeDescription
{
get
{
return accountTypeDescription;
}
set
{
accountTypeDescription=value;
}
}*/
    Public String reasonForBypassValues{get;set;}
    public boolean bypaassClientSearchValue{get;set;}
    public string clientIndicator {get;set;}
    
    //Constructor is called when the Visualforce page linked to it is being loaded 
    public CIFSearchClient_Controller()
    {
        System.debug('Default Constructor Starts Here------------->');        
        resultsMap=new Map<string,CIFSearchResult>();
        this.ResultsMessage = '';
        
        clientIndicator = ApexPages.currentPage().getParameters().get('clientIndicator');
        SessionId = ApexPages.currentPage().getParameters().get('SessionId');
        IpAddress = ApexPages.currentPage().getParameters().get('Ip');
        RACFID = ApexPages.currentPage().getParameters().get('RACFID');
        UserName = ApexPages.currentPage().getParameters().get('uname');
        System.debug('Default Constructor Ends Here------------->');
    }
    public List<SelectOption> getReasonForBypassValuesItems() {
        List<SelectOption> options = new List<SelectOption>();
        
        options.add(new SelectOption('Client Not in CIS/CIF','Client Not in CIS/CIF'));
        
        options.add(new SelectOption('Client Not In CIS','Client Not In CIS'));
        
        options.add(new SelectOption('hBBT Client','hBBT Client'));
        
        options.add(new SelectOption('hBBT Client Not in Client 360','hBBT Client Not in Client 360'));
        
        options.add(new SelectOption('System Not Available','System Not Available'));
        
        return options;
    }
    
    //Method to redirect the User to complaints Form Page while coming from External Site Page in order to bypass the CLient Search process.
    public PageReference createComplaint()
    {
        PageReference bypassSearchComplaintsPage;
        
        if(invocationPoint == 'FromSalesforce')
        {
            bypassSearchComplaintsPage = new PageReference('/apex/InternalCPRCaseListPage');
            bypassSearchComplaintsPage.getParameters().put('client','byPassClientSearchCIF');
        }
        
        if(invocationPoint == 'fromExternalSite')
        {
            bypassSearchComplaintsPage = new PageReference('/apex/CMINewCasePageAlias');
            bypassSearchComplaintsPage.getParameters().put('client','byPassClientSearch');
            bypassSearchComplaintsPage.getParameters().put('reason',reasonForBypassValues);
            bypassSearchComplaintsPage.getParameters().put('clientIndicator','Truist');
            
            bypassSearchComplaintsPage.getParameters().put('RACFID',RACFID);
            bypassSearchComplaintsPage.getParameters().put('SessionId',sessionId);
            bypassSearchComplaintsPage.getParameters().put('Ip',IpAddress);
            bypassSearchComplaintsPage.getParameters().put('uname',UserName);
            bypassSearchComplaintsPage.getParameters().put('browser',browser);
        }
        
        bypassSearchComplaintsPage.setRedirect(true);    
        return bypassSearchComplaintsPage;
    }
    //End Changes for CMI 2014 Release 2.  
    
    
    //Method used to Search the Client in CIF based on the User Input Parameters
    public PageReference searchForClient()
    {
        System.debug('Search For Client Method Starts Here------------->');
        System.debug('Primary CheckPoint-------->'+invocationPoint);
        //This is used ot validate the User inputs as search criteria and then 
        //proceeds to make a Search to the  for CIF the Client
        if(validateUserInput())
        {
            //This 3 Parameters are initialized before perfornming the CIF Search
            //Captures Search Results
            this.SearchResults = new List<CIFSearchResult>();
            
            //Captures Search Result with Party Id as key in a Map
            this.ResultsMap = new Map<string, CIFSearchResult>();
            
            //Captures the total Search Party as Result Message which is being displayed while displaying list of client
            //which passed the search criteria
            this.ResultsMessage = '';
            if(invocationPoint == 'fromCase'  || invocationPoint == 'fromCreditDispute'){
                modalStatus.byPassSearchProcess= false ;   
            }else if(invocationPoint == 'fromExternalSite'){
                isCreateButtonDisplayed = false;   
            }
            
            //This condtion checks whether search is made on the basis of account number, 
            // If Yes then account number based web service would be called which is defined in the searchAccountNumberForClient() method.
            // Else the method with other search parameters is invoked.
            if(accountNumber<>null && accountNumber<>'')
            { 
                system.debug('Search By Account Number For Client Method ---->');
                //Setting the search by property as Account Number
                this.searchBy='AccountNumber';
                //calling the method for searching the Account Number from CIS
                searchClientOnTheBasisOfAccountNumber();
                //start of code comparison changes
                if(invocationPoint == 'fromCreditDispute'){
                    IRMUtilityClass.log(SessionId,IpAddress,RACFID,'CreditDisputeWebFormPage','SearchClient',transactionDetails,'Success',browser);
                }else if(invocationPoint == 'fromExternalSite'){
                    IRMUtilityClass.log(SessionId,IpAddress,RACFID,'CMI Search Page','SearchClient',transactionDetails,'Success',browser);
                }else if(invocationPoint == 'fromCase'){
                    IRMUtilityClass.log(SessionId,IpAddress,RACFID,'ChannelOperationsManagementEsclationForm','SearchClient',transactionDetails,'Success',browser);
                }else{
                    IRMUtilityClass.log(SessionId,IpAddress,RACFID,'No Page Name','SearchClient',transactionDetails,'Success',browser);
                    //Manoj added prod fix
                    //IRMUtilityClass.log(SessionId,IpAddress,RACFID,'CMISearchPage','SearchClient',transactionDetails,'Success',browser);
                }
                
                //}
                //end of code comparison changes
                
            }
            else{
                searchClientOnTheBasisOfOtherParameters();
                
                //Logging the transaction details for api calls
                if (invocationPoint == 'fromCase' )
                {
                    IRMUtilityClass.log(SessionId,IpAddress,RACFID,'ChannelOpsMgtEForm','SearchClient',transactionDetails,'Success',browser);
                    
                }          
                else
                {               
                    IRMUtilityClass.log(SessionId,IpAddress,RACFID,'No Page Name','SearchClient',transactionDetails,'Success',browser);
                }           
            }
        }else{
            IRMUtilityClass.log(SessionId,IpAddress,RACFID,'Search','Search','Accessing Search Page','Success',browser);
            
        }
        System.debug('Search For Client Method Ends Here------------->');
        return null;                  
    }
    
    //Method used to Search the Client in  CIF
    public void searchClientOnTheBasisOfOtherParameters()
    {
        CIFClientSearchServiceSchema.ClientSearchReply_element res;
        if (this.SearchBy == 'CIF'){
            integer cifLength = this.CIF.Trim().Length(); 
            if (cifLength > 0 && cifLength < 11) 
            { 
                integer paddingLength = 11 - cifLength; 
                string tempStr = ''; 
                for (integer i=0; i<paddingLength; i++) tempStr += '0'; 
                this.CIF = tempStr + this.CIF.Trim(); 
            }
            res = CIFSearchWebServiceComponent.retrieveCIFClientSearchResults(this.SearchBy, this.CIF.trim(),'');
        }else if (this.SearchBy == 'PersonName'){
            res = CIFSearchWebServiceComponent.retrieveCIFClientSearchResults(this.SearchBy,this.FirstName.trim(),this.LastName.trim());
        }else if (this.SearchBy == 'TIN'){
            res = CIFSearchWebServiceComponent.retrieveCIFClientSearchResults(this.SearchBy, this.TIN.trim(),'');            
        }else if (this.SearchBy == 'EntityName'){
            res = CIFSearchWebServiceComponent.retrieveCIFClientSearchResults(this.SearchBy,this.EntityName.trim(),'');            
        }
        
        system.debug('Response recieved in search component class  $$$ - ' +res);
        this.CreateSearchResults(res); 
    }
    
    // Added for May'22 Release
    //Method used to Search the Client on the basis of Account Number in CIF
    public void searchClientOnTheBasisOfAccountNumber()
    {
        if(!Test.isRunningTest())
        {
        Map<String,String> mapCIFConfigMetadata1 = Client360Utility.getCIFConfigMetadataMapFields();
        String CIFAccountSearchService= mapCIFConfigMetadata1.get('CIFAccountSearchService');
        System.debug('Account Number WebService starts Here------------->');
        Map<String,WMSConfig__c> keyValuesMap = WMSConfig__c.getAll();
        ClientSearchCMI.SOAPEventSource cs= new ClientsearchCMI.SOAPEventSource();
        cs.endpoint_x = keyValuesMap.get('CMIAccountSearch_EndpointURL').value__c;
        cs.timeout_x = 12000;
        system.debug('endpoint'+cs.endpoint_x);
        ClientSearch1CMI.ClientSearchReply_element res= new ClientSearch1CMI.ClientSearchReply_element();
        ClientSearch1CMI.AccountSearch_element searchCriteria= new ClientSearch1CMI.AccountSearch_element();
        
        searchCriteria.accountNumber=this.accountNumber;
        
        CIFAccountSearchInvoke.AccountSearchEndpoint1 test= new CIFAccountSearchInvoke.AccountSearchEndpoint1();
        CIFAccountSearchDefine.AccountSearchResponse_element res2= new CIFAccountSearchDefine.AccountSearchResponse_element();
        
         test.endpoint_x='callout:CIFAccountSearch/'+CIFAccountSearchService;
        test.timeout_x = 12000;
        try
        {
            res2=test.AccountSearch('SP',this.accountNumber,'','','','','','');
        }
        Catch(exception ex)
        {
            
            this.ResultsMessage = Label.CIF_DOWN_BACK_TO_CASE;               
        }
        system.debug('res2'+res2);
        if(res2 != null && res2.Status != null && res2.Status.StatusDesc == Label.CIF_SUCCESS_CODE)
        //if(res2!=null)
        {
            try
            {
                searchCriteria.AccountType=res2.AccountDetails[0].Application;
                searchCriteria.BankNum=res2.AccountDetails[0].BankNum;
            }
             Catch(exception ex)
             {
                system.debug('Excpetion in CIF Search======'+ex.getMessage()+ex.getStackTraceString());   
                this.ResultsMessage =  'Fatal Error '+ ex.getMessage(); //needs to be removed
                
            }
        }
        else if(res2 != null && res2.status != null && res2.Status.StatusCD == Label.CIF_Error_Code)
        {
            system.debug('Response Exception is - ' +res2.Status.StatusDesc); 
            countOfSearchAttempts=countOfSearchAttempts+1;
            this.ResultsMessage = Label.CIF_SEARCH_ERROR_MSG;
            if(invocationPoint == 'FromSalesforce' &&  countOfSearchAttempts>1){
                this.ResultsMessage =  Label.CIF_SEARCH_ERROR_SECONDMSG;    
                isCreateButtonDisplayed = true;
            }else if(invocationPoint == 'fromExternalSite' &&  countOfSearchAttempts>=1){
                this.ResultsMessage =  Label.CIF_SEARCH_ERROR_SECONDMSG;    
                isCreateButtonDisplayed = true;
                bypaassClientSearchValue = true;
            }else if((invocationPoint == 'fromCase' || invocationPoint == 'fromCreditDispute') &&  countOfSearchAttempts>1){
                modalStatus.byPassSearchProcess=true;
                this.ResultsMessage = Label.CIF_ERR_MSG_BYPASS;        
            }
        }
        else{
            //Error Msgs when CIF is down.
            countOfSearchAttempts=countOfSearchAttempts+1;
            if(invocationPoint == 'fromCase' && countOfSearchAttempts >0){
                this.ResultsMessage = Label.CIF_DOWN_BACK_TO_CASE;
                modalStatus.byPassSearchProcess=true;
            }else if(invocationPoint == 'FromSalesforce'  && countOfSearchAttempts >0){
                this.ResultsMessage =  Label.CIF_DOWN_CREATE_COMPL;    
                isCreateButtonDisplayed = true;    
            }else if(invocationPoint == 'fromExternalSite'  && countOfSearchAttempts >0){
                this.ResultsMessage =  Label.CIF_DOWN_CREATE_COMPL;    
                isCreateButtonDisplayed = true; 
                bypaassClientSearchValue = true;
            }
        }
        
        //changes start for June 2022
        //searchCriteria.AccountType='DBT';
        //changes end   for June 2022
       
            if(res2.AccountDetails!=Null)
            {
                ClientSearch1CMI.PersonalSearchName_element req1=new ClientSearch1CMI.PersonalSearchName_element();
                ClientSearch1CMI.ClientSearchReply_element res1=cs.ClientSearchOperation('SP','','','A','',req1,'','','','','','','','',searchCriteria,'','','');
                system.debug('res'+res1);
                this.CreateSearchResultsForAccountNumberSearch(res1);
            }
        }    
    }
    
    // Added for May'22 Release
    //Method is used to map the response of the Account Number search service to local search result collection
    private void CreateSearchResultsForAccountNumberSearch(ClientSearch1CMI.ClientSearchReply_element responseElement)
    {
        System.debug('CreateSearchResultsForAccountNumberSearch Method Starts Here------------->');
        if(responseElement != null && responseElement.Status != null && responseElement.Status.StatusDesc == Label.CIF_SUCCESS_CODE) 
        {   
            try
            {
                for (ClientSearch1CMI.ClientRecord_element response : responseElement.ClientRecord)
                {
                    CIFSearchResult result = new CIFSearchResult();
                    
                    // Client Name
                    result.Name = !string.isBlank(response.NameLine1) ? response.NameLine1 : '';
                    if(result.Name != ''){
                        String[] names = result.Name.split(' ',2);
                        result.firstName = names.size()>=1 ? names[0] : '';
                        result.LastName = names.size()>=2 ? names[1] : '';                        
                    }  
                    
                    // CIF
                    result.CIF = !String.isBlank(response.CIFStaticKey) ? response.CIFStaticKey : '';
                    
                    //TIN
                    result.TIN = !string.isBlank(response.SSN_TIN) ? response.SSN_TIN.replaceAll('\\w(?=\\w{4})', '*') : ''; 
                    
                    
                    //Check for which account dob needs to be shown
                    if(!string.isBlank(response.PersBusinessInd)){
                        this.IsIndividual = response.PersBusinessInd == 'B' ? false : true; 
                    }
                    
                    result.DOB = this.IsIndividual && !string.isBlank(response.DateOfBirth) ? date.parse(response.DateOfBirth) : null;
                    result.individual = this.IsIndividual ? true : false;                    
                    
                    if(response.AddressDetail != null)
                    {
                        result.AddressLine1 = !String.isBlank(response.AddressDetail.Address1) ? response.AddressDetail.Address1 : '';
                        // October 2024 - US1386404 and US1386405 - TCC - Save Address Line 1 and 2 Contact Address
                        result.AddressLine2 = !String.isBlank(response.AddressDetail.Address2) ? response.AddressDetail.Address2 : '';
                        result.City = !string.isBlank(response.AddressDetail.City) ? response.AddressDetail.City : '';
                        result.State = !string.isBlank(response.AddressDetail.State) ? response.AddressDetail.State : '';
                        result.Country = !string.isBlank(response.AddressDetail.CountryCD) ? response.AddressDetail.CountryCD : ''; 
                        if (!string.isBlank(response.AddressDetail.Zip))
                        {
                            result.Zip = ((response.AddressDetail.Zip).length() >5 ) ? (response.AddressDetail.Zip.substring(0,5)+'-'+(response.AddressDetail.Zip.substring(5,+response.AddressDetail.Zip.length()))) : response.AddressDetail.Zip;
                        }
                    }
                    if(response.AddressDetail != null){
                
                        // October 2024 - US1386404 and US1386405 - TCC - Save Address Line 1 and 2 Contact Address        
                        //result.address =result.AddressLine1+' ,'+result.City+' ,'+result.State+' ,'+result.Country+' - '+result.Zip;
                        result.address =result.AddressLine1;
                        if(result.AddressLine2 != Null && result.AddressLine2 != ''){
                            result.address =result.address+' ,'+result.AddressLine2;
                        }
                        result.address =result.address+' ,'+result.City+' ,'+result.State+' ,'+result.Country+' - '+result.Zip;
                        
                    }
                    result.phone = !(String.isBlank(response.HomePhoneNum)) ? response.HomePhoneNum: '';
                    this.SearchResults.add(result);
                    this.ResultsMap.put(result.cif, result);
                    System.debug('Check for SearchResults>>>>>'+ SearchResults); 
                }    
            }
            Catch(exception ex){
                system.debug('Excpetion in CIF Search======'+ex.getMessage()+ex.getStackTraceString());   
                this.ResultsMessage =  'Fatal Error '+ ex.getMessage(); //needs to be removed
                
            }
        }
        else if(responseElement != null && responseElement.status != null && responseElement.Status.StatusCD == Label.CIF_Error_Code){
            //Error Messages Assignments
            //If twice an invalid search is attempted - bypass option is enabled
            //Different error msgs for different flows
            system.debug('Response Exception is - ' +responseElement.Status.StatusDesc); 
            countOfSearchAttempts=countOfSearchAttempts+1;
            this.ResultsMessage = Label.CIF_SEARCH_ERROR_MSG;
            if(invocationPoint == 'FromSalesforce' &&  countOfSearchAttempts>1){
                this.ResultsMessage =  Label.CIF_SEARCH_ERROR_SECONDMSG;    
                isCreateButtonDisplayed = true;
            }else if(invocationPoint == 'fromExternalSite' &&  countOfSearchAttempts>=1){
                this.ResultsMessage =  Label.CIF_SEARCH_ERROR_SECONDMSG;    
                isCreateButtonDisplayed = true;
                bypaassClientSearchValue = true;
            }else if((invocationPoint == 'fromCase' || invocationPoint == 'fromCreditDispute') &&  countOfSearchAttempts>1){
                modalStatus.byPassSearchProcess=true;
                this.ResultsMessage = Label.CIF_ERR_MSG_BYPASS;        
            }
            
        }
        else{
            //Error Msgs when CIF is down.
            countOfSearchAttempts=countOfSearchAttempts+1;
            if(invocationPoint == 'fromCase' && countOfSearchAttempts >0){
                this.ResultsMessage = Label.CIF_DOWN_BACK_TO_CASE;
                modalStatus.byPassSearchProcess=true;
            }else if(invocationPoint == 'FromSalesforce'  && countOfSearchAttempts >0){
                this.ResultsMessage =  Label.CIF_DOWN_CREATE_COMPL;    
                isCreateButtonDisplayed = true;    
            }else if(invocationPoint == 'fromExternalSite'  && countOfSearchAttempts >0){
                this.ResultsMessage =  Label.CIF_DOWN_CREATE_COMPL;    
                isCreateButtonDisplayed = true; 
                bypaassClientSearchValue = true;
            }
            
        }
        
    }
    
    //Method is used ot validate the User Input and gives suitable Error Messages
    private boolean validateUserInput()
    {
        System.debug('Validate User Input method starts here---------->');
        boolean validatedUserInput=false;
        
        if(this.SearchBy==null || this.SearchBy =='--NONE--')
        {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Please select a Search By Criteria for Searching.'));    
        } 
        //PersonName
        if (this.SearchBy == 'PersonName')
        {
            if(LastName<>null && LastName<>'' && firstname<>null && firstname<>'')
            {
                validatedUserInput=true;           
            }
            else
            {
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Please fill Last Name and First Name for Searching.'));    
            }
        }
        
        //EntityName 
        if (this.SearchBy == 'EntityName')
        {
            if(EntityName<>null && EntityName<>'')
            {
                validatedUserInput=true;           
            }
            else
            {
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Please fill in Entity Name for Searching.'));    
            }
        }
        
        //TIN
        if (this.SearchBy == 'TIN')
        {
            //Start changes for CMI 2014 Release 3.TIN length should  be  9 or 11
            if(this.TIN <> null && this.TIN<>'' && this.TIN.length()!=9 && this.TIN.length()!=11) 
            {
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'The length of the SSN/TIN should be 9 or 11.'));    
            }
            //End changes for CMI 2014 Release 3            
            else if(this.TIN<>null && this.TIN<>'' && this.TIN <> 'SSN/TIN # : XXXXXXXXX')
            {
                validatedUserInput=true;
            }
            else
            {
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Please fill in SSN/TIN for Searching.'));        
            }
        }
        
        //CIF Search
        if (this.SearchBy == 'CIF')
        {
            //Start changes for CMI 2014 Release 3.CIF length should not be greater than 11
            if(this.CIF <> null && this.CIF<>'' && this.CIF.length()>11)
            {
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'The length of the CIF must be 9 or 11.'));    
            }
            //End changes for CMI 2014 Release 3            
            else if (this.CIF <> null && this.CIF<>'' && this.CIF.trim().isNumeric()) 
            { 
                validatedUserInput=true; 
            }            
            else
            {
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Please fill in CIF for Searching.'));    
            }
        }
        
        //Account Number
        if (this.SearchBy == 'AccountNumber')
        {
            if (this.AccountNumber == null || this.AccountNumber =='' || (!this.AccountNumber.trim().isNumeric())) 
            { 
                //validatedUserInput=true;
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Please fill in valid Account Number for Searching.'));    
            }
            else if(this.AccountType == null || this.AccountType=='--NONE--' ) 
            {
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Please fill in Account Type for Searching.'));    
            }
            else
            {
                validatedUserInput=true; 
                //ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Please fill in Account Number for Searching.'));    
            }
            
        }
        
        System.debug('Validate User Input method ends here---------->');
        return validatedUserInput;
    }
    
    //Method is used to map the response of the search service to local search result collection
    private void CreateSearchResults(CIFClientSearchServiceSchema.ClientSearchReply_element response)
    {
        System.debug('CreateSearchResults Method Starts Here------------->');
        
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
                        // October 2024 - US1386404 and US1386405 - TCC - Save Address Line 1 and 2 Contact Address
                        result.AddressLine2 = !String.isBlank(client.AddressDetail.Address2) ? client.AddressDetail.Address2 : ''; 
                        result.City = !string.isBlank(client.AddressDetail.City) ? client.AddressDetail.City : '';
                        result.State = !string.isBlank(client.AddressDetail.State) ? client.AddressDetail.State : '';
                        result.Country = !string.isBlank(client.AddressDetail.CountryCD) ? client.AddressDetail.CountryCD : ''; 
                        if (!string.isBlank(client.AddressDetail.Zip))
                        {
                            result.Zip = ((client.AddressDetail.Zip).length() >5 ) ? (client.AddressDetail.Zip.substring(0,5)+'-'+(client.AddressDetail.Zip.substring(5,+client.AddressDetail.Zip.length()))) : client.AddressDetail.Zip;
                        }
                    }
                    if(client.AddressDetail != null){
                        
                        // October 2024 - US1386404 and US1386405 - TCC - Save Address Line 1 and 2 Contact Address
                        //result.address =result.AddressLine1+' ,'+result.City+' ,'+result.State+' ,'+result.Country+' - '+result.Zip;
                        result.address =result.AddressLine1;
                        if(result.AddressLine2 != Null && result.AddressLine2 != ''){
                            result.address =result.address+' ,'+result.AddressLine2;
                        }
                        result.address =result.address+' ,'+result.City+' ,'+result.State+' ,'+result.Country+' - '+result.Zip;
                        
                    }
                    
                    result.phone = !(String.isBlank(client.HomePhoneNum)) ? client.HomePhoneNum: '';
                    this.SearchResults.add(result);
                    this.ResultsMap.put(result.cif, result);                    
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
            if(invocationPoint == 'FromSalesforce' &&  countOfSearchAttempts>1){
                this.ResultsMessage =  Label.CIF_SEARCH_ERROR_SECONDMSG;    
                isCreateButtonDisplayed = true;
            }else if(invocationPoint == 'fromExternalSite' &&  countOfSearchAttempts>=1){
                this.ResultsMessage =  Label.CIF_SEARCH_ERROR_SECONDMSG;    
                isCreateButtonDisplayed = true;
                bypaassClientSearchValue = true;
            }else if((invocationPoint == 'fromCase' || invocationPoint == 'fromCreditDispute') &&  countOfSearchAttempts>1){
                modalStatus.byPassSearchProcess=true;
                this.ResultsMessage = Label.CIF_ERR_MSG_BYPASS;        
            }
            
        }else{
            //Error Msgs when CIF is down.
            countOfSearchAttempts=countOfSearchAttempts+1;
            if(invocationPoint == 'fromCase' && countOfSearchAttempts >0){
                this.ResultsMessage = Label.CIF_DOWN_BACK_TO_CASE;
                modalStatus.byPassSearchProcess=true;
            }else if(invocationPoint == 'FromSalesforce'  && countOfSearchAttempts >0){
                this.ResultsMessage =  Label.CIF_DOWN_CREATE_COMPL;    
                isCreateButtonDisplayed = true;    
            }else if(invocationPoint == 'fromExternalSite'  && countOfSearchAttempts >0){
                this.ResultsMessage =  Label.CIF_DOWN_CREATE_COMPL;    
                isCreateButtonDisplayed = true; 
                bypaassClientSearchValue = true;
            }
            
        }
        System.debug('CreateSearchResults Method Ends Here------------->');
    }
    
    //Method used to initialize Account creation in Salesforce on click of the Select Button while coming from   
    //1. from Internal Salesforce Search Page
    public PageReference selectCIFAccountAndRedirect()
    {   
        //caseRecord.Client_Email__c = '';
        
        //Changes End for June 2024
        selectedCIF = string.valueOf(System.currentPagereference().getParameters().get('Selected'));
        CIFSearchResult fetchCompleteSearchResult = new CIFSearchResult();
        
        if((selectedCIF==null || selectedCIF=='')&&(this.resultsMessage==''||this.resultsMessage==null))
        {
            ApexPages.Message selectMessage = new ApexPages.Message(ApexPages.Severity.ERROR, 'Please enter the search criteria and then click on "Search" button to search and select an existing client or click on "Create" button to create a new client.');
            ApexPages.addMessage(selectMessage);
            return null;
        }
        else if((selectedCIF==null || selectedCIF=='')&&(this.resultsMessage!='' && this.resultsMessage!=null))
        {
            ApexPages.Message selectMessage = new ApexPages.Message(ApexPages.Severity.ERROR, 'Please search and select an existing client and then click on "Select" button or click on "Create" button to create a new client.');
            ApexPages.addMessage(selectMessage);
            return null;
        }
        
        fetchCompleteSearchResult= this.ResultsMap.get(selectedCIF);
        if(fetchCompleteSearchResult != null){
            
            // October 2024 - US1386404 and US1386405 - TCC - Save Address Line 1 and 2 Contact Address
            //address=fetchCompleteSearchResult.AddressLine1+' ,'+fetchCompleteSearchResult.City+' ,'+fetchCompleteSearchResult.State+' ,'+fetchCompleteSearchResult.Country+' - '+fetchCompleteSearchResult.Zip;
            address = fetchCompleteSearchResult.AddressLine1;
            if(fetchCompleteSearchResult.AddressLine2 != Null && fetchCompleteSearchResult.AddressLine2 != ''){
                address = address+' ,'+fetchCompleteSearchResult.AddressLine2;
            }
            address = address+' ,'+fetchCompleteSearchResult.City+' ,'+fetchCompleteSearchResult.State+' ,'+fetchCompleteSearchResult.Country+' - '+fetchCompleteSearchResult.Zip;
            
        }
        //Assignments to case records 
        //Credit Dispute Changes
        System.debug('invocationPoint123'+invocationPoint);
        if((invocationPoint == 'fromCase' || invocationPoint == 'fromCreditDispute') && fetchCompleteSearchResult != null){
            this.caseRecord.Client_Name__c=fetchCompleteSearchResult.Name;
            this.caseRecord.CIF__c=selectedCIF; 
            this.caseRecord.CIN__c= null;
            
            // October 2024 - US1386404 and US1386405 - TCC - Save Address Line 1 and 2 Contact Address
            //this.caseRecord.Contact_Address__c=fetchCompleteSearchResult.AddressLine1+' ,'+fetchCompleteSearchResult.City+' ,'+fetchCompleteSearchResult.State+' ,'+fetchCompleteSearchResult.Country+' - '+fetchCompleteSearchResult.Zip;
            this.caseRecord.Contact_Address__c = fetchCompleteSearchResult.AddressLine1;
            if(fetchCompleteSearchResult.AddressLine2 != Null && fetchCompleteSearchResult.AddressLine2 != ''){
                this.caseRecord.Contact_Address__c = this.caseRecord.Contact_Address__c+' ,'+fetchCompleteSearchResult.AddressLine2;
            }
            this.caseRecord.Contact_Address__c = this.caseRecord.Contact_Address__c+' ,'+fetchCompleteSearchResult.City+' ,'+fetchCompleteSearchResult.State+' ,'+fetchCompleteSearchResult.Country+' - '+fetchCompleteSearchResult.Zip;

            if(caseRecord.Origin != 'CMI WHL Salesforce' && caseRecord.Origin != 'CMI WHL Standalone')
            {   
                this.caseRecord.Client_Contact_Number__c=fetchCompleteSearchResult.Phone;
            }
            //Start changes for CMI 2014 Release 2.When Searching for a client Second time,these values should be cleared
            caseRecord.Relationship_ID__c='';
            caseRecord.Officer_Search__c=Null;
            caseRecord.Officers_Employee_ID__c='';
            // Commented below line for May'22 Release            
            //caseRecord.hBBT_Client_Non_Client__c =  true; 
            //End changes for CMI 2014 Release 2
            /*if(this.AccountNumber<>Null && this.AccountNumber<>''){
this.caseRecord.Account_Number__c = this.AccountNumber;    
}*/
            if(fetchCompleteSearchResult.Individual)
            {
                this.caseRecord.Business_or_Personal__c='Personal';
            }
            else
            { 
                this.caseRecord.Business_or_Personal__c='Business';                    
            }
            //START Credit Dispute Release 1. Call method from helper to set fields required for Credit Dispute. 
            // Start of Credit Dispute July Release '21
            if(invocationPoint=='fromCreditDispute')
            {                
                //this.caseRecord.CIN__c = CIN;
                system.debug('caseRecord CIF1'+caseRecord.CIF__C); 
                CreditDisputeHelper helper = new CreditDisputeHelper();
                system.debug('CreatedSearchResult'+fetchCompleteSearchResult);
                helper.fetchCreditDisputeClientInfo(caseRecord, fetchCompleteSearchResult); 
                system.debug('caseRecord'+caseRecord);
                //this.caseRecord.CIF__c = selectedCIF;
                // Start Changes for CIF Interim Search M11 2020
                this.caseRecord.CIN__c = null;
                // End Changes for CIF Interim Search M11 2020
                system.debug('caseRecord CIF'+caseRecord.CIF__C);              
            }
            //Added for account number search prepopulation
            if(this.accountNumber <> null && this.accountNumber <> '')
            { 
                this.caseRecord.SearchAccNumberValue__c=this.accountNumber;
            }
            //End ofCredit Dispute July Release '21
            //Commented below code as Account No and Account type is not populating bydefault correctly for all Account Type 
            // Commented for May'22 Release
            /*
if(this.accountNumber <> null && this.accountNumber <> '')
{
CMIHelper.retrieveCMIAccountTypeMappingForCIF(accountType,accountNumber,caseRecord);
system.debug('Passed Account Number -->'+this.accountNumber);
system.debug('Passed Account Type -->'+this.accountType);

//Start changes for LD1 POSL
if(this.accountNumber.substring(0,6)==CMIHelper.poslValue())
{
caserecord.Account_Number__c=this.accountNumber.substring(12,16);
caserecord.Account_Type_Detail__c='Installment Loan';
}

}
else
{
//Start changes for CMI 2014 Release 2
//Account number and type values must be retained only if bypass search is overridden with Client search
//For CMI 2014 Release 3, account number and type should not be nullified for cases created from WHL Standalone form or Classic org
//Case origin is checked before nullification for CMI 2014 Release 3
if(modalStatus.retainValueOfAccNumAndType!=true && this.caseRecord.Origin != 'CMI WHL Salesforce' && this.caseRecord.Origin != 'CMI WHL Standalone')
{
this.caseRecord.Account_Type__c=Null;
this.caseRecord.Account_Number__c='';
}

}
*/
            String cifKey  = fetchCompleteSearchResult.cif;
            arrangements=retrieveArrangementSummariesForParty(cifKey,'1');
            system.debug('$$PS Case Record -' + this.caseRecord.Contact_Address__c + this.caseRecord.Client_Contact_Number__c );
            
        } 
        
        //changes start for JULY 2022
        if(this.caseRecord.CIF__c != null){
            //clientSegmentationCallOut(fetchCompleteSearchResult.cif); 
            ClientSegmentationAPICallout.clientSegmentationCallOut(caseRecord, fetchCompleteSearchResult.cif);
            
            //Changes start for June 2024
            if(fetchCompleteSearchResult.cif != null){
                if(caseRecord.Origin == 'TCC Research Form' && caseRecord.Type == 'Service Request' && caseRecord.Assigned_Department__c == 'Account Support Services Team'){
                    CifservicesEmailupSchemas.ClientEmailContactsResponse_element response = CIFFinancialAccountListController.retrieveEmailForAccount(this.caseRecord.CIF__c);
                    if(response.Status.StatusDesc == 'Success' && response.ClientEmailContactsInfo.EmailEntry <> Null){
                        for(CifservicesEmailupSchemas.EmailEntry_element EmailAddres : response.ClientEmailContactsInfo.EmailEntry)
                        {
                            system.debug('response.ClientEmailContactsInfo'+response.ClientEmailContactsInfo);
                            system.debug('response.ClientEmailContactsInfo.EmailEntry'+response.ClientEmailContactsInfo.EmailEntry);
                            system.debug('EmailAddres.EmailAddress'+EmailAddres.EmailAddress);
                            if(EmailAddres.PrimaryIndicator=='Y')
                            {
                                caseRecord.Client_Email__c = EmailAddres.EmailAddress;
                            }
                        }
                    }else{
                            caseRecord.Client_Email__c = '';    
                    }
                }
            }
            //changes end for June 2024
            
        }       
        //changes start for JULY 2022
        
        if(fetchCompleteSearchResult != null){
            createAccount(fetchCompleteSearchResult);    
        }        
        
        
        PageReference p;
        
        if(invocationPoint=='fromSalesforce')
        {
            p= new PageReference('/apex/InternalCPRCaseListPage');
            p.getParameters().put('cif',SelectedCIF);
            p.getParameters().put('Source','CPRSearchCIFPage');
            /*if(accountNumber<>null && accountNumber<>'')
{
p.getParameters().put('accountNumber',accountNumber);
p.getParameters().put('accountType',accountType);
}*/
            p.setRedirect(true);
        }
        if(invocationPoint=='fromExternalSite')
        {
            p= new PageReference('/apex/CMICaseListPage');
            p.getParameters().put('cif',SelectedCIF);
            p.getParameters().put('contactAddress',address);
            p.getParameters().put('invocationPoint','fromExternalSite');
            
            
            p.getParameters().put('RACFID',RACFID);
            p.getParameters().put('SessionId',sessionId);
            p.getParameters().put('Ip',IpAddress);
            p.getParameters().put('uname',UserName);
            p.getParameters().put('browser',browser);
            
            //p.getParameters().put('Source','CPRSearchCIFPage');
            /*if(accountNumber<>null && accountNumber<>'')
{
p.getParameters().put('accountNumber',accountNumber);
p.getParameters().put('accountType',accountType);
}*/
            p.setRedirect(true);
        }
        
        System.debug('SelectCIFAccount Method Ends Here------------->');
        return p;     
    }
    
    
    
    
    //Method to find the path where User came in and thereby Create Account in Salesforce 
    //When user clicks on Return to case button
    public void returnToCase()
    {
        System.debug('SelectParty Method Starts Here------------->');
        //Added Credit Dispute Condition
        if(invocationPoint == 'fromCase' || invocationPoint == 'fromCreditDispute')
        {   
            caseRecord.Account_Number__c = '';
            caseRecord.Account_Type__c ='';
            selectedCIF = string.valueOf(System.currentPagereference().getParameters().get('Selected'));
            if(selectedCIF <> null)
                selectCIFAccountAndRedirect();
            
            modalStatus.assignIsModalOpenCIF=false;
        }
        
        //Start Changes for Credit Dispute Release 1
        if(invocationPoint=='fromCreditDispute')
        {
            
            if(this.searchBy=='AccountNumber')  
            {            
                modalStatus.assignSelectAcctDisplayNotAsReqd=true;  
                modalStatus.assignSelectAcctDisplayAsReqd=false;  
            } 
            
            else  
            {  
                modalStatus.assignSelectAcctDisplayNotAsReqd=false;  
                modalStatus.assignSelectAcctDisplayAsReqd=true;                
            }                                                   
        } 
        //End Changes for Credit Dispute Release 1
        
        //Resetting the count of search attempts to 0
        countOfSearchAttempts=0;
        //For the next search the data entered currently should not be retained
        if(modalStatus.byPassSearchProcess==true)
        {
            clearAllData();
            this.searchBy = '--NONE--';            
        }
        
        IRMUtilityClass.log(SessionId,IpAddress,RACFID,'SelectAndReturnAction','SelectAndReturnAction','Accessed Site page directly. Redirecting to wrapper.','Success', browser);//code comaprison change
        
        System.debug('SelectParty Method Ends Here------------->');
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
        
        accountRecord.Type = 'Customer';
        //Added to fix throwing run time exception when searching duplicate accounts
        try
        {
            upsert accountRecord CIF__c;
        }
         catch(Exception E)
        {
             try
            {
                List<Account> catchAccount= new List<account>();
                catchAccount=[Select Id from Account where CIF__c =:accountRecord.CIF__c];
                
                List<Id> accountList1=new List<Id>();
                for(Account aL1:catchAccount)
                {
                    accountList1.add(aL1.id);    
                }
                system.debug('accountList1'+accountList1);
                
                List<Case> catchCase=new List<Case>();
                catchCase=[select id,Account_For_Open_Cases__c,Account_For_Closed_Cases__c from case where Account_For_Open_Cases__c IN :accountList1 OR Account_For_Closed_Cases__c IN :accountList1];
                system.debug('catchCase'+catchCase);
                
                List<Id> accountList2=new List<Id>();
                List<Id> accountList3 = new List<Id>();
                
                if(catchCase.size()==0)
                {
                    delete catchAccount[0];
                }
                else
                {
                    
                    for(Case cL:catchCase)
                    {
                        for(Id aL2:accountList1)
                        {
                          if(cL.Account_For_Open_Cases__c == aL2 || cL.Account_For_Closed_Cases__c == aL2)
                          {
                              accountList2.add(aL2);
                          }
                        }
                     }
                     system.debug('accountList2'+accountList2);
                     
                     
                     
                     for(Id acc1:accountList1)
                     {
                         
                         if(!accountList2.contains(acc1)) 
                         {
                             accountList3.add(acc1);    
                         }
                         
                     }
                     
                     system.debug('accountList3'+accountList3);
                 }
                 
                 List<Account> delAccount= new List<account>();
                 delAccount=[select id from Account where Id IN :accountList3];
                 delete delAccount;
                 upsert accountRecord CIF__c;
                 
                Transaction_Log__c tlog= new Transaction_Log__c();
                tlog.Source_of_Integration__c='CIF Duplicate Error';
                tlog.Error_Message__c=E.getMessage();               
                insert tlog;
             }
             catch(Exception E1)
             {
                 system.debug('Exception'+E1.getMessage());
             }
        }
        
        //Account id will associate with case only from the Case flows
        ////Added CD Condition
        if(invocationPoint=='fromCase' || invocationPoint == 'fromCreditDispute')
        {
            caseRecord.Account_For_Open_Cases__c = accountRecord.id;
            caseRecord.Is_This_a_Client__c = 'Yes';
        }
        
        // START Credit Dispute Release 1. Added invocation point check in if condition. END
        if(invocationPoint == 'fromCase' || invocationPoint == 'fromCreditDispute')
        {
            clearAllData();
            this.searchBy = '--NONE--';
        }                
        System.debug('createAccount Method Ends Here------------>');                 
    }
    
    
    // Method is used to clear all the contents entered previously by the User and provide a fresh page to start Search
    public PageReference Refresh()
    {
        System.debug('Refresh Method Starts Here------------->');
        PageReference refreshPage;
        if(invocationPoint=='FromSalesforce')
        {
            refreshPage = new PageReference('/apex/CPRSearchCIFPage');
        }else if(invocationPoint=='fromExternalSite')
        {
            refreshPage = new PageReference('/apex/CISPartySearchPage');
            refreshPage.getParameters().put('clientIndicator',clientIndicator);
        } 
        
        
        refreshPage.getParameters().put('RACFID',RACFID);
        refreshPage.getParameters().put('SessionId',SessionId);
        refreshPage.getParameters().put('Ip',IpAddress);
        refreshPage.getParameters().put('uname',UserName);
        refreshPage.getParameters().put('browser',browser);
        refreshPage.setRedirect(true);
        System.debug('Refresh Method Ends Here------------->');
        //record save change
        IRMUtilityClass.log(SessionId,IpAddress,RACFID,'CISPartySearchPage','Refresh Action','Refresh Action completed.','Success',browser);//code comparison change
        return refreshPage;
        
        
    }
    
    //Method is used to clear all the data once search and assigning of values has been completed for both case and Account Combination
    private void clearAllData()
    {
        //Clearing all the previous results and reinitializing all Search Parameters  as blanks 
        
        firstName = '';
        lastName = '';       
        TIN = '';
        CIF = '';
        accountNumber = '';
        accountType = '';
        bankNumber = '';
        searchResults = new List<CIFSearchResult>();
        this.ResultsMessage = '';
        assignIsPersonNameVisible = false;
        assignIsTINVisible = false;
        assignIsCIFVisible = false;
        assignIsAccountNumberVisible = false;
        assignIsEntityNameVisible = false;        
        //End changes for CMI 2014 Release 2.
    }
    
    //Method which is used to render suitable HTML Component based on User Selection
    public void SearchBySelectedComponent()
    {
        System.debug('SearchBySelectedComponent Method Starts Here------------->');
        clearAllData();
        if (this.SearchBy == 'TIN')
        {
            this.TIN = 'SSN/TIN # : XXXXXXXXX';
            this.IsTINVisible = true;
        }
        else
            this.IsTINVisible = false;
        
        if (this.SearchBy == 'PersonName')
            this.IsPersonNameVisible = true;
        else
            this.IsPersonNameVisible= false;
        
        if (this.SearchBy == 'CIF')
            this.IsCIFVisible = true;
        else
            this.IsCIFVisible = false;
        
        if (this.SearchBy == 'EntityName')
            this.isEntityNameVisible = true;
        else
            this.isEntityNameVisible = false;   
        
        if(this.SearchBy == 'AccountNumber')
        {
            this.isAccountNumberVisible=true;
            
            //Start changes for CMI 2014 Release 2
            //This variable is used to hold the Description for the Account Types.
            if(invocationPoint <> 'fromCase' && invocationPoint <> 'fromExternalSite')
            {
                accountTypeDescription='DEP - Deposit \n ILA - Consumer Loan \n IRA - IRA \n CDA - CD \n MTG - Mortgage Loan \n ATM - Debit Card \n CCA - Credit Card \n CL - Commercial Loan \n SBA - Safebox';
            }
            else
            {
                accountTypeDescription='DEP - Deposit &nbsp;&nbsp;&nbsp;<br/>  ILA - Consumer Loan &nbsp;&nbsp;&nbsp;<br/> IRA - IRA &nbsp;&nbsp;&nbsp;<br/> CDA - CD &nbsp;&nbsp;&nbsp;<br/> MTG - Mortgage Loan &nbsp;&nbsp;&nbsp;<br/> ATM - Debit Card &nbsp;&nbsp;&nbsp;<br/> CCA - Credit Card &nbsp;&nbsp;&nbsp;<br/> CL - Commercial Loan &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<br/> SBA - Safebox';
            }
            //End changes for CMI 2014 Release 2
        }
        
        System.debug('SearchBySelectedComponent Method Ends Here------------->');            
        
    }    
    
    //This Method is used to retrieve all the Account Details for a particular Cleint from CIF
    public List<Arrangement> retrieveArrangementSummariesForParty(string cifKey, string currentPageNumber)
    {
        //Financial account search, brining accout details --
        system.debug('Account Financial search starts----');
        
        CIFClientAccountListSchema.CIFAccountListReply_element response = CIFFinancialAccountListController.retrieveCIFFinancialAccount(cifKey);
        //system.debug('Account Financial search response ----' + response.AccountDetail);
        
        //Checking new CIF callout
        //system.debug('New CIFAccountsAPI'+CIFFinancialAccountListController.cifAccountApi(cifKey));
        /*Map<String, Object> responseMap = new Map<String, Object>();
        system.debug('check1');
        responseMap=CIFFinancialAccountListController.cifAccountApi(cifKey);
        system.debug('check2');
        List<Object> cifaccounts = new List<object>();
        system.debug('check3');
        cifaccounts= (List<Object>) responseMap.get('cifaccounts');
         system.debug('check4');*/
        /*if(cifaccounts!=null)
        {
            system.debug('newcifaccounts'+ cifaccounts.size());
            system.debug('check5');
            for(Object eachaccount:cifaccounts)
            {   
                
                
               {
                    //system.debug(accountNum+eachaccount.accountNum);
                    //system.debug(appCD+eachaccount.appCD);
                    
         
                }
            }
        }*/
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        Map<String, Object> responseMap= new Map<String, Object>();
        
         Map<String,String> mapCIFConfigMetadata2 = Client360Utility.getCIFConfigMetadataMapFields();
         String CIFAllAccountService= mapCIFConfigMetadata2.get('CIFAllAccountService');


        //req.setEndpoint('callout:CIFAllAccounts/ite/salesforceproxysb/v1.0/cifaccountsapi/cifaccountsapi');
        //test.endpoint_x='callout:CIFAccountSearch/'+CIFAccountSearchService;
        req.setEndpoint('callout:CIFAllAccounts/'+CIFAllAccountService);
        system.debug('req.setEndpoint'+req);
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
        CifResponse res1=new CifResponse();
        try 
        {
            HttpResponse res = http.send(req);
            System.debug('STATUS CODE: ' + res.getStatusCode());
            System.debug('RESPONSE   : ' + res.getBody());
            String jsonResponse = res.getBody();
            //responseMap= (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
            
            res1 = (CifResponse) JSON.deserialize(jsonResponse, CifResponse.class);
            
            // Debug full object
            System.debug('Full Response: ' + res1);
            
            // Loop through records
            /*for (CifAccount acc : res1.cifaccounts) 
            {
                System.debug('cifStaticKey: ' + acc.cifStaticKey);
                System.debug('cifShortNum: ' + acc.cifShortNum);
                System.debug('clntTypInd: ' + acc.clntTypInd);
                System.debug('nameLn1: ' + acc.nameLn1);
                System.debug('accountNum: ' + acc.accountNum);
                System.debug('appCD: ' + acc.appCD);
                System.debug('c2aRltTypCd: ' + acc.c2aRltTypCd);
                System.debug('c2aRltTypDesc: ' + acc.c2aRltTypDesc);
                System.debug('ctrRealBankNbr: ' + acc.ctrRealBankNbr);
                System.debug('ctr5dNbr: ' + acc.ctr5dNbr);
            }*/

        } 
        catch (Exception e) 
        {
            System.debug('ERROR: ' + e.getMessage());
        }
       
        
        Arrangement arr=new Arrangement();
        String accountNumber;
        String accountType; 
        String accountTypeAccountNumberCombination;
        String productDesc;
        String bankNumber;
        
        //Hardcoded testing to be removed after unit testing
        /*Arrangement arr1=new Arrangement();
        Arrangement arr2=new Arrangement();
        Arrangement arr3=new Arrangement();
        Arrangement arr4=new Arrangement();
        Arrangement arr5=new Arrangement();*/
        //Hardcoded testing to be removed after unit testing
        
        if(arrangements==null){
            arrangements=new List<Arrangement>();  
        }
        
        arrangements.clear();
        //system.debug('response.AccountDetailsize'+response.AccountDetail.size());
        //if( response.AccountDetail<>null && response.AccountDetail.size() != 0)
        //{
        if(res1.cifaccounts<>null && res1.cifaccounts.size()!=0)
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
            /*If(this.AccountNumber <> Null && this.AccountNumber <> ''){
                    this.searchByAccount = true;
                    
               }*/
            //for(CIFClientAccountListSchema.AccountDetail_element accDetail : response.AccountDetail)
            for (CifAccount acc : res1.cifaccounts)
            {   
                
                
                if(this.searchByAccount == false){
                    //accountNumber = accDetail.AccountNumber;
                    //accountType = accDetail.ApplicationCD; // this holds Product Code
                    //productDesc = accDetail.ApplicationDesc; // this holds Product Description
                    accountNumber = acc.accountNum;
                    accountType = acc.appCD; // this holds Product Code
                    //US2202398 -M08 LEH - Post Implementation - Comment out setting the product description
                    //productDesc = acc.c2aRltTypDesc; // this holds Product Description
                    //June 2024 changes for new email and alternate address API
                    bankNumber = acc.ctrRealBankNbr;
                    system.debug('accountNumber '+accountNumber );
                    if(removeAccounts != null && removeAccounts.contains(acc.appCD)){
                        continue;    
                    }else if(fourDigitsAcc != null && fourDigitsAcc.contains(acc.appCD) 
                             && acc.accountNum != null && acc.accountNum.length()>4){ 
                                 accountNumber=acc.accountNum.substring(acc.accountNum.length()-4,acc.accountNum.length());   
                             }
                    accountTypeAccountNumberCombination = accountNumber+' - '+accountType; 
                    //system.debug('accountNumber '+accountNumber );
                    //this.caseRecord.Account_Number__c = this.accountNumber;
                    //this.caseRecord.Account_Type__c = this.accountType;
                    //Added for account number search 2026 M02
                    if(accountNumber!=Null && accountNumber!='' && this.caseRecord.SearchAccNumberValue__c!=Null && this.caseRecord.SearchAccNumberValue__c!='')
                    {
                    if((accountNumber==this.caseRecord.SearchAccNumberValue__c) || ((accountNumber!=null)&&(accountNumber!='')&&(accountNumber.contains(this.caseRecord.SearchAccNumberValue__c))) || ( (this.caseRecord.SearchAccNumberValue__c!=null) && (this.caseRecord.SearchAccNumberValue__c!='') && ((this.caseRecord.SearchAccNumberValue__c.contains(accountNumber)))))
                    {
                        this.caseRecord.Account_Number__c = accountNumber;
                        this.caseRecord.SearchAccTypeValue__c=accountType;
                        //system.debug('accountNumber '+accountNumber );
                        //system.debug('accountNumber '+this.accountNumber );
                        //system.debug('this.accountNumber'+this.accountNumber);
                        //system.debug('this.accountType'+this.accountType);
                        List<Account_Type_Mapping__c> accountTypeForAccount=[SELECT CMI_Account_Type__c FROM Account_Type_Mapping__c WHERE CIS_Account_Type__c=:accountType];
                        if(accountTypeForAccount.size()>0)
                        {
                            this.caseRecord.Account_Type__c=accountTypeForAccount[0].CMI_Account_Type__c;
                        }       
                        else
                        {
                            this.caseRecord.Account_Type__c='Other';
                        }
                        //this.caseRecord.Account_Type__c = this.accountType;    
                    }
                    }
                    arr = new Arrangement(accountNumber, accountType, productDesc, accountTypeAccountNumberCombination,1,bankNumber); 
                    arrangements.add(arr);
                    
                    //Hardcoded testing to be removed after unit testing
                    /*arr1 = new Arrangement('401000947800010', 'PMA', productDesc, '401000947800010 - PMA',1,bankNumber); 
                    arrangements.add(arr1);
                    arr2 = new Arrangement('401000947800011', 'GBR', productDesc, '401000947800010 - GBR',1,bankNumber); 
                    arrangements.add(arr2);
                    arr3 = new Arrangement('401000947800012', 'HSA', productDesc, '401000947800010 - HSA',1,bankNumber); 
                    arrangements.add(arr3);
                    arr4 = new Arrangement('401000947800013', 'SHF', productDesc, '401000947800010 - SHF',1,bankNumber); 
                    arrangements.add(arr4);
                    arr5 = new Arrangement('401000947800014', 'SWP', productDesc, '401000947800010 - SWP',1,bankNumber); 
                    arrangements.add(arr5);*/
                    //Hardcoded testing to be removed after unit testing
                    
                    //system.debug('arrangements :- Select Account List'+arrangements);                
                }else{
                    /*for(i=0;i<this.AccountNumber.length();i++){
if(){
this.AccountNumber.replaceFirst(regex, replacement)  
}else{
i=25;
}
}*/
                    if(acc.accountNum.contains(this.AccountNumber.replaceFirst('^0+', ''))){
                        accountNumber = acc.accountNum;
                        accountType = acc.appCD; // this holds Product Code
                        
                        List<Account_Type_Mapping__c> accountTypeForAccount=[SELECT CMI_Account_Type__c FROM Account_Type_Mapping__c WHERE CIS_Account_Type__c=:acc.appCD];
                        if(accountTypeForAccount.size()>0)
                        {
                            this.caseRecord.Account_Type__c=accountTypeForAccount[0].CMI_Account_Type__c;
                        }       
                        else
                        {
                            this.caseRecord.Account_Type__c='Other';
                        }
                        productDesc = acc.c2aRltTypDesc; // this holds Product Description
                        //June 2024 changes for new email and alternate address API
                        bankNumber = acc.ctrRealBankNbr;
                        
                        if(removeAccounts != null && removeAccounts.contains(acc.appCD)){
                            continue;    
                        }else if(fourDigitsAcc != null && fourDigitsAcc.contains(acc.appCD) 
                                 && acc.accountNum != null && acc.accountNum.length()>4){ 
                                     accountNumber=acc.accountNum.substring(acc.accountNum.length()-4,acc.accountNum.length());   
                                     this.caseRecord.Account_Number__c = accountNumber;
                                 }
                        accountTypeAccountNumberCombination = accountNumber+' - '+accountType; 
                        //this.caseRecord.Account_Number__c = this.accountNumber;
                        //this.caseRecord.Account_Type__c = this.accountType;
                        arr = new Arrangement(accountNumber, accountType, productDesc, accountTypeAccountNumberCombination,1,bankNumber); 
                        arrangements.add(arr);    
                    }}                              
            }} 
        //Financial Account search code ends here-----        
        System.debug('Retreive Account Details Method Ends Here------------->');
        return arrangements;            
    }
    
    //Method to retrieve Client Details while coming from the CLP Flow
    // Since we are searching the cif on the basis of the value which the CLP is sending in the URL, therefore passing that cin in the parameter for this method
    public String selectedPartyFromCLP(String cifPassed)
    {
        System.debug('Selected Party From CLP Method Starts Here------------>');
        CIFSearchResult fetchCompleteSearchResult = new CIFSearchResult();
        fetchCompleteSearchResult= ResultsMap.get(cifPassed);
        createAccount(fetchCompleteSearchResult);  
        System.debug('Selected Party From CLP Method Ends Here------------>');
        return CIF;
    }
    //Wrapper Class created for storing all parties info fetched during the Client Search from CIF
    public class CIFSearchResult
    {
        private boolean assignIndividual = false;
        //private string assignPartyId;
        private string assignName;
        private string assignTIN;
        private string assignTINType;
        private Date assignDOB;
        private string assignAddressLine1;
        // October 2024 - US1386404 and US1386405 - TCC - Save Address Line 1 and 2 Contact Address 
        private string assignAddressLine2;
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

        // October 2024 - US1386404 and US1386405 - TCC - Save Address Line 1 and 2 Contact Address      
        //This property is used to assign Address Line 2
        public string AddressLine2
        {
            get
            {
                return assignAddressLine2;
            }
            set
            {
                assignAddressLine2 = value;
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
    
    
    public static Boolean validateEmail(String email) {
        Boolean res = true;
        
        
        String emailRegex = '^[a-zA-Z0-9._|\\\\%#~`=?&/$^*!}{+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,4}$'; // source: <a href="http://www.regular-expressions.info/email.html" target="_blank" rel="nofollow">http://www.regular-expressions.info/email.html</a>
        Pattern MyPattern = Pattern.compile(emailRegex);
        Matcher MyMatcher = MyPattern.matcher(email);
        
        if (!MyMatcher.matches()) 
            res = false;
        return res; 
    }
    
    public class CifResponse 
    {
        public List<CifAccount> cifaccounts;
    }

    public class CifAccount 
    {
        public Integer cifStaticKey;
        public String cifShortNum;
        public String clntTypInd;
        public String nameLn1;
        public String accountNum;
        public String appCD;
        public String c2aRltTypCd;
        public String c2aRltTypDesc;
        public String ctrRealBankNbr;
        public String ctr5dNbr;
    }
}