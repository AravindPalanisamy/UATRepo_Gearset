public class ZenDesk_Integration {
    
    public class wrapperData{
        public string CaseID;
        public string body;
        public string priority;
        public string subject;
        public string name;
        public string email;
    }
    
    
    public static void createTicket(wrapperData wrapper){
        string header = System.Label.Zendesk_UserName+'/token:'+System.Label.Zendesk_ApiToken;
        //string header = 'aravindpalani2019@gmail.com/token:FVqDSxZMYmjcuDpsw13YmzHiJK840HkAXKuIuRYV';
        
        System.debug(header);
        blob  headervalue = blob.valueOf(header);
        
        String requestBody=		'{'+
		'    "ticket": {'+
		'        "comment": {'+
		'            "body": "'+wrapper.body+'"'+
		'        },'+
		'        "priority": "'+wrapper.priority+'",'+
		'        "subject": "'+wrapper.Subject+'",'+
		'        "requester": {'+
		'            "locale_id": 9,'+
		'            "name": "'+wrapper.name+'",'+
		'            "email": "'+wrapper.email+'"'+
		'        }'+
		'    }'+
		'}';
        
        HttpRequest req=new HttpRequest();
        req.setEndpoint('https://blackintegration.zendesk.com/api/v2/tickets');
        req.setMethod('POST');
        req.setHeader('Content-type','application/json');
        req.setHeader('Accept','application/json');
        req.setHeader('Authorization','Basic '+ EncodingUtil.base64Encode(headervalue));
        
        System.debug(req);
        //Create Body for send data to zenDesk 
        req.setBody(requestBody);
        
        Http hp= new Http();
        try{
           HttpResponse res=hp.send(req); 
            if(res.getStatusCode()==201){
                System.debug('Ticket Created Successfully==>'+res.getBody());
                ZendeskResponse responseDataId=  (ZendeskResponse) System.JSON.deserialize(res.getBody(),ZendeskResponse.class);
                CaseTriggerHandler.UpdateZendeskid_in_Case(String.ValueOf(wrapper.CaseId),String.ValueOf(responseDataId.ticket.id));
                System.debug(wrapper.CaseId);
            }
            else{
                System.debug('Request is Successfull but some issue is there in creating ticket==>'+res.getBody());
            }
        }
        Catch(System.calloutException ex){
            System.debug(ex);
        }
        
    }
}