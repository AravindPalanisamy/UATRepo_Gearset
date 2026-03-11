public class RandomContact_integration {
    @future(Callout=true)
    public static void createContact(set<id> AccountsID){
         for(ID ac:AccountsID){
             try{
                    HttpRequest req = new HttpRequest();
                    req.setEndpoint('https://randomuser.me/api/');
                    req.setHeader('content-type','application/json');
                    req.setHeader('Accept','application/json');
                    req.setMethod('GET');  
                    Http hp=new Http();
                    HttpResponse res=hp.send(req);
                    System.debug('Body from the response ==>'+ res.getBody());
                    RandomContact_integration_API.RandomContact_integration(res.getBody(),ac);
               }
               catch(System.CalloutException calloutEx)
               {
                        System.debug('Error in API call');
               }}
    }
}