@SuppressWarnings('PMD.ApexCRUDViolation')
public class CMIClientManagement_ControllerExtension
{    
    //Author: Sumeet Kanjilal    
    //Date: 24th December, 2013    
    //Description: This controller is used for all the Case pages of different Record Types.
    
   
    
    //Creating a private varibale to store the selected Account Information while coming from Modal
    private String selectedAccountFromModal;
    
    //Creating a wrapper object reference as variable and inside the Property to be send as an attribute to the Search Component
    private Arrangement arrangement;
    public Arrangement assignArrangement
    {
        get
        {
            return arrangement;
        }
        set
        {
            arrangement=value;
            system.debug('$$$$PSS- arrangment value after modal close' + arrangement);
        }
    }
    private static boolean makeRequired=true;
    public boolean makeSelectAccountRequired
    {
        get
        {
            return makeRequired;
        }
        set
        {
            makeRequired=value;
        }
    } 
     
     private static boolean makeNotRequired=true;
    public boolean makeSelectAccountNotRequired
    {
        get
        {
            return makeNotRequired;
        }
        set
        {
            makeNotRequired=value;
        }
    }    
    
    //Variable which stores the Client CIN 
    private String CIN;
    
    //Variable to hold the Account number coming from the url
    private String acctNumber;
    
    //Variable to hold the Account type coming from the url
    private String acctType;
    
    //Map is used to store the Arrangemen Details with unique key
    private Map<String,Arrangement> storeAccountInformationWithKey{get;set;}
    
    //Map is used to store the CMI Account Type for the corresponding CIS Account Type
    //private Map<String,String> CMIAccountType;
    
    //the Case record that's being managed
    @TestVisible
    private final Case caseRecord;
    
    
    
    // This variable is used to find from which Page Flow User is navigating from
    //Please refer to the below mentioned property for the description of page flow.    
    private string findSource;

    //This variable and its corresponding preoperty is used for assigning the total Pages present in the Account List
    private string totalAccountPages;
    public string assignTotalAccountPages
    {
        get
        {
            return totalAccountPages;
        }

        set
        {
            totalAccountPages=value;
        }
    }
    
    //this property is used to store source form where user is navigating to this page.
    // This identifies whether the User is coming from:
    //1. Clicking on Case Tab
    //2. Clicking on Create New Case Tab by first searching for client in CIS
    //3. Account Detail Page
    public string source
    {
        get
        {
            return findSource;
        }
        set
        {
            findSource=value;
        }
    }
    
    //Variable used to differentiate various Case Record Types
    private string recordTypeName;
    
    //Variable to capture the User Selection of Account Detail from the List
    private String assignSelectedAccountInformation;
    
    //Variable to identify that the User coming after creating a client in CIS
    private boolean isComingAfterClientCreation;
    
    //Creating a Wrapper List Variable for Storing the Account Details returned from CIS Search
    private List<Arrangement> accountDetails;
    
    //Variable to control the opening and closing of Search Modal Dialog
    private boolean assignSearchModalStatus;
    
    //Variable to control the opening and closing of Create Modal Dialog
    private boolean assignCreateModalStatus;
    
    //map to store the 16 digits for credit card
    private Map<string, string> creditCardMap{get;set;}
      
    //Property to find the selected Account Detail Information provided by the User
    public String selectedAccountInformation
    {
        get
        {
            return assignSelectedAccountInformation;
        }
        set
        {
            assignSelectedAccountInformation=value;
        }
    }
    
       
    //Property to find whether the User is coming after Client Creation in CIS
    public boolean comingAfterCreatingClient
    {
        get
        {
            return isComingAfterClientCreation;
        }
        set
        {
            isComingAfterClientCreation=value;
        }
    }
  
        
    //Property which is used to pass to the Search Component Controller as a reference of the Arrangement Object
    public List<Arrangement> assignAccountDetails
    {
        get
        {
            return accountDetails;
        }
        set
        {
            accountDetails=value;
        }
    }
   
    // A Boolean Property created to control the opening and closing of Search Modal Dialog
    public boolean searchModalStatus    
    {
        get
        {
            return assignSearchModalStatus;
        }
        set
        {
            assignSearchModalStatus=value;
        }
    }
    
    // A Boolean Property created to control the opening and closing of Create Modal Dialog
    public boolean createModalStatus    
    {
        get
        {
            return assignCreateModalStatus;
        }
        set
        {
            assignCreateModalStatus=value;
        }
    }
    
    // A variable and its corresponding Boolean Property created to control the opening and closing of Account Modal Dialog
    private boolean assignAccountModalStatus;
    public boolean accountModalStatus    
    {
        get
        {
            return assignAccountModalStatus;
        }
        set
        {
            assignAccountModalStatus=value;
        }
    }
    
    //Start Changes for CMI 2014 Release 2
    //This property is used to identify the byPass Client Search functionality scenario on the page  
    private String identifyByPassClientSearch;
    public String clientSearchByPassed
    {
        get
        {
            return identifyByPassClientSearch;
        }
        set
        {
            identifyByPassClientSearch=value;
        }
    }
    //End Changes for CMI 2014 Release 2

    //Start changes for CMI 2014 Release 3
    private boolean openCRSSearch;
    //property to open CRS query link
    public boolean openSearchWindow
    {        
        get
        {
            return openCRSSearch;
        }
        set
        {
            openCRSSearch=value;
        }
    }

    private String verifyClientResult;    
    public String verifyClientMessage    
    {        
        get
        {
            return verifyClientResult;
        }
        set
        {
            verifyClientResult=value;
        }
    }
    
    //list to store the search results if it is a joint account 
    /*private List<CPRSearchClient_Controller.CISSearchResult> searchResultsForJointAccount;
    public List<CPRSearchClient_Controller.CISSearchResult> assignSearchResultsForJointAccount
    {
        get
        {
            return searchResultsForJointAccount;
        }
        set
        {
            searchResultsForJointAccount=value;
        }
    }*/

    private boolean openListOfAccounts;
    //property to display joint account search results
    public boolean openAccountList
    {        
        get
        {
            return openListOfAccounts;
        }
        set
        {
            openListOfAccounts=value;
        }
    }
    
    //Variable to store the helper instance as two methods are called for joint account verification
    //one for searching and one for selection of client
    private VerifyClientHelper verifyClientHelperInstance;
    //End changes for CMI 2014 Release 3
        
    private String comments;
    
    //This variable and property is used to display the message on the page that the account type is Credit Card or Debit Card. Please search using the Search Client button.
    private String infoMessage='';
    
    public String assignInfoMessage
    {
        get
        {
            return infoMessage;
        }
        set
        {
            infoMessage=value;
        }
    } 
     
    
    private Boolean accountType=false;  
    public boolean renderAccountType    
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
 
    //MARCH 2023
    public boolean showApplicationID = false;  
    public boolean rendershowApplicationID    
    {
        get
        {
            return showApplicationID;
        }
        set
        {
            showApplicationID=value;
        }
    } 
    //MARCH 2023
        
        
    private Boolean relationshipManaged=false;  
    public boolean showRelationshipManaged    
    {
        get
        {
            return relationshipManaged;
        }
        set
        {
            relationshipManaged=value;
        }
    }        
    
   
    
    
    
    //Start changes for CMI 2014 Release 3 warranty fixes
    private List<SelectOption> acctTypeDetailField;
    public List<SelectOption> acctTypeDetailFieldValue
    {
        get
        {
            //Start changes for 2017 feb release
            //Added Code to fetch account type detail when account type is commercial loan
           // added Code comparison changes 
           // Added new Account Types conditions which are added in JAN22 Release
            if((acctTypeDetailField == null || (acctTypeDetailField != null && acctTypeDetailField.size()==0))
            && caseRecord != null && (caseRecord.Account_type__c == 'Credit card' || caseRecord.Account_type__c == 'Credit Card' || caseRecord.Account_type__c == 'Consumer Loan' || caseRecord.Account_type__c == 'Private Wealth Mgmt' || caseRecord.Account_type__c == 'Wholesale Other' || caseRecord.Account_type__c == 'Commercial Loan' || caseRecord.Account_type__c=='Treasury & Payment Solutions' || caseRecord.Account_Type__c == 'Affiliate/Subsidiary' || caseRecord.Account_Type__c == 'Trust Account (Fiduciary)' || caseRecord.Account_Type__c == 'Corporate and Institutional Group (CIG)' || caseRecord.Account_Type__c == 'Debit Card' || caseRecord.Account_Type__c == 'Deposit' || caseRecord.Account_Type__c == 'Merchant Services' || caseRecord.Account_Type__c == 'Mortgage Loan')
            )
            {
                List<SelectOption> acctTypeDetailValues = new List<SelectOption>();
                List<String> accTypeDetailValues = new List<String> ();
                if(caseRecord.Account_type__c == 'Credit card' || caseRecord.Account_type__c == 'Credit card')
                {
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Credit Card');                      
                }
                //Compliance & Risk is added in the below condition for CMI 2015 fixes
                else if(caseRecord.Account_type__c == 'Consumer Loan' )                
                { 
                    
                    acctTypeDetailValues.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Consumer Loan'); 
                    
                    
                }
                else if(caseRecord.Account_type__c=='Commercial Loan' )                
                {
                    acctTypeDetailValues.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Commercial Loan'); 
                }
                
                else if(caseRecord.Account_type__c=='Treasury & Payment Solutions' )                
                {
                    acctTypeDetailValues.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Treasury & Payment Solutions'); 
                }
                
                //Start changes for 2017 feb release
                else if((recordTypeName == 'Third Party' ||  recordTypeName == 'Client Advocacy') && caseRecord.Account_type__c == 'Private Wealth Mgmt')              
                {
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Private Wealth Mgmt'); 
                }
                else if((recordTypeName == 'Third Party' || recordTypeName == 'Executive Services Case' || recordTypeName == 'Client Advocacy') && caseRecord.Account_type__c == 'Wholesale Other')
                {
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Wholesale Other');
                    system.debug('inside Wholesale Other'); 
                }
                //Start-- Below code is added for JAN22 Release
                else if(caseRecord.Account_type__c == 'Affiliate/Subsidiary' )                
                {
                    acctTypeDetailValues.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Affiliate/Subsidiary');    
                }
                else if(caseRecord.Account_type__c == 'Trust Account (Fiduciary)' )                
                {
                    acctTypeDetailValues.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Trust Account (Fiduciary)');     
                }
                else if(caseRecord.Account_type__c == 'Corporate and Institutional Group (CIG)' )                
                {
                    acctTypeDetailValues.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Corporate and Institutional Group (CIG)');     
                }
                else if(caseRecord.Account_type__c == 'Merchant Services' )                
                {
                    acctTypeDetailValues.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Merchant Services');     
                }
                else if(caseRecord.Account_type__c == 'Mortgage Loan' )                
                {
                    acctTypeDetailValues.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Mortgage Loan');     
                }
                else if(caseRecord.Account_type__c == 'Debit Card' )                
                {
                    acctTypeDetailValues.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Debit Card');     
                }
                else if(caseRecord.Account_type__c == 'Deposit' )                
                {
                    acctTypeDetailValues.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Deposit');     
                }
                //End-- Below code is added for JAN22 Release
                for(String value: accTypeDetailValues)
                {
                    acctTypeDetailValues.add(new SelectOption(value,value));
                }
                               
                return acctTypeDetailValues;
            }
            else
            {
                return acctTypeDetailField;
            }
        }
        set
        {
            acctTypeDetailField=value;
        }
    }
    //End changes for CMI 2014 Release 3 warranty fixes
    

    //Start changes for CMI 2015 Iteration 2
    private Datetime rel2DeploymentDate;
    public Datetime rel2DeploymentDateValue
    {
        get
        {
            return rel2DeploymentDate;
        }
        set
        {
            rel2DeploymentDate=value;
        }
    }
    
    //Method to determine if SRD field is editable for the current user profile
    public boolean SRDEditable
    {
        get
        {
                        
            // Find all the Request Type in the custom setting
            Map<String, SRD_Editable_Profile__c> profileNames = SRD_Editable_Profile__c.getAll();
                        
            Set<String> profileList= new Set<String>();
            profileList.addAll(profileNames.keyset());

            Id profileId=userinfo.getProfileId();
            String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
            system.debug('ProfileName'+profileName);

            if(profileList.contains(profileName))
            {
                return true;
            }
            else
            {
                return false;
            }
        }
    }        
    //End changes for CMI 2015 Iteration 2
            
    
    //Start changes for CMI 2016 June Release.This variable is referred in Internal pages and used to redirect to the related STProduct.
    private id stProductIdValue;  
    public id stProductId    
    {
        get
        {
            return stProductIdValue;
        }
        set
        {
            stProductIdValue=value;
        }
    }
    
    //Manoj 2023 Feb changes
    private static boolean accTypeDetailOutput=false;
    public boolean makeAccTypeDetailOutput
    {
        get
        {
            return accTypeDetailOutput;
        }
        set
        {
            accTypeDetailOutput=value;
        }
    } 
   
    //For CIF Interim Search M11 2020, Created below variable
    //Variable to check if CIF search is being performed
    public Boolean cifSearch {get; set;}
    
    //End changes for CMI 2016 June Release
    Public String caseOriginValueCMI;
     //Start of code comparison changes
        public String SessionId{get;set;}
        public String IpAddress{get;set;}
        public String RACFID{get;set;}
        public String UserName{get;set;}
        public String browser{get;set;}
        public String wrapperUrl{get;set;}
        public Boolean renderPage{get;set;}
        public Boolean renderRedirectPage{get;set;}
        
  public void checkIfSitePageWrapper(){
        sessionId = ApexPages.currentPage().getParameters().get('SessionId');
        RACFID = ApexPages.currentPage().getParameters().get('RACFID');
        IpAddress = ApexPages.currentPage().getParameters().get('Ip');
        UserName = ApexPages.currentPage().getParameters().get('uname');
        browser = ApexPages.currentPage().getParameters().get('browser');
        
        SitePageWrapperConfig__c config = SitePageWrapperConfig__c.getValues('WrapperURL');
        wrapperUrl = config.Value__c;
        
        System.debug('===============sessionId : '+sessionId);
        if(sessionId == null){
            renderPage = false;
            renderRedirectPage = true;
            
             IRMUtilityClass.log('','','','CreditDisputeWebFormPage','AccessSitePage','Accessed Site page directly. Redirecting to wrapper.','Success','');

        }else{
            renderPage = true;
            renderRedirectPage = false;
            IRMUtilityClass.log(sessionId,IpAddress,RACFID,'CreditDisputeWebFormPage','AccessSitePageWrapper','Accessing Wrapper','Success',browser);

        }
    } //end of code comparison changes
   //Defining the constructor
    public CMIClientManagement_ControllerExtension(ApexPages.StandardController stdController) 
    {
        System.debug('Constructor Starts Here--------->');
        //start of Code Comparison changes
          SessionId = ApexPages.currentPage().getParameters().get('SessionId');
          IpAddress = ApexPages.currentPage().getParameters().get('Ip');
          RACFID = ApexPages.currentPage().getParameters().get('RACFID');
          UserName = ApexPages.currentPage().getParameters().get('uname');
          browser = ApexPages.currentPage().getParameters().get('browser');   
        SitePageWrapperConfig__c config = SitePageWrapperConfig__c.getValues('WrapperURL');
        //wrapperUrl = config.Value__c;
        
        System.debug('===============sessionId : '+sessionId);
        if(sessionId == null){
            renderPage = false;
            renderRedirectPage = true;
            
             //IRMUtilityClass.log('','','','CreditDisputeWebFormPage','AccessSitePage','Accessed Site page directly. Redirecting to wrapper.','Success','');

        }else{
            renderPage = true;
            renderRedirectPage = false;
            //IRMUtilityClass.log(sessionId,IpAddress,RACFID,'CreditDisputeWebFormPage','AccessSitePageWrapper','Accessing Wrapper','Success',browser);

        } //end of code comparison changes
        
        //capture the Case record that's being managed
        caseRecord = (Case)stdController.getRecord();
        system.debug('caseRecord---->'+caseRecord);
        //Initializing the Case page assuming the User is a Client and not an Observer        
        isComingAfterClientCreation=false;
        
        
        //Initializing the List of Wrapper for fetching the account details
        accountDetails= new List<Arrangement>();
        
        assignSearchModalStatus=false;
        
        //start changes for CMI 2014.1 break/fixes
        //retrieving the record type name from the record type id for the case object reference
        System.debug('RecordTypeId'+caseRecord.RecordTypeId);
        recordTypeName = Schema.SObjectType.Case.getRecordTypeInfosById().get(caseRecord.RecordTypeId).getName();
        System.debug('Record Type Name'+recordTypeName);
        
        //end changes for CMI 2014.1 break/fixes
        //start changes for CMI 2016 October release 

        //caseRecord.Origin = 'CFS Phone';
        
        //end changes for CMI 2016 October release 

        //caseOriginValueCMI = caseRecord.Origin;
        system.debug('newOriginValue' +caseOriginValueCMI );
        
        //For Older Cases where the Special Initiatives is null then assign the picklist value to Other as default
        //This will render the Account Number and Account Type field as input when the page is rendered
        // START Credit Dispute Release 1: Added record type condition to bypass if condition. END
        if(recordTypeName != 'Credit Dispute' && caseRecord.Special_Initiatives__c==null )
        {
            assignSelectedAccountInformation='Other';
        }      
        
        acctNumber=ApexPages.currentPage().getParameters().get('accountNumber');
        acctType=ApexPages.currentPage().getParameters().get('accountType');
        if(acctNumber<>null && acctNumber<>'')
        {
            CMIHelper.retrieveCMIAccountTypeMappingForCIS(acctType,acctNumber,caseRecord);
            assignSelectedAccountInformation=caseRecord.Account_Number__c+' - '+acctType;
            
        }        
        //Initializing the Arrangement Wrapper Class
        arrangement=new Arrangement();
        
        //Start changes  for CMI 2014 Release 2.
        //The below code is added to display the bypass search checkbox on the edit pages if it has been checked on the new page
        if(caseRecord.bypassSearchProcess__c!=null)
        {
            arrangement.byPassSearchProcess=caseRecord.bypassSearchProcess__c;
        }       
        if(CIN==null || CIN=='')
        {
            CIN=caseRecord.CIN__c;
        }
        
        // A parameter client has been passed from InternalCPRCaseListPage to identify the client who has bypassed the search process.
        identifyByPassClientSearch=ApexPages.currentPage().getParameters().get('client');
        system.debug('identifyByPassClientSearch'+identifyByPassClientSearch); // NOPMD - ApexDangerousMethods
        // If the parameter contains the value 'byPassClientSearch' then the checkbox bypassSearchProcess is set to true;
        if (identifyByPassClientSearch == 'byPassClientSearch' || identifyByPassClientSearch == 'byPassClientSearchCIF')
        {
            caseRecord.bypassSearchProcess__c=true;
        }
        //End changes  for CMI 2014 Release 2.
        
        //Start changes  for CMI 2014 Release 3 warranty fixes .
        if(recordTypeName != 'Credit Dispute')
        {
            createDropdownForAcctTypeDetail('onLoad');
        
            //End changes  for CMI 2014 Release 3 warranty fixes.        

            //Start changes for CMI 2015 Iteration 2 
            CMI_Release_Dates__c relDate= CMI_Release_Dates__c.getValues('CMI 2015 Iteration 2'); 
            rel2DeploymentDate = relDate.Date_time__c;                            
            
            /*if(caseRecord.Refund__c=='Monetary Relief' && (caseRecord.Type_of_Refund__c=='Suppress Collection Activity' ||  caseRecord.Type_of_Refund__c=='Update Credit Reporting'))
            {
                caseRecord.Type_of_Refund__c=Null;    
            }*/
            //End changes for CMI 2015 Iteration 2    
            
            
            //start changes for CMI 2016 October release 

           //caseRecord.Number_of_Prior_Contacts__c='No Prior Contacts Noted'; 
           
           //end changes for CMI 2016 October release 
  
        }
        
        //Start changes for CMI 2016 June Release. This block fetches the related STProduct in order to redirect on Clicking Account Number.
        if(caseRecord.Account_Number__c!=null && caseRecord.Account_Number__c!='' && caseRecord.Account_Type__c!=null && caseRecord.Account_Type__c!='')
        {
            stProductIdValue=findSTProduct();
        }
        //End changes for CMI 2016 June Release
        
        
         if(caseRecord.Product_Code__c!=null && caseRecord.Product_Code__c!='')
        {
            accTypeDetailOutput=false;
            //List<Default_Account_Type_Detail__mdt> AD = Default_Account_Type_Detail__mdt.getAll().values();
            Default_Account_Type_Detail__mdt[] AD = [SELECT DeveloperName, Account_Type_Detail_Value__c
                                                                 FROM Default_Account_Type_Detail__mdt];
            for(Default_Account_Type_Detail__mdt ADvalue:AD)
            {
                if(ADvalue.DeveloperName==caseRecord.Product_Code__c)
                {
                   accTypeDetailOutput=true; 
                    //MARCH 2023
                    if(caseRecord.Account_Type_Detail__c == 'Service Finance Company, LLC' && recordTypeName == 'Client Advocacy'){
                        caseRecord.Is_this_a_Non_Truist_Counterparty__c = 'Yes';        
                    }
                    //MARCH 2023
                   break; 
                }
                
            }
        }
        System.debug('Constructor Ends Here--------->');
        
                
    }
                    
    
    // Method which set the Modal value to true for closing the Modal Dialog
    public void showModalDialog()
    {   system.debug('@@ test modal');
        if(arrangement==null)
        {
            arrangement= new Arrangement();
        }
        IRMUtilityClass.log(SessionId,IpAddress,RACFID,'Search Client','SearchClient','Accessed Site page directly. Redirecting to wrapper.','Success', browser);//code comparison change
        arrangement.assignIsModalOpen = true;
     //For CIF Interim Search M11 2020, Added for CIF check
        cifSearch = false;
        // Commented below line for May'22 Release
        //caseRecord.hBBT_Client_Non_Client__c = false;
    }
    
    // Method which set the Modal value to true for closing the Modal Dialog for CIF
    // Start changes for CIF Interim Search M11 2020
    public void showCIFModalDialog()
    {   
        if(arrangement==null)
        {
            arrangement= new Arrangement();
        }
        //IRMUtilityClass.log(SessionId,IpAddress,RACFID,'Search Client','SearchClient','Accessed Site page directly. Redirecting to wrapper.','Success', browser);//code comparison change
        arrangement.assignIsModalOpenCIF=true;
        cifSearch = true; 
        //caseRecord.hBBT_Client_Non_Client__c =  true;
    }
    public void bypassReasonFunction(){
        /*if((caseRecord.Reason_for_Overriding_Search_Process__c=='hBBT Client') ||(caseRecord.Reason_for_Overriding_Search_Process__c=='hBBT Client Not in Client 360') ){
            caseRecord.hBBT_Client_Non_Client__c =  true;
        }else{
             caseRecord.hBBT_Client_Non_Client__c =  false;
        }
        caseRecord.CIF__c = '';*/
    }
    //End of CIF Interim Search M11 2020
    
    // Method which set the Modal value to false for closing the Modal Dialog
    public void hideModalDialog()
    {
        //caseRecord.Is_This_a_Client__c='Yes';//Commented as this field is to be populated only when there is successfull Selection of Client.
        caseRecord.Account_Type__c=Null;
        assignSearchModalStatus=false;
        
    }

    
    // Method which set the Modal value to false for closing the Modal Dialog
    public void hideAccountModalDialog()
    {
        //CIN=caseRecord.CIN__c;
        selectedAccountInformation='--NONE--';
        caseRecord.Assign_Select_Account__c='--NONE--';
        //caseRecord.Is_This_a_Client__c='Yes';//Commented as this field is to be populated only when there is successfull Selection of Client.
        assignAccountModalStatus=false;
    }
    
    // Method which set the Modal value to true for opening the Create Modal Dialog
    public void showCreateModalDialog()
    {        
        assignCreateModalStatus=true;
        
        // Start changes for CMI 2014 Release 2 
        // On clicking on Create Observer Button the checkbox for bypass search should disappear when both the Search Client and Create Observer buttons are displayed           
        if(arrangement!=null)            
        {
            arrangement.byPassSearchProcess=false;            
        }
        caseRecord.BypassSearchProcess__c=false;
        caseRecord.Reason_for_Overriding_Search_Process__c=Null;
        caseRecord.Is_This_A_Private_Wealth_Client__c=Null;
        caseRecord.Client_Follow_Up_Needed__c=Null;
        caseRecord.Contact_Method__c=Null;
        // End changes for CMI 2014 Release 2
        IRMUtilityClass.log(SessionId,IpAddress,RACFID,'Create Observer','CreateObserver','Accessed Site page directly. Redirecting to wrapper.','Success', browser);//code comparison chnage

    }
            
    // Method which set the Modal value to false for closing the Create Modal Dialog
    public void hideCreateModalDialog()
    {   
        isComingAfterClientCreation=true;
        assignCreateModalStatus=false;
        IRMUtilityClass.log(SessionId,IpAddress,RACFID,'Return To Case','Return To Case','Accessed Site page directly. Redirecting to wrapper.','Success', browser);//code comparison change

        //caseRecord.Is_This_a_Client__c='No';//Commented as this field is to be populated only when there is successfull Creation of Client.
    }
    
     public boolean getRequired()
    {
        Boolean required;
        required=makeRequired;
        return required;
    }

    //Added for CIF - Kajal
    public boolean getIsCIF(){
        String cifnumber=ApexPages.currentPage().getParameters().get('cif');
        
        return true;
    }

    //Getter Method which creates a dropdown list for the Account listed for the selected Client
    public List<selectOption> getAccountsList()
    {
        system.debug('assignSelectedAccountInformation 1 '+assignSelectedAccountInformation);
        /*if(caseRecord.Assign_Select_Account__c!='Other')
        { 
            caseRecord.Assign_Select_Account__c='--NONE--'; 
        }*/  
       
       
       
        //For CMI 2014 Release 2, the below if condition is added
        //This is added because if the account list has already been retrieved after searching and selecting a client, it need not be retrieved again
        if(accountDetails != null && accountDetails.size()== 0)
        {
            //The below line is added in order to repopulate the value of CIN 
            //This is done because, on bypassing search with a CIN entered and searching for another client, the old value of CIN is retained
            CIN=caseRecord.CIN__c;
            system.debug('CIN in get accounts list '+caseRecord.CIN__c);
            //This condition will differentiate the flow based on whether the User is coming from Case Tab or from Account/Internal CIS Client Search Tab 
            if(CIN==null || CIN=='')
            {
                CIN=ApexPages.currentPage().getParameters().get('cin');
                System.debug('Checkpoint 1----->'+CIN);
            }
            
            if(CIN!=null && CIN!='')        
            {               
               //Fetching the account for the CIN, added for CMI 2014 Release 2
               List<Account> accRecord=[Select partyId__c from Account where CIN__c=:CIN];
               
               //The below if condition is added for CMI 2014 Release 2 because, for some cases account record is not created though the CIN is stored on the case               
               if(accRecord.size()>0)
               {
                    System.debug('Checkpoint 2----->');
                    //fetch the party id.            
                    String partyIdOfClient=accRecord[0].partyId__c;
                    System.debug('Checkpoint 3----->'+partyIdOfClient);
                    //CPRSearchClient_Controller searchClient= new CPRSearchClient_Controller();
                    //searchClient.assignArrangements=new List<Arrangement>();
                    //accountDetails= searchClient.retrieveArrangementSummariesForParty(partyIdOfClient,'1');
                }
            }
            
            String CIF = caseRecord.CIF__c;
            if(CIF == null || CIF == '') {
                CIF=ApexPages.currentPage().getParameters().get('cif');
                System.debug('Checkpoint 2----->'+CIF);
            }
            
            if(CIF!=null && CIF!='')        
            {               
               //The below if condition is added for CMI 2014 Release 2 because, for some cases account record is not created though the CIN is stored on the case               
                System.debug('Checkpoint 2 inside cif----->');
                //fetch the party id.
                CIFSearchClient_Controller searchClient= new CIFSearchClient_Controller();
                searchClient.assignArrangements=new List<Arrangement>();
                accountDetails= searchClient.retrieveArrangementSummariesForParty(CIF, '1');
                
             }
                        
        }
        
        system.debug('assignSelectedAccountInformation 2 '+assignSelectedAccountInformation);
        system.debug('assignAccountDetailssize'+assignAccountDetails.size());
        List<selectOption> options;
        if(assignAccountDetails<>null)
        {
             //assignSelectedAccountInformation='1000133859024 - DEP';             
             options= new List<selectOption>();
             storeAccountInformationWithKey= new Map<String,Arrangement>();
             Boolean isTotalPagesAssigned=false;
             Integer totalPageCount=0;
             options.add(new selectOption('--NONE--','--NONE--'));
             creditCardMap = new Map<string, string>();
             //System.debug('Check Account Details-------->'+accountDetails);

             for(Integer details=0;details<accountDetails.size();details++)
             {
                 //This scenario has been added because for a User raising a case from Mortgage Helpline 
                 //The default Account Type is Mortgage Loan and hence only Mortgage Account Number for the client should be only visible
                 options.add(new selectOption(accountDetails[details].accountTypeAccountNumberCombination,accountDetails[details].accountTypeAccountNumberCombination));
                 storeAccountInformationWithKey.put(accountDetails[details].accountTypeAccountNumberCombination,accountDetails[details]);
                 if(!isTotalPagesAssigned)
                 {
                     totalPageCount=accountDetails[details].totalAvailablePages != null ? Integer.valueOf(accountDetails[details].totalAvailablePages): 1;
                     isTotalPagesAssigned=true;
                 }
                 
                 
                 if((caseRecord.Account_Number__c<>null) && (caseRecord.Account_Number__c<>'') && (accountDetails[details].accountNumber.contains(caseRecord.Account_Number__c)))
                 {
                     assignSelectedAccountInformation=accountDetails[details].accountTypeAccountNumberCombination;                     
                 }
                 //system.debug('assignSelectedAccountInformation 5 '+assignSelectedAccountInformation);
                 //storing the 16 digits for credit card in a map
                 if((accountDetails[details].accountType == 'CCA' || accountDetails[details].accountType == 'BCC' || accountDetails[details].accountType == 'PCC') && recordTypeName == 'Credit Dispute')
                 {
                     //creditCardMap.put(accountDetails[details].accountNumber.substring(accountDetails[details].accountNumber.length()-4,accountDetails[details].accountNumber.length()),accountDetails[details].accountNumber);                     
                     //system.debug('accountDetails[details].accountNumber '+accountDetails[details].accountNumber);
                    // creditCardMap.put(accountDetails[details].accountNumber.substring(accountDetails[details].accountNumber.length()-4,accountDetails[details].accountNumber.length()),accountDetails[details].accountNumber);
                    creditCardMap.put(accountDetails[details].accountNumber,accountDetails[details].creditcardnumber );
                    //system.debug('creditcardnumber  map'+creditCardMap);
                 }                                   
             }
           
           if(totalPageCount>1)
           {
               options.add(new selectOption('More','More Accounts...'));        
           }
        }
        //Start changes for CMI 2014 Release 2
        //The below code is added in order to populate the select account list with None and other if accountDetails is null
        if (options==null)
        {
            options= new List<selectOption>(); 
            storeAccountInformationWithKey= new Map<String,Arrangement>();
            options.add(new selectOption('--NONE--','--NONE--'));   
        }
        //End changes for CMI 2014 Release 2
                
                    
        options.add(new selectOption('Other','Other'));
        
        //Added for defaulting Account Number and Account Type when search by Account Number
        if(caseRecord.SearchAccNumberValue__c!=Null && caseRecord.SearchAccNumberValue__c!='' && caseRecord.Account_Number__c !=Null && caseRecord.Account_Number__c!='' && caseRecord.Account_Type__c!=Null && caseRecord.Account_Type__c!='')
        {
            system.debug('caseRecord.SearchAccNumberValue__c'+caseRecord.SearchAccNumberValue__c);
            system.debug('caseRecord.Account_Number__c'+caseRecord.Account_Number__c);
            system.debug('caseRecord.Account_Type__c'+caseRecord.Account_Type__c);
            assignSelectedAccountInformation= caseRecord.Account_Number__c+' - '+caseRecord.SearchAccTypeValue__c;    
            //system.debug('assignSelectedAccountInformation'+assignSelectedAccountInformation);
            caseRecord.Assign_Select_Account__c=assignSelectedAccountInformation;
            caseRecord.Select_Account_Enable__c=true;  
            accountType=false;         
            storeSelectedAccountDetails1();
        }
        
        return options;
    }
    
    //Method to populate the Account Detail field as per the User previous selection on page Load
    public void retrieveArrangementSummariesList()
    {
        //A Helper Class has been created which is used here to fetch all the Account Details for the selected Client.
        //This condition checks whether this case has been created before CMI 2014 release
        if(caseRecord.Special_Initiatives__c<>null && caseRecord.Special_Initiatives__c<>'CMI Pilot 2013' && caseRecord.Is_This_a_Client__c<>'No')
        {
            //Conditions added for cif check by poorva
            if(caseRecord.CIN__c != null && caseRecord.CIN__c != ''){
             system.debug('cin value for account fetch--->'+caseRecord.CIN__c);
             accountDetails=CMIHelper.retriveAccountDetailsForSelectedClient(caseRecord.CIN__c);
            
            //Start changes for CIF Interim Search M11 2020
            }else if(caseRecord.CIF__C != null && caseRecord.CIF__c != ''){
                //CPRSearchClient_Controller searchClient= new CPRSearchClient_Controller();
                CIFSearchClient_Controller searchClient= new CIFSearchClient_Controller();
                searchClient.assignArrangements=new List<Arrangement>();                
                accountDetails=searchClient.retrieveArrangementSummariesForParty(caseRecord.CIF__C,'1');                
            }
            //End of CIF Interim Search M11 2020
            
            //Start comments for CMI 2014.1 break/fixes
            /*if(recordTypeName=='Mortgage Helpline')
            {
                 caseRecord.Account_Type__c='Mortgage Loan';
            }*/
            //End comments for CMI 2014.1 break/fixes

        }
        
    } 
    
    //JAN 2024 changes start
    //Method to set Dispute LOB for Account Types
    public void setDisputeLOB(){
        //if(caseRecord.Account_Type__c == 'Consumer Loan' && caseRecord.Account_Type_Detail__c == 'Sheffield'){
        //caseRecord.Dispute_LOB__c = 'Sheffield Financial';
        //}
        system.debug('Inside DisputeLOB');
        caseRecord.Dispute_LOB__c = Null ;
        //added case type check to avoid DisputeLOB override functionality for Deposit Value US1610718 Mohan
        if(caseRecord.Account_Type__c != null && caseRecord.Account_Type__c != ''&& caseRecord.Type != 'Deposit Dispute'){
            
            if((caseRecord.Type == 'Dispute' || caseRecord.Type == 'Inquiry Removal Request') && caseRecord.Account_Type_Detail__c != null && caseRecord.Account_Type_Detail__c != '' &&  caseRecord.Account_Type__c == 'Consumer Loan' && caseRecord.Account_Type_Detail__c == 'Regional Acceptance'){
                caseRecord.Dispute_LOB__c = 'Regional Acceptance';
            }else if(caseRecord.Account_Type__c == 'Commercial Loan' || caseRecord.Account_Type__c == 'Deposit' || caseRecord.Account_Type__c == 'Student Loan'){
                caseRecord.Dispute_LOB__c = 'Banking Operations - Default';    
            }
            
            if(caseRecord.Account_Type__c == 'Consumer Loan'){
                if(caseRecord.Account_Type_Detail__c != null && caseRecord.Account_Type_Detail__c != ''){
                    if(caseRecord.Account_Type_Detail__c == 'Home Equity Line' || caseRecord.Account_Type_Detail__c == 'Home Equity Loan' || caseRecord.Account_Type_Detail__c == 'Installment Loan' || caseRecord.Account_Type_Detail__c == 'Other'){
                        caseRecord.Dispute_LOB__c = 'Banking Operations - Default';
                    }
                    if(caseRecord.Account_Type_Detail__c == 'Lightstream'){ 
                        caseRecord.Dispute_LOB__c = 'Lightstream';
                    }
                    if(caseRecord.Account_Type_Detail__c == 'Ready Now'){ 
                        caseRecord.Dispute_LOB__c = 'Banking Operations - Constant Credit (CC)';
                    }
                    if(caseRecord.Account_Type_Detail__c == 'Sheffield'){ 
                        caseRecord.Dispute_LOB__c = 'Sheffield Financial';
                    }
                    //changes start for October 2024 :- US1205029: C.6 - Default Dispute LOB Service Finance on Teammate Form
                    if(caseRecord.Account_Type_Detail__c == 'Service Finance'){ 
                        caseRecord.Dispute_LOB__c = 'Service Finance';
                    }
                }
                
            }
            
            if(caseRecord.Account_Type__c == 'Credit Card'){
                caseRecord.Dispute_LOB__c = 'Banking Operations - Credit Card';    
            }
            
            if(caseRecord.Account_Type__c == 'Mortgage Loan'){
                caseRecord.Dispute_LOB__c = 'Mortgage';    
            } 
            
        }
        // US1610718 Mohan Changes   
        if((caseRecord.Type =='Deposit Dispute')){
            caseRecord.Dispute_LOB__c = 'Deposit Dispute';
        }
    }
    //JAN 2024 Chnages End
    
    //Method used to fetch the selected Account Information and store it in Case fields for Account Number and Account Type
    //This method will be called only from the Edit pages of all Case Record Types
    public void storeSelectedAccountDetails()
    {
        System.debug('assignSelectedAccount'+ selectedAccountInformation);
        system.debug('assignSelectedAccountInformation'+assignSelectedAccountInformation);
        //caseRecord.Account_Type_Detail__c=Null;
        showApplicationID = false;
        accTypeDetailOutput=false;
        caseRecord.AccTypeDetailRender__c=false;
        caseRecord.Select_Account_Enable__c=false;
        if(selectedAccountInformation=='Other')
        {
            caseRecord.Select_Account_Enable__c=false;
            accountType=true;
            if(caseRecord.Origin == 'TCC Research Form' && caseRecord.Type == 'Service Request' && caseRecord.Assigned_Department__c == 'Account Support Services Team'){
                caseRecord.Alternate_Address__c = '';
            }
        }
        else
        {
            accountType=false;
        }
        System.debug('renderAccountType'+renderAccountType);    
        if(assignSelectedAccountInformation=='More')
        {
            arrangement.assignIsAccountModalOpen=true;
        }
        else
        { 
            system.debug('assignSelectedAccountInformation'+assignSelectedAccountInformation);  
            arrangement=storeAccountInformationWithKey.get(assignSelectedAccountInformation);
            if(arrangement!=null)            
            {
                //manoj 2023 feb changes
                //List<Default_Account_Type_Detail__mdt> AD = Default_Account_Type_Detail__mdt.getAll().values();
                Default_Account_Type_Detail__mdt[] AD = [SELECT DeveloperName, Account_Type_Detail_Value__c
                                                                 FROM Default_Account_Type_Detail__mdt];
                for(Default_Account_Type_Detail__mdt ADvalue:AD)
                {
                    if(ADvalue.DeveloperName==arrangement.accountType)
                    {
                        caseRecord.Account_Type_Detail__c=ADvalue.Account_Type_Detail_Value__c;
                        accTypeDetailOutput=true;
                        //caseRecord.AccTypeDetailRender__c=true;
                        //caseRecord.Assign_Select_Account__c=assignSelectedAccountInformation;
                        //assignSelectedAccountInformation= caseRecord.Assign_Select_Account__c;
                        system.debug('inside accTypeDetailOutput');
                        //MARCH 2023
                        if(caseRecord.Account_Type_Detail__c == 'Service Finance Company, LLC' && recordTypeName == 'Client Advocacy'){
                            caseRecord.Is_this_a_Non_Truist_Counterparty__c = 'Yes';        
                        }
                        //MARCH 2023
                    }
                    
                }
                //Manoj 2023 Feb chnages
                /*if(arrangement.accountType=='CRL')
                {
                  caseRecord.Account_Type__c='Consumer Loan';
                  caseRecord.Account_Type_Detail__c='Line of Credit';
                  accTypeDetailOutput=true;
                }
                if(arrangement.accountType=='FSL')
                {
                    caseRecord.Account_Type_Detail__c='Student Lending - Federal';
                    accTypeDetailOutput=true;
                }
                if(arrangement.accountType=='GSK')
                {
                    caseRecord.Account_Type_Detail__c='Installment Loan';
                    accTypeDetailOutput=true;
                }
                if(arrangement.accountType=='LNP')
                {
                    caseRecord.Account_Type_Detail__c='Installment Loan';
                    accTypeDetailOutput=true;
                }
                if(arrangement.accountType=='LST')
                {
                    caseRecord.Account_Type_Detail__c='LightStream';
                    accTypeDetailOutput=true;
                }
                if(arrangement.accountType=='PSL')
                {
                    caseRecord.Account_Type_Detail__c='Student Lending - Private';
                    accTypeDetailOutput=true;
                }
                if(arrangement.accountType=='SMZ')
                {
                    caseRecord.Account_Type_Detail__c='Installment Loan';
                    accTypeDetailOutput=true;
                }*/
                
                                
                CMIHelper.populateCaseRecord(arrangement,caseRecord);
                //Changes for June 2024 to pull the Alternate Address using new AlternateAddress API
                if(caseRecord.Origin == 'TCC Research Form' && caseRecord.Type == 'Service Request' && caseRecord.Assigned_Department__c == 'Account Support Services Team'){
                    caseRecord.Alternate_Address__c = '';
                    CifservicesAltAddressSchemas.AltAddressServiceReply_element response_x = CIFFinancialAccountListController.retrieveAccountAltAddress(arrangement.accountNumber, arrangement.accountType, arrangement.bankNumber);
                    system.debug('Amit 123 Alternate Addrs'+response_x.Status);
                    if(response_x.Status.StatusDesc == 'Success' && response_x.AltAddressDetail <> Null ){
                    for(CifservicesAltAddressSchemas.AltAddressDetail_element AltAddres : response_x.AltAddressDetail)
                    {   
                        if(AltAddres.Address1 != Null && AltAddres.Address1 != ''){
                            
                            caseRecord.Alternate_Address__c = AltAddres.Address1;
                            
                            if(AltAddres.Address2 != Null && AltAddres.Address2 != ''){
                                caseRecord.Alternate_Address__c = caseRecord.Alternate_Address__c+','+AltAddres.Address2;    
                            }
                            if(AltAddres.Address3 != '' && AltAddres.Address3 != Null){
                                caseRecord.Alternate_Address__c = caseRecord.Alternate_Address__c+','+AltAddres.Address3;    
                            }
                            if(AltAddres.City != '' && AltAddres.City != Null){
                                caseRecord.Alternate_Address__c = caseRecord.Alternate_Address__c+','+AltAddres.City;    
                            }
                            if(AltAddres.State != '' && AltAddres.State != Null){
                                caseRecord.Alternate_Address__c = caseRecord.Alternate_Address__c+','+AltAddres.State;    
                            }
                            if(AltAddres.ZIP != '' && AltAddres.ZIP != Null){
                                String Zip = ((AltAddres.ZIP).length() >5 ) ? (AltAddres.ZIP.substring(0,5)+'-'+(AltAddres.ZIP.substring(5,+AltAddres.ZIP.length()))) : AltAddres.ZIP;
                                caseRecord.Alternate_Address__c = caseRecord.Alternate_Address__c+'-'+Zip; }
                        }
                        //caseRecord.Alternate_Address__c = AltAddres.Address1+' ,'+AltAddres.Address2+' ,'+AltAddres.Address3+' ,'+AltAddres.City+' ,'+AltAddres.State+'-'+AltAddres.ZIP;
                        system.debug('Amit 123 alt address is'+AltAddres.Address1);
                        system.debug('Amit 123 alt address is'+AltAddres.Address2);
                        system.debug('Amit 123 alt address is'+AltAddres.Address3);
                        system.debug('Amit 123 alt address is'+AltAddres.City);
                        system.debug('Amit 123 alt address is'+AltAddres.State);
                        system.debug('Amit 123 alt address is'+AltAddres.ZIP);
                    }
                    }
                }
                system.debug('arrangement456'+arrangement);
            }
            system.debug('caseRecord.Type' +recordTypeName);
            system.debug('caseRecord.account_type__c' +caseRecord.account_type__c );
            if(caseRecord.Account_Type__c == 'Credit Card' && recordTypeName =='Credit Dispute')
            {
                caseRecord.Credit_Card_Number__c = creditCardMap.get(caseRecord.Account_Number__c);
                system.debug('16 digits '+creditCardMap.get(caseRecord.Account_Number__c));
                system.debug('16 digits '+creditCardMap.get(caseRecord.Credit_Card_Number__c));
                caseRecord.Account_type_Detail__c = null;
                //MARCH 2023
                showApplicationID = true;
                //MARCH 2023
            }
        }
        if(assignSelectedAccountInformation=='--NONE--' || assignSelectedAccountInformation=='Other' || assignSelectedAccountInformation=='More')
        {
            caseRecord.Account_Number__c='';
            caseRecord.Account_Type__c=Null;
        }      
        System.debug('assignSelectedAccount'+ selectedAccountInformation);
        
        
        //Start Change creadit dispute July Release 7/7/2017
        //caseRecord.Account_type_Detail__c = null;
        //Stop Change creadit dispute July Release 7/7/2017
        
        //Start changes for CMI 2014 Release 3 Warranty fixes 2
        if(recordTypeName !='Credit Dispute')
        {            
            //Start Change creadit dispute July Release 7/7/2017
            //caseRecord.Account_type_Detail__c = null;
            //Stop Change creadit dispute July Release 7/7/2017
            createDropdownForAcctTypeDetail('onChange');
        }
        //End changes for CMI 2014 Release 3 Warranty fixes 2
        system.debug('Record Type 112233'+recordTypeName);
        //JAN 2024 Changes start
        if(recordTypeName =='Credit Dispute')
        {           
            System.debug('Account type:'+caseRecord.Account_Type__c);
            setDisputeLOB();   
        }
        //JAN 2024 Changes END
        
       //Start changes for CMI 2016 June Release. This method fetches the related STProduct in order to redirect on Clicking Account Number. 
       stProductIdValue=findSTProduct();        
       //End changes for CMI 2016 June Release.
       
       
             
    }
    
    
    
    
    //Method used to fetch the selected Account Information and store it in Case fields for Account Number and Account Type
    //This method will be called only from the Edit pages of all Case Record Types
    public void storeSelectedAccountDetails1()
    {
        System.debug('assignSelectedAccount'+ selectedAccountInformation);
        system.debug('assignSelectedAccountInformation'+assignSelectedAccountInformation);
        system.debug('caseRecord.Assign_Select_Account__c'+caseRecord.Assign_Select_Account__c);
        //caseRecord.Assign_Select_Account__c
        //caseRecord.Account_Type_Detail__c=Null;
        showApplicationID = false;
        accTypeDetailOutput=false;
        caseRecord.AccTypeDetailRender__c=false;
        caseRecord.RenderAccountType__c=false;

        
        if(selectedAccountInformation=='Other' || caseRecord.Assign_Select_Account__c=='Other')
        {
            //caseRecord.Select_Account_Enable__c=false;
            accountType=true;
            caseRecord.RenderAccountType__c=true;
            if(caseRecord.Origin == 'TCC Research Form' && caseRecord.Type == 'Service Request' && caseRecord.Assigned_Department__c == 'Account Support Services Team'){
                caseRecord.Alternate_Address__c = '';
            }
        }
        else
        {
            accountType=false;
            caseRecord.RenderAccountType__c=false;
        }
        System.debug('renderAccountType'+renderAccountType);    
        if(assignSelectedAccountInformation=='More')
        {
            arrangement.assignIsAccountModalOpen=true;
        }
        else
        { 
            system.debug('assignSelectedAccountInformation'+assignSelectedAccountInformation);  
            //arrangement=storeAccountInformationWithKey.get(assignSelectedAccountInformation);
            arrangement=storeAccountInformationWithKey.get(caseRecord.Assign_Select_Account__c);
           
            if(arrangement!=null)            
            {
                //manoj 2023 feb changes
                //List<Default_Account_Type_Detail__mdt> AD = Default_Account_Type_Detail__mdt.getAll().values();
                Default_Account_Type_Detail__mdt[] AD = [SELECT DeveloperName, Account_Type_Detail_Value__c
                                                                 FROM Default_Account_Type_Detail__mdt];
                for(Default_Account_Type_Detail__mdt ADvalue:AD)
                {
                    if(ADvalue.DeveloperName==arrangement.accountType)
                    {
                        caseRecord.Account_Type_Detail__c=ADvalue.Account_Type_Detail_Value__c;
                        accTypeDetailOutput=true;
                        caseRecord.AccTypeDetailRender__c=true;
                        //caseRecord.Assign_Select_Account__c=assignSelectedAccountInformation;
                        //assignSelectedAccountInformation= caseRecord.Assign_Select_Account__c;
                        system.debug('inside accTypeDetailOutput');
                        //MARCH 2023
                        if(caseRecord.Account_Type_Detail__c == 'Service Finance Company, LLC' && recordTypeName == 'Client Advocacy'){
                            caseRecord.Is_this_a_Non_Truist_Counterparty__c = 'Yes';        
                        }
                        //MARCH 2023
                    }
                    
                }
                
                
                                
                CMIHelper.populateCaseRecord(arrangement,caseRecord);
                //Changes for June 2024 to pull the Alternate Address using new AlternateAddress API
                if(caseRecord.Origin == 'TCC Research Form' && caseRecord.Type == 'Service Request' && caseRecord.Assigned_Department__c == 'Account Support Services Team'){
                    caseRecord.Alternate_Address__c = '';
                    CifservicesAltAddressSchemas.AltAddressServiceReply_element response_x = CIFFinancialAccountListController.retrieveAccountAltAddress(arrangement.accountNumber, arrangement.accountType, arrangement.bankNumber);
                    system.debug('Amit 123 Alternate Addrs'+response_x.Status);
                    if(response_x.Status.StatusDesc == 'Success' && response_x.AltAddressDetail <> Null ){
                    for(CifservicesAltAddressSchemas.AltAddressDetail_element AltAddres : response_x.AltAddressDetail)
                    {   
                        if(AltAddres.Address1 != Null && AltAddres.Address1 != ''){
                            
                            caseRecord.Alternate_Address__c = AltAddres.Address1;
                            
                            if(AltAddres.Address2 != Null && AltAddres.Address2 != ''){
                                caseRecord.Alternate_Address__c = caseRecord.Alternate_Address__c+','+AltAddres.Address2;    
                            }
                            if(AltAddres.Address3 != '' && AltAddres.Address3 != Null){
                                caseRecord.Alternate_Address__c = caseRecord.Alternate_Address__c+','+AltAddres.Address3;    
                            }
                            if(AltAddres.City != '' && AltAddres.City != Null){
                                caseRecord.Alternate_Address__c = caseRecord.Alternate_Address__c+','+AltAddres.City;    
                            }
                            if(AltAddres.State != '' && AltAddres.State != Null){
                                caseRecord.Alternate_Address__c = caseRecord.Alternate_Address__c+','+AltAddres.State;    
                            }
                            if(AltAddres.ZIP != '' && AltAddres.ZIP != Null){
                                String Zip = ((AltAddres.ZIP).length() >5 ) ? (AltAddres.ZIP.substring(0,5)+'-'+(AltAddres.ZIP.substring(5,+AltAddres.ZIP.length()))) : AltAddres.ZIP;
                                caseRecord.Alternate_Address__c = caseRecord.Alternate_Address__c+'-'+Zip; }
                        }
                        //caseRecord.Alternate_Address__c = AltAddres.Address1+' ,'+AltAddres.Address2+' ,'+AltAddres.Address3+' ,'+AltAddres.City+' ,'+AltAddres.State+'-'+AltAddres.ZIP;
                        system.debug('Amit 123 alt address is'+AltAddres.Address1);
                        system.debug('Amit 123 alt address is'+AltAddres.Address2);
                        system.debug('Amit 123 alt address is'+AltAddres.Address3);
                        system.debug('Amit 123 alt address is'+AltAddres.City);
                        system.debug('Amit 123 alt address is'+AltAddres.State);
                        system.debug('Amit 123 alt address is'+AltAddres.ZIP);
                    }
                    }
                }
                system.debug('arrangement456'+arrangement);
            }
            system.debug('caseRecord.Type' +recordTypeName);
            system.debug('caseRecord.account_type__c' +caseRecord.account_type__c );
            if(caseRecord.Account_Type__c == 'Credit Card' && recordTypeName =='Credit Dispute')
            {
                caseRecord.Credit_Card_Number__c = creditCardMap.get(caseRecord.Account_Number__c);
                system.debug('16 digits '+creditCardMap.get(caseRecord.Account_Number__c));
                system.debug('16 digits '+creditCardMap.get(caseRecord.Credit_Card_Number__c));
                caseRecord.Account_type_Detail__c = null;
                //MARCH 2023
                showApplicationID = true;
                //MARCH 2023
            }
        }
        if(assignSelectedAccountInformation=='--NONE--' || assignSelectedAccountInformation=='Other' || assignSelectedAccountInformation=='More' || caseRecord.Assign_Select_Account__c=='--NONE--' || caseRecord.Assign_Select_Account__c=='Other')
        {
            caseRecord.Account_Number__c='';
            caseRecord.Account_Type__c=Null;
        }      
        System.debug('assignSelectedAccount'+ selectedAccountInformation);
        
        
        //Start Change creadit dispute July Release 7/7/2017
        //caseRecord.Account_type_Detail__c = null;
        //Stop Change creadit dispute July Release 7/7/2017
        
        //Start changes for CMI 2014 Release 3 Warranty fixes 2
        if(recordTypeName !='Credit Dispute')
        {            
            //Start Change creadit dispute July Release 7/7/2017
            //caseRecord.Account_type_Detail__c = null;
            //Stop Change creadit dispute July Release 7/7/2017
            createDropdownForAcctTypeDetail('onChange');
        }
        //End changes for CMI 2014 Release 3 Warranty fixes 2
        system.debug('Record Type 112233'+recordTypeName);
        //JAN 2024 Changes start
        if(recordTypeName =='Credit Dispute')
        {           
            System.debug('Account type:'+caseRecord.Account_Type__c);
            setDisputeLOB();   
        }
        //JAN 2024 Changes END
        
       //Start changes for CMI 2016 June Release. This method fetches the related STProduct in order to redirect on Clicking Account Number. 
       stProductIdValue=findSTProduct();        
       //End changes for CMI 2016 June Release.
       
      
             
    }
    
    //------------------------------------------- June 2022 reset all the account details on Account#/Account type not provided = true -------------------->
    public void resetAccountAndAccountType(){
        if(caseRecord.Account_Account_Type_Not_Provided__c == true){
            caseRecord.Account_Type__c = Null;
            caseRecord.Account_Type_Detail__c = Null;
            caseRecord.Account_Number__c = Null;
            selectedAccountInformation = '--None--';
            caseRecord.Assign_Select_Account__c='--None--';
        }
    }
    
    //Start changes for CMI 2014 Release 3 Warranty fixes 2
    //If an account type of Credit Card has been selected from the Select account dropdown, a select list should be displayed for Account type detail
    private void createDropdownForAcctTypeDetail(String scenario)
    {
        List<String> accTypeDetailValues = new List<String> ();
        if(caseRecord.Account_type__c == 'Credit Card' || caseRecord.Account_type__c == 'Credit card')
        {
            acctTypeDetailField = new List<SelectOption>();
            
            if(caseRecord.Business_or_Personal__c == 'Business')
            {
                acctTypeDetailField.add(new SelectOption('','--None--'));
                if(caseRecord.Account_type_detail__c == Null || caseRecord.Account_type_detail__c == '')
                {
                    caseRecord.Account_type_detail__c = '--None--';   
                }
            }
            acctTypeDetailField.add(new SelectOption('','--None--'));
            accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Credit Card');           
        }
        else if(caseRecord.Account_type__c == 'Consumer Loan' && (recordTypeName == 'CLEAR' || recordTypeName == 'Compliance & Risk' ||  recordTypeName == 'Third Party' || recordTypeName == 'CRT' || recordTypeName == 'Client Case' || recordTypeName == 'Executive Services Case' || recordTypeName == 'Social Media Case'))
        {
            acctTypeDetailField = new List<SelectOption>();
            acctTypeDetailField.add(new SelectOption('','--None--'));
            accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Consumer Loan'); 
        }
        //Start changes for 2017 feb release
        //Added Code to fetch account type detail when account type is commercial loan
         else if(caseRecord.Account_type__c == 'Commercial Loan' && (recordTypeName == 'CLEAR' || recordTypeName == 'Compliance & Risk' ||  recordTypeName == 'Third Party' || recordTypeName == 'CRT' || recordTypeName == 'Client Case' || recordTypeName == 'Executive Services Case' || recordTypeName == 'Social Media Case'))
        {
            acctTypeDetailField = new List<SelectOption>();
            acctTypeDetailField.add(new SelectOption('','--None--'));
            accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Commercial Loan'); 
        }
        //End changes for 2017 feb release
        
        
        
        for(String value: accTypeDetailValues)
        {
            acctTypeDetailField.add(new SelectOption(value,value));
            
        }
        //If account type is selected as 'Credit Card' and business or personal is 'Personal' account type detail should be defaulted to 'Consumer Card'        
        if(scenario == 'onLoad')
            defaultAccountTypeDetailFieldOnLoad();    
        else if (scenario == 'onChange')    
            defaultAccountTypeDetailField(); 
    }
    
      
    //Public String caseOriginValuePrevCMI;
    //caseOriginValuePrevCMI = caseOriginValueCMI;
    Public String caseOriginValuePrevCMI;
    
    public void changeOriginBasedOnAccountType()
    {
        //start changes for CMI 2016 October Release                                                   
        if(caseRecord.Account_Type__c != 'Mortgage Loan' && caseRecord.Origin != 'Survey' && recordTypeName =='Client Case' && caseRecord.Origin != 'CO Management Escalation' && caseRecord.Origin != 'CCC Mgmt Escalation')
        {
                          
            caseRecord.Origin = 'CFS Phone';
                           
        }
        //Start Changes For CMI 2018 July Release B-2061
        else if(caseRecord.Account_Type__c == 'Mortgage Loan' && caseRecord.Origin != 'Survey' && caseRecord.Origin !='CCC Mgmt Escalation' && recordTypeName =='Client Case' )
        {
        //End Changes for CMI 2018 July Release B-2061
            caseRecord.Origin = 'CFS Mortgage';  
        }
        //End changes for CMI 2016 October Release          
        
    
    }
    
    //Method used to default the Account type detail field to 'Consumer Card' for Account type 'Credit card' and Business or Personal = 'Personal'
    public void defaultAccountTypeDetailField()
    {
        //Feb Changes 2017
        //Method to change the origin for CFS when account type is selected as mortgage.
        changeOriginBasedOnAccountType();
        System.debug('Inside default account type'+caseRecord.Account_type__c);
        if(assignSelectedAccountInformation=='Other' || caseRecord.Assign_Select_Account__c=='Other')
        {
            caseRecord.product_code__c='';
        }
        if(caseRecord.Account_type__c == 'Credit card' || caseRecord.Account_type__c == 'Credit Card' || (caseRecord.Account_type__c == 'Consumer Loan' || caseRecord.Account_type__c == 'Commercial Loan' && (recordTypeName == 'CLEAR' || recordTypeName == 'Compliance & Risk' || recordTypeName == 'Third Party' || recordTypeName == 'CRT' || recordTypeName == 'Client Case' || recordTypeName == 'Executive Services Case' || recordTypeName == 'Social Media Case' ||  recordTypeName == 'Client Advocacy'  || recordTypeName=='TCC Service Request')))
        {
            if(acctTypeDetailField == null)
            {
                acctTypeDetailField  = new List<SelectOption>();
            }
            List<String> accTypeDetailValues = new List<String>();
            if((caseRecord.Account_type__c == 'Credit Card' || caseRecord.Account_type__c == 'Credit Card') )
            {
                System.debug('Inside credit account type');
                acctTypeDetailField  = new List<SelectOption>();
                acctTypeDetailField.add(new SelectOption('','--None--'));
                accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Credit Card');    
            }
            //Compliance & Risk is added in the below condition for CMI 2015 fixes
            else if(caseRecord.Account_type__c == 'Consumer Loan' )
            {
                acctTypeDetailField  = new List<SelectOption>();
                if(recordTypeName == 'TCC Service Request'){
                      acctTypeDetailField.add(new SelectOption('','--None--'));
                      accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValuesforTccRequestRecord('Consumer Loan');
                }else{
                    acctTypeDetailField.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Consumer Loan'); 
                }
                
            }
            //Start changes for 2017 feb release
            //Added Code to fetch account type detail when account type is commercial loan
            else if(caseRecord.Account_type__c == 'Commercial Loan' )//Feb
            {
                acctTypeDetailField  = new List<SelectOption>();
                if(recordTypeName == 'TCC Service Request'){
                      acctTypeDetailField.add(new SelectOption('','--None--'));
                      accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValuesforTccRequestRecord('Commercial Loan');
                }else{
                    acctTypeDetailField.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Commercial Loan'); 
                } 
            }
            //End chnages for feb 2017 release
            for(String value: accTypeDetailValues)
            {
                acctTypeDetailField.add(new SelectOption(value,value));                
            }            
            
         }
         if((recordTypeName == 'Third Party' ||  recordTypeName == 'Client Advocacy' || recordTypeName=='TCC Service Request') && (caseRecord.Account_type__c == 'Private Wealth Mgmt' ||  caseRecord.Account_Type__c == 'Treasury & Payment Solutions' || caseRecord.Account_Type__c == 'Affiliate/Subsidiary' || caseRecord.Account_Type__c == 'Trust Account (Fiduciary)' || caseRecord.Account_Type__c == 'Corporate and Institutional Group (CIG)'|| caseRecord.Account_Type__c == 'Debit Card' || caseRecord.Account_Type__c == 'Deposit'|| caseRecord.Account_Type__c == 'Merchant Services' || caseRecord.Account_Type__c == 'Mortgage Loan' || caseRecord.Account_Type__c == 'Wholesale Other'))
         {
             if(acctTypeDetailField == null )
            {
                acctTypeDetailField  = new List<SelectOption>();
            }
            acctTypeDetailField.clear();
            List<String> accTypeDetailValues = new List<String>();
             if(caseRecord.Account_type__c == 'Private Wealth Mgmt')               
             {
                 acctTypeDetailField.add(new SelectOption('','--None--'));
                 accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Private Wealth Mgmt'); 
             }
             else if(caseRecord.Account_type__c == 'Wholesale Other')
             {
                 acctTypeDetailField.add(new SelectOption('','--None--'));
                 accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Wholesale Other'); 
             }
             else if(caseRecord.Account_type__c == 'Treasury & Payment Solutions')
             {
                 acctTypeDetailField.add(new SelectOption('','--None--'));
                 accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Treasury & Payment Solutions'); 
             }
             //Start-- Below code is added for JAN22 Release
                else if(caseRecord.Account_type__c == 'Affiliate/Subsidiary' )                
                {
                    acctTypeDetailField.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Affiliate/Subsidiary');    
                }
                else if(caseRecord.Account_type__c == 'Trust Account (Fiduciary)' )                
                {
                    acctTypeDetailField.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Trust Account (Fiduciary)');     
                }
                else if(caseRecord.Account_type__c == 'Corporate and Institutional Group (CIG)' )                
                {
                    acctTypeDetailField.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Corporate and Institutional Group (CIG)');     
                }
                //manoj added for CMI 2023 M02
                else if(caseRecord.Account_type__c == 'Debit Card' )                
                {
                    acctTypeDetailField.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Debit Card');     
                }
                else if(caseRecord.Account_type__c == 'Deposit' )               
                {
                    if(recordTypeName == 'TCC Service Request'){
                          acctTypeDetailField.add(new SelectOption('','--None--'));
                          accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValuesforTccRequestRecord('Deposit');
                    }else{
                        acctTypeDetailField.add(new SelectOption('','--None--'));
                        accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Deposit'); 
                    }
                        
                }
                else if(caseRecord.Account_type__c == 'Merchant Services' )                
                {
                    acctTypeDetailField.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Merchant Services');     
                }
                else if(caseRecord.Account_type__c == 'Mortgage Loan' )                
                {
                    acctTypeDetailField.add(new SelectOption('','--None--'));
                    accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Mortgage Loan');     
                }
                //manoj added for CMI 2023 M02
                
                //End-- Below code is added for JAN22 Release
             for(String value: accTypeDetailValues)
             {
                acctTypeDetailField.add(new SelectOption(value,value));                
             }
             
         }         
         // Commented below Code for March'22 Release
         // uncommented code to populate account type detail
         //Added isBlank check as part of US1791533(M02 2026)
         if((caseRecord.Account_type__c == 'Credit card' || caseRecord.Account_type__c == 'Credit card') && caseRecord.Business_or_Personal__c == 'Personal' )
         {
             system.debug('On line 950');
            caseRecord.Account_Type_Detail__c = 'Consumer Card';
         } 
         //Start Changes for CMI April 2018 Release
         //Added isBlank check as part of US1791533(M02 2026)
         if((caseRecord.Account_type__c == 'Credit card' || caseRecord.Account_type__c == 'Credit Card') && caseRecord.Business_or_Personal__c == 'Business')
         {
             
            caseRecord.Account_Type_Detail__c = 'Business Credit Card';
         }
         //End Changes for CMI April 2018 Release
         //end uncommented code to populate account type detail
         
         /*if(caseRecord.Account_type__c == 'Trust Account')
         {             
            caseRecord.Account_Type_Detail__c ='Personal Trust';
         }*/
         
         if(assignArrangement!=null && assignArrangement.accountType!=null)
        {
         system.debug('assignArrangement.accountType'+assignArrangement.accountType);
         system.debug('caseRecord.Account_type__c'+caseRecord.Account_type__c);
         if(caseRecord.Account_type__c == 'Consumer Loan' && assignArrangement.accountType=='PSLA')
         {
             caseRecord.Account_Type_Detail__c = 'Student Loan - AES Private';
         }
         
         else if(caseRecord.Account_type__c == 'Consumer Loan' && assignArrangement.accountType=='FSLA')
         {
             caseRecord.Account_Type_Detail__c = 'Student Loan - AES Federal';
         } 
         else if(caseRecord.Account_type__c == 'Consumer Loan' && assignArrangement.accountType.contains('GLS'))
         {
             
             caseRecord.Account_Type_Detail__c = 'Student Loan - Great Lakes Federal';
         } 
         else if(caseRecord.Account_type__c == 'Consumer Loan' && assignArrangement.accountType.contains('XSL'))
         {
                          caseRecord.Account_Type_Detail__c = 'Student Loan - Xerox/ACS Federal';
         } 
         else if(caseRecord.Account_type__c == 'Consumer Loan' && assignArrangement.accountType.contains('NNT'))
         {
                             system.debug('Inside here');
                          caseRecord.Account_Type_Detail__c='Student Loan - Nelnet Federal';
         }
         //Start changes for LD1 POSl
         else if(caseRecord.Account_type__c == 'Consumer Loan' && assignArrangement.accountType.contains('POSL'))
         {                             
             caseRecord.Account_Type_Detail__c='Installment Loan';
         }
         //End changes for LD1 POSl
          //Start changes for AML 2017.6 Release
          // Commented below code for July 2021 Release as they want to remove GreenSky Loan value from Account Type Detail dropdown.
        /* if((caseRecord.Account_type__c == 'Credit card' || caseRecord.Account_type__c == 'Credit Card') && assignArrangement.accountType.contains('GSK'))
         {
             caseRecord.Account_Type_Detail__c = 'GreenSky Loan';
         }*/
         //End changes for AML 2017.6 Release
         
         
      
         
         }
         
         
         
         
         //Start changes for CMI 2015 fixes      
         nullifyAccountTypeDetail();
         //End changes for CMI 2015 fixes  
         
       /*if((arrangement!=Null) && (arrangement.accountType=='CLA' || arrangement.accountType=='CLN' || arrangement.accountType=='CRD' || arrangement.accountType=='FDM' || arrangement.accountType=='FDV' || arrangement.accountType=='MAC' || arrangement.accountType=='TRS' || arrangement.accountType=='TSM' || arrangement.accountType=='TSV' || arrangement.accountType=='VIS' || assignSelectedAccountInformation=='Other'))
       {
           inputOrOutput=false;
       }*/
         if((assignSelectedAccountInformation=='Other' || caseRecord.BypassSearchProcess__c || caseRecord.Assign_Select_Account__c=='Other') && recordTypeName == 'Client Advocacy')
         {
             if(caseRecord.Account_type__c == 'Debit Card')
             {
                 caseRecord.Account_Type_Detail__c = 'Debit Card';
             }
             if(caseRecord.Account_type__c == 'Mortgage Loan')
             {
                 caseRecord.Account_Type_Detail__c = 'Mortgage Loan';
             }
             if(caseRecord.Account_type__c == 'Deposit')
             {
                 caseRecord.Account_Type_Detail__c = 'Checking';
             }
             if(caseRecord.Account_type__c == 'Merchant Services')
             {
                 caseRecord.Account_Type_Detail__c = 'Truist Merchant Services';
             }
         }
         
         system.debug('acctTypeDetailField for consumer loan '+acctTypeDetailField);     
    }  
    //End changes for CMI 2014 Release 3 Warranty fixes 2
    
    //Below method is added for CMI 2016 April release
    //When the page is loaded, the account type detail field is populated based on the value of account type
    public void defaultAccountTypeDetailFieldOnLoad()
    {    
        if(caseRecord.Account_type__c == 'Credit card' || caseRecord.Account_type__c == 'Credit Card' || (caseRecord.Account_type__c == 'Consumer Loan' && (recordTypeName == 'CLEAR' || recordTypeName == 'Compliance & Risk' || recordTypeName == 'Third Party' || recordTypeName == 'CRT' || recordTypeName == 'Client Case' || recordTypeName == 'Executive Services Case' || recordTypeName == 'Social Media Case')))
        {
            if(acctTypeDetailField == null)
            {
                acctTypeDetailField  = new List<SelectOption>();
            }
            List<String> accTypeDetailValues = new List<String>();
            if((caseRecord.Account_type__c == 'Credit card' || caseRecord.Account_type__c == 'Credit card') )
            {
                acctTypeDetailField  = new List<SelectOption>();
                //acctTypeDetailField.add(new SelectOption('','--None--'));
                accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Credit Card');    
            }
            //Compliance & Risk is added in the below condition for CMI 2015 fixes
            else if(caseRecord.Account_type__c == 'Consumer Loan' )
            {
                acctTypeDetailField  = new List<SelectOption>();
                //acctTypeDetailField.add(new SelectOption('','--None--'));
                accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Consumer Loan'); 
            }
            boolean valueAdded = false;
            for(String value: accTypeDetailValues)
            {
                acctTypeDetailField.add(new SelectOption(value,value));
                if(caseRecord.Account_type_detail__c == value)
                {
                    valueAdded = true;
                }
            }
            //If the account type detail value on the case has not been fetched from the custom setting
            //The value has been made obsolete, so the value should be added as a select option so that it is not lost
            if(!valueAdded && caseRecord.Account_type_detail__c != null && caseRecord.Account_type_detail__c != '')
            {
                acctTypeDetailField.add(new SelectOption(caseRecord.Account_type_detail__c,caseRecord.Account_type_detail__c));
            }
            
         }
         if(recordTypeName == 'Third Party' && (caseRecord.Account_type__c == 'Private Wealth Mgmt' || caseRecord.Account_type__c == 'Wholesale Other'))
         {
             if(acctTypeDetailField == null )
            {
                acctTypeDetailField  = new List<SelectOption>();
            }
            acctTypeDetailField.clear();
            List<String> accTypeDetailValues = new List<String>();
             if(caseRecord.Account_type__c == 'Private Wealth Mgmt')               
             {
                accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Private Wealth Mgmt'); 
             }
             else if(caseRecord.Account_type__c == 'Wholesale Other')
             {
                accTypeDetailValues = CMIHelper.fetchAccountTypeDetailValues('Wholesale Other'); 
             }
             boolean valueAdded = false;
             for(String value: accTypeDetailValues)
             {
                acctTypeDetailField.add(new SelectOption(value,value));
                if(caseRecord.Account_type_detail__c == value)
                {
                    valueAdded = true;
                }
             }             
             
             if(!valueAdded && caseRecord.Account_type_detail__c != null && caseRecord.Account_type_detail__c != '')
             {
                acctTypeDetailField.add(new SelectOption(caseRecord.Account_type_detail__c,caseRecord.Account_type_detail__c));
             }
         }         
         // UnCommented below Code for April'22 Release - INC Fix
         //Added isBlank check as part of US1791533(M02 2026)
         if((caseRecord.Account_type__c == 'Credit card' || caseRecord.Account_type__c == 'Credit Card') && caseRecord.Business_or_Personal__c == 'Personal' && (caseRecord.Account_Type_Detail__c == '--None--')  && caseRecord.Account_type__c != null )
         {
             system.debug('On line 1073');
            caseRecord.Account_Type_Detail__c = 'Consumer Card';
         }
         //Start Changes for CMI April 2018 Release
         //Added isBlank check as part of US1791533(M02 2026)
         if((caseRecord.Account_type__c == 'Credit card' || caseRecord.Account_type__c == 'Credit Card') && caseRecord.Business_or_Personal__c == 'Business' && (caseRecord.Account_Type_Detail__c == '--None--')  && caseRecord.Account_type__c != null)
         {
             
            caseRecord.Account_Type_Detail__c = 'Business Credit Card';
         }
         //End Changes fopr CMI April 2018 Release
         
         //Start changes for CMI 2015 fixes      
         nullifyAccountTypeDetail();
         //End changes for CMI 2015 fixes   
         
       /*if((arrangement!=Null) && (arrangement.accountType=='CLA' || arrangement.accountType=='CLN' || arrangement.accountType=='CRD' || arrangement.accountType=='FDM' || arrangement.accountType=='FDV' || arrangement.accountType=='MAC' || arrangement.accountType=='TRS' || arrangement.accountType=='TSM' || arrangement.accountType=='TSV' || arrangement.accountType=='VIS' || assignSelectedAccountInformation=='Other'))
       {
           inputOrOutput=false;
       } */   
    }
    
    //Start changes for CMI 2015 fixes      
    public void nullifyAccountTypeDetail()
    {
         if(caseRecord.Account_type__c == 'Debit card' && recordTypeName == 'CLEAR')
         {
            caseRecord.Account_Type_Detail__c = null;        
         }
        /*else if(caseRecord.Account_type__c == 'Credit Card' && recordTypeName == 'Client Advocacy')
         {
            caseRecord.Account_Type_Detail__c = null;        
         }*/
         else if((caseRecord.Account_type__c != 'Credit card' && caseRecord.Account_type__c != 'Private Wealth Mgmt' && caseRecord.Account_type__c != 'Consumer Loan' && caseRecord.Account_type__c != 'Commercial Loan')  && (recordTypeName == 'Client Case'))
         {
            caseRecord.Account_Type_Detail__c = null;        
         }
         else if(caseRecord.Account_type__c != 'Credit card' && caseRecord.Account_type__c != 'Consumer Loan' && caseRecord.Account_type__c != 'Commercial Loan' && recordTypeName == 'CRT')
         {
            caseRecord.Account_Type_Detail__c = null;        
         }
         else if((caseRecord.Account_type__c != 'Credit card' && caseRecord.Account_type__c != 'Private Wealth Mgmt'  && caseRecord.Account_type__c != 'Consumer Loan'  )&& (recordTypeName == 'Compliance & Risk'))
         {
            caseRecord.Account_Type_Detail__c = null;        
         }
         else if((caseRecord.Account_type__c != 'Credit card' && caseRecord.Account_type__c != 'Private Wealth Mgmt' && caseRecord.Account_type__c != 'Consumer Loan' && caseRecord.Account_type__c != 'Commercial Loan' && caseRecord.Account_type__c != 'Wholesale Other' && caseRecord.Account_type__c != 'Treasury & Payment Solutions')&& (recordTypeName == 'Social Media Case' || recordTypeName == 'Executive Services Case' ))
         {
            caseRecord.Account_Type_Detail__c = null;        
         }
         else if((caseRecord.Account_type__c != 'Credit card' && caseRecord.Account_type__c != 'Private Wealth Mgmt'  && caseRecord.Account_type__c != 'Consumer Loan' && caseRecord.Account_type__c != 'Wholesale Other' && caseRecord.Account_type__c != 'Commercial Loan')&& (recordTypeName == 'Third Party'))
         {
            caseRecord.Account_Type_Detail__c = null;        
         }
    }
    //End changes for CMI 2015 fixes          

    
    
    //This method is used to clear the Client related fields related to the Client Information Section
    public void clearClientInformationFields()
    {
        //Case type and record type name are checked in the if condition for CMI 2014.1 break/fixes
        //This is because for Social Media Tracking Only type cases, Search and Create functionality is not needed
        if((caseRecord.Is_This_a_Client__c=='Yes' || caseRecord.Is_This_a_Client__c=='No') && ((recordTypeName=='Social Media Case' && caseRecord.Type!='Tracking Only') || (recordTypeName!='Social Media Case')))                
        {
            System.debug('Check if its inside this loop');
            caseRecord.Client_Name__c=Null;
            caseRecord.CIN__c=Null;
            caseRecord.CIF__c=Null;
            caseRecord.Business_or_Personal__c=Null;
            caseRecord.Account_Number__c = '';
            isComingAfterClientCreation=false;
            caseRecord.HH_Info__c='';
            caseRecord.Client_Servicing_Code__c='';
            caseRecord.Client_Segmentation_Code__c='';
            caseRecord.Is_This_An_Authorized_Third_Party__c = Null;
            // Start changes for CMI 2014 Release 2
            if(arrangement!=null)
            {
                arrangement.byPassSearchProcess=false;
            }
            //to make bypasssearch process = true for Is this a client = 'No'
            if((recordTypeName=='Client Advocacy' || recordTypeName == 'CLEAR') && caseRecord.Is_This_a_Client__c=='No'){
                caseRecord.BypassSearchProcess__c=True; 
                nullifyFieldsForBypassingSearchProcess();
            }else {
                caseRecord.BypassSearchProcess__c=false;    
            }
            caseRecord.Is_This_A_Private_Wealth_Client__c=Null;
            caseRecord.Reason_for_Overriding_Search_Process__c=Null;
            caseRecord.Contact_Name__c='';
            caseRecord.Alternate_Phone_Number__c='';
            caseRecord.Alternate_Address__c='';
            caseRecord.Alternate_Email__c='';
            caseRecord.LOB_Relationship__c='';
            caseRecord.Officers_Employee_ID__c='';
            caseRecord.Client_Contact_Number__c='';
            caseRecord.Best_Time_To_Call__c=Null;
            caseRecord.Contact_Address__c='';
            //caseRecord.Client_Email__c='';
            caseRecord.Client_Follow_Up_Needed__c=Null;
            caseRecord.Contact_Method__c=Null;
            // End changes for CMI 2014 Release 2
            
        }
        
        if(recordTypeName!='Mortgage Helpline')
        {
            caseRecord.Account_Type__c = Null;
            assignSelectedAccountInformation=Null;
            caseRecord.Assign_Select_Account__c=Null;
        }
        //start changes for CMI 2014.1 break/fixes
        //this else condition is added in order to default the value of account type to mortgage loan
        //when the value of is this a client is changed for Mortgage Helpline record type
        else 
        {
            caseRecord.Account_Type__c = 'Mortgage Loan';
            assignSelectedAccountInformation=Null;
            caseRecord.Assign_Select_Account__c=Null;
        }
        //end changes for CMI 2014.1 break/fixes
        
        //start changes for CMI 2016 October release 
         if(caseRecord.Is_This_a_Client__c=='No') 
         {
            caseRecord.Functional_Area__c=''; 
         }       
        //end changes for CMI 2016 October release 
        
        
        // START Credit Dispute Release 1: Nullify credit dispute fields.
        
        clearCDClientInformationFields();    
              
        // END Credit Dispute Release 1
    }
    
    public void nullifyFieldsForIsThisAClientChangesRR() {
        system.debug('Start nullifyFieldsForIsThisAClientChangesRR---->');
        
        if (caseRecord.Type == 'Complaint' && caseRecord.Is_This_a_Client__c == 'Yes') {
            caseRecord.Contact_Name__c = '';
        } else if (caseRecord.Type == 'Complaint' && caseRecord.Is_This_a_Client__c == 'No') {
            caseRecord.Account_Number__c = '';
            caseRecord.Functional_Area__c = null;
        }


        caseRecord.CIN__c = '';
        caseRecord.CIF__c = '';
        caseRecord.HH_Info__c = '';
        caseRecord.Client_Servicing_Code__c = '';
        caseRecord.Client_Segmentation_Code__c = '';
        caseRecord.Business_or_Personal__c = null;
        caseRecord.Client_Name__c = '';
        if(recordTypeName=='Client Advocacy' && caseRecord.Is_This_a_Client__c=='No'){
            caseRecord.BypassSearchProcess__c = true;
            nullifyFieldsForBypassingSearchProcess();
        }else{
            caseRecord.BypassSearchProcess__c = false;    
        }
        caseRecord.Is_This_A_Private_Wealth_Client__c = Null;
        caseRecord.Reason_for_Overriding_Search_Process__c = Null;
        caseRecord.Contact_Name__c = '';
        caseRecord.Alternate_Phone_Number__c = '';
        caseRecord.Alternate_Address__c = '';
        caseRecord.Alternate_Email__c = '';
        caseRecord.LOB_Relationship__c = '';
        caseRecord.Officers_Employee_ID__c = '';
        caseRecord.Client_Contact_Number__c = '';
        caseRecord.Best_Time_To_Call__c = Null;
        caseRecord.Contact_Address__c = '';
        caseRecord.Client_Email__c = '';
        caseRecord.Client_Follow_Up_Needed__c = Null;
        caseRecord.Contact_Method__c = Null;


        system.debug('End nullifyFieldsForIsThisAClientChangesRR---->');
    }
    
    // START Credit Dispute Release 1: Nullify credit dispute fields.     
    private void clearCDClientInformationFields()
    {
        if((caseRecord.Is_This_a_Client__c=='Yes' || caseRecord.Is_This_a_Client__c=='No') && (recordTypeName == 'Credit Dispute'))
        {
            System.debug('INSIDE Credit Dispute2 >>' + recordTypeName );
            caseRecord.First_Name__c ='';
            caseRecord.Last_Name__c ='';
            caseRecord.TIN__c ='';
            caseRecord.Street_Address__c ='';
            caseRecord.City__c ='';
            caseRecord.State__c =null;
            caseRecord.Zip__c =''; 
            caseRecord.CIN__c ='';
            caseRecord.Client_Name__c=Null;
            caseRecord.CIN__c=Null;
            caseRecord.Business_or_Personal__c=Null;
            caseRecord.Account_Number__c = '';
            caseRecord.Account_Type__c = Null;
            caseRecord.Account_Account_Type_Not_Provided__c = false;
        }
        
    }
    // END Credit Dispute Release 1
            
    //Start changes for for CMI 2014 Release 2
    //This method is called from new and edit pages to get the Officer's EmployeeId from the contact record
    public void populateContactRelatedFields()
    {
        if(caseRecord.Officer_Search__c!=Null)
        {
            //start TeamMatePackage May 2022
            //Contact c= [Select Employee_Id__c FROM Contact WHERE Id=: caseRecord.Officer_Search__c];
            //caseRecord.Officers_Employee_ID__c=c.Employee_Id__c;
            Contact c= [Select Truist_Employee_ID__c FROM Contact WHERE Id=: caseRecord.Officer_Search__c];
            caseRecord.Officers_Employee_ID__c=c.Truist_Employee_ID__c;
         //end TeamMatePackage May 2022

        }
    } 
    //End changes for for CMI 2014 Release 2 
    
    // Start Changes for CMI Release 2
    // This method is called from the new and edit pages when checkbox value for bypassing search is changed.
    public void nullifyFieldsForBypassingSearchProcess()
    {
        system.debug('Action Called PS');
        system.debug('Action Called PS' + caseRecord.BypassSearchProcess__c); // NOPMD - ApexDangerousMethods
        if(caseRecord.BypassSearchProcess__c)
        {
            caseRecord.Client_Name__c='';
            //September 2022
            caseRecord.Officer_Email__c = '';
            caseRecord.Officer_Number__c = '';
            caseRecord.Officer_User_ID__c ='';
            caseRecord.Officer_Search__c = null;
            caseRecord.Segment_Code__c = '';
            caseRecord.Segment_Description__c ='';
            //Added for M10 2024 US1371042
            caseRecord.Product_Code__c='';
            caseRecord.Product_Description__c='';
            //Added for M10 2024 US1371042 
            caseRecord.Program_Code__c ='';
            caseRecord.Program_Description__c ='';
            caseRecord.Is_This_A_Premier_Client__c = Null;
            caseRecord.Is_This_A_Private_Wealth_Client__c = Null;
            caseRecord.Account_Type__c = Null;
            caseRecord.Account_Number__c = Null;
            //September 2022 
            //MARCH 2023
            caseRecord.Is_this_a_Non_Truist_Counterparty__c = Null;
            //MARCH 2023
        }
        else
        {
            if(arrangement!=null)
            {
                //Value of the below property is set to false as the checkbox should disappear on unchecking it
                arrangement.byPassSearchProcess=false;
                
                //Value of the below property is set to true as an indicator to retain the value of account number and type
                arrangement.retainValueOfAccNumAndType=true;
            }
        }
        
        //Added condition for cmi realease 2015 Iteration 2
        caseRecord.Client_Follow_Up_Needed__c= null;
        caseRecord.Contact_Method__c=null;
        caseRecord.Alternate_Phone_Number__c = '';
        caseRecord.Alternate_Address__c = '';
        caseRecord.Alternate_Email__c = '';
        caseRecord.Business_or_Personal__c='';            
        caseRecord.HH_Info__c='';
        caseRecord.Client_Servicing_Code__c='';
        caseRecord.Client_Segmentation_Code__c='';
        caseRecord.Client_Contact_Number__c = ''; 
        caseRecord.Best_Time_To_Call__c = null;
        caseRecord.Contact_Address__c = '';
        //caseRecord.Client_Email__c ='';
        caseRecord.LOB_Relationship__c='';
        caseRecord.Reason_for_Overriding_Search_Process__c = ''; 
        if (caseRecord.Origin != 'Standalone Research' && caseRecord.Escalation_Case_Type__c != 'Research Request' && caseRecord.Origin != 'CMITruistBankStandalone'  && caseRecord.Origin != 'CMIUnifiedDesktopStandalone' && caseRecord.Origin != 'CMITruistBankClientCentral'){
            caseRecord.Is_This_An_Authorized_Third_Party__c ='';           
        }
        
        if (caseRecord.Origin == 'Standalone Research' && caseRecord.Escalation_Case_Type__c == 'Research Request'){
            caseRecord.Reason_for_Overriding_Search_Process__c = 'Client Not in CIS/CIF';
        }   
        
        caseRecord.Account_for_open_cases__c = null;
        //May 2021 Release
        caseRecord.CIN__c ='';
        caseRecord.CIF__c ='';
        //caseRecord.Reason_for_Overriding_Search_Process__c = '';
        //if(caseRecord.Origin == 'Standalone Research'){
            //caseRecord.Client_Indicator__c = '';    
        //}
        
        // START Credit Dispute Release 1: Nullify credit dispute fields. 
        if(recordTypeName == 'Credit Dispute')
        {
             System.debug('INSIDE Credit Dispute >>' + recordTypeName );
             caseRecord.First_Name__c ='';
             caseRecord.Account_Account_Type_Not_Provided__c = false;
             caseRecord.Last_Name__c ='';
             caseRecord.TIN__c ='';
             caseRecord.Street_Address__c ='';
             caseRecord.City__c ='';
             caseRecord.State__c =null;
             caseRecord.Zip__c =''; 
             caseRecord.Account_Type__c =null; 
             caseRecord.Account_Number__c ='';
             caseRecord.CIN__c =''; 
             infoMessage = '';
            //MARCH 2023
             caseRecord.Application_ID__c = '';
            caseRecord.CEO_Chairman_line_indicator__c = false;
            //MARCH 2023
        }
        // END Credit Dispute Release 1 
         
        system.debug('Action ended PS' + caseRecord.BypassSearchProcess__c); // NOPMD - ApexDangerousMethods    
                
    }
    
    
    
    //Start changes for CMI 2014 Release 3 
    //The below methods are used to open and close the CRS search window
    public void displayCRSSearchWindow()
    {
        system.debug('inside command link action method ');
        openCRSSearch = true;   
    }
    
    public void hideCRSSearchWindow()
    {
        system.debug('inside command link action method ');
        openCRSSearch = false;   
    } 
    

    public static void selectAccountRequired(String searchBy)
    {
        
        System.debug('makeRequired'+makeRequired);
        if(searchBy=='AccountNumber')
        {
            makeRequired=true;
            makeNotRequired=false;
        }
        else
        {
            makeRequired=false;
            makeNotRequired=true;
        }
           

    }
    
    //action method for Verify WHL client
    public void searchWHLClient()
    {
        WHLSearchClient_Controller searchCRS  = new  WHLSearchClient_Controller();
        searchCRS.assignSearchBy = 'CRSNum';
        System.debug('crs number in cmi client mgmt '+caseRecord.CRS_Number__c);
        searchCRS.assignCRS = caseRecord.CRS_Number__c;
        verifyClientResult = VerifyClientHelper.invokeCRSSearch(searchCRS,caseRecord);        
    }  
            
    //action method for Verify CIS client
    public void verifyCISClient()
    {
        
        verifyClientHelperInstance = new VerifyClientHelper();
        infoMessage=verifyClientHelperInstance.verifyClientinCIS(caseRecord);
        
        if(infoMessage == 'this is a joint account')
        {
            //searchResultsForJointAccount = verifyClientHelperInstance.assignSearchResultsForJointAccount;
            //system.debug('all results '+searchResultsForJointAccount);
            /*for(CPRSearchClient_Controller.CISSearchResult res :searchResultsForJointAccount)
            {
                system.debug('city '+res.City); 

            }*/
            openListOfAccounts = true;
            infoMessage = '';
            return;            
        }
       
                
        if(verifyClientHelperInstance.arrangements != Null)
        {
            accountDetails=verifyClientHelperInstance.arrangements;
        }
        
        CMICISAccountTypes__c cisAccountType=CMICISAccountTypes__c.getValues(caseRecord.Account_Type__c);
        if (cisAccountType != Null)
        {        
            assignSelectedAccountInformation=caseRecord.Account_Number__c+' - '+cisaccountType.CISAccountType__c;
        }
        system.debug(' Verify CIS CLient account Details- Checkpoint 3 ----->'+accountDetails);
        system.debug(' Verify CIS CLient default value in Select Account Dropdown- Checkpoint 4 ----->'+assignSelectedAccountInformation);
        system.debug('End VerifyCISClient method ----->');
    }
    
    //this is the action method on selection from a list of joint accounts
    public void selectPartyAndAssignValues()
    {
        verifyClientHelperInstance.selectPartyAndAssignVaues(caseRecord,string.valueOf(System.currentPagereference().getParameters().get('Selected')));
        openListOfAccounts = false;
    }
           
    //End changes for CMI 2014 Release 3
    
    //Start changes for CMI 2015 Iteration 2
    //This is an action method invoked on changing the Litigation/Arbitration field on the ES and CRT edit layouts
    public void nullifyValuesOnLitigationChange()
    {
        //If litigation is changed to No, the legal reference field is nullified
        if(caseRecord.Litigation__c != 'Yes')
        {
            caseRecord.Legal_Reference__c = '';
            
            if(caseRecord.Compliance_override_reason__C == 'Litigation/Arbitration')
            {
                caseRecord.Compliance_override_reason__C = null;
            }
            
            if(caseRecord.Compliance_override_comments__C == 'Litigation/Arbitration')
            {
                caseRecord.Compliance_override_comments__C = '';
            }  
        }        
    }    
    //End changes for CMI 2015 Iteration 2
    
    //Start changes for Feb 2016 Monthly release
    //This is the action method called when the value of exempt from CAO reporting checkbox is changed
    
    //End changes for Feb 2016 Monthly release
    
    //Start changes for CMI 2016 April Release.The below method is referred in all New and Edit VF pages to redirect related Account of a case on clicking Client Name
    public PageReference redirectToAccount()
    {               
        if(caseRecord.Account_For_Open_Cases__c!=null)
        {
            PageReference pf = new PageReference('/' + caseRecord.Account_For_Open_Cases__c);
            pf.setRedirect(true);
            return pf;
        }
        else if(caseRecord.Account_For_Closed_Cases__c!=null)
        {
            PageReference pf = new PageReference('/' + caseRecord.Account_For_Closed_Cases__c);
            pf.setRedirect(true);
            return pf;
        }
        return null;
    }    
    //End changes for CMI 2016 April Release
    //MARCH 2023
    public PageReference redirectToAlert()
    {               
        if(caseRecord.Alerts_Number__c!=null)
        {
            PageReference pf = new PageReference('/' + caseRecord.Alerts_Number__c);
            pf.setRedirect(true);
            return pf;
        }
        return null;
    }
    
    
    public void counterPartyvalueChange(){
        if(caseRecord.Account_Type_Detail__c == 'Service Finance Company, LLC' || caseRecord.Origin == 'CMIServiceFinanceStandalone'){
            caseRecord.Is_this_a_Non_Truist_Counterparty__c = 'Yes';
            if(caseRecord.Counter_Party__c != Null && caseRecord.Counter_Party__c != ''){
                //list<String> counterpartyList = new List<String>{'111-SFX','113-SFY','114-ATE','520-STB','521-STB2','522-STB3','523-TRU','524-TRU3','525-TRB','550-TRB','550-TFH'};
                list<String> counterpartyList = new List<String>{'SFX','SFY','ATE','STB','STB2','STB3','TRU','TRU3','TRB','TFH','SFC','SFH','TFC','NR SFX','STB-In','STB-Out','NR STB','NR STB-In','SFY-In','SFY-Out','NRSFY','NR SFY-In','NR STB2','STB3-In','STB3-Out','NR STB3','NR STB3-In','TRU-In','TRU-Out','NR TRU','NR TRU-In','ATE-In','ATE-Out','NR ATE','NR ATE-In','TRU3-In','TRU3-Out','NR TRU3','NR TRU3-In','TRB-In','TRB-Out','NR TRB-In','NRTRB','NR TRB','TFC-In','TFC-Out','NR TFC','NR TFC-In','TFH-In','TFH-Out','NR TFH','NR TFH-In'};
                    //June 2023 changes end
                    for(string counterPrty : counterpartyList){
                        //June 2023 changes start
                        if(caseRecord.Counter_Party__c.toUpperCase() == counterPrty){
                            //if(caseRecord.Counter_Party__c == counterPrty){
                            //June 2023 changes End
                            caseRecord.Is_this_a_Non_Truist_Counterparty__c = 'No';    
                        }    
                    }
            }
            
        }else{
            caseRecord.Is_this_a_Non_Truist_Counterparty__c = null;    
        }
        //June 2023 changes start
        
    }
    //MARCH 2023
    
    //Start changes for CMI 2016 June Release.This method fetches the related STProduct in order to redirect on Clicking Account Number.
    private Id findSTProduct()
    {
        String accountNumberAndType=caseRecord.Account_Number__c+'-'+caseRecord.Account_Type__c;        
        List<STProduct__c> fetchSTProducts=[select STProductUniqueKey__c from STProduct__c where STProductUniqueKey__c=:accountNumberAndType];        
        if(fetchSTProducts!=null && fetchSTProducts.size()!=0)
        {            
            return fetchSTProducts[0].id;            
        }
        return null;
    }
    
    //The below method is an action method which is called on clicking AccountNumber link in the Internal pages to redirect corresponding ST Product.
     public PageReference redirectToSTProduct()
    {                           
        PageReference pf;
        if(recordTypeName != 'Credit Dispute')
        {
             pf = new PageReference('/apex/STProductDetail?id=' + stProductIdValue); 
        }
        else
        {
            pf = new PageReference('/apex/STProductDetailCD?id=' + stProductIdValue); 
        }                          
        pf.getParameters().put('CIN',caseRecord.CIN__c);
        //Start Changes for CIF Interim Search M11 2020
        pf.getParameters().put('CIF',caseRecord.CIF__c);
        //End Changes for CIF Interim Search M11 2020
        pf.setRedirect(true);
        return pf;                
    }
    //End changes for CMI 2016 June Release.
    
}