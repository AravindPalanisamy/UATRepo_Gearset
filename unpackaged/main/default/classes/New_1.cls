public class New_1 {
public static void parseJSONResponse() {        
        // Create HTTP request to send.
        HttpRequest request = new HttpRequest();
        // Set the endpoint URL.
        String endpoint = 'https://mymockapi.free.beeceptor.com/customer' ;
        request.setEndPoint(endpoint);
        // Set the HTTP verb to GET.
        request.setMethod('GET');
        // Set the request header for JSON content type
       // request.setHeader('Accept', 'application/json');
        // Send the HTTP request and get the response.
        // The response is in JSON format.
        Http httpProtocol = new Http();
        HttpResponse response = httpProtocol.send(request);
        JSONParser parser = JSON.createParser(response.getBody());
        Account CreateAccount=new Account();
        while(parser.nextToken()!= null) {
            if(parser.getCurrentToken() == JSONToken.FIELD_NAME) {
                if(parser.getCurrentName() == 'accountName') {
                    CreateAccount.Name = parser.getText();
                    System.debug(parser.getText());
                } else if (parser.getCurrentName() == 'address') {
                     System.debug('1');
                    
                    }
 
                } 
            }
        }
       // insert CreateAccount;
    }