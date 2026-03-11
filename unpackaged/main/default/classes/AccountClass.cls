public class AccountClass {
    public static void parseJSONResponse() {        
     /* HttpRequest request = new HttpRequest();
        String endpoint = 'https://mymockapi.free.beeceptor.com/customer' ;
        request.setEndPoint(endpoint);
        request.setMethod('GET');
        Http httpProtocol = new Http();
        HttpResponse response = httpProtocol.send(request);*/
 
        String jsonString ='{\"accountId\": \"CK123\",\"accountName\": \"CHARLES KKEEKYT\",\"firstName\": \"CHARLES\",\"lastName\": \"KKEEKYT\",\"address\": [{\"billingAddress\": {\"addressLine1\": \"1 First Street\",\"addressLine2\": \"Apt 3\",\"city\": \"Chicago\",\"stateCode\": \"IL\",\"postalCode\": \"60106\"},\"shipingAddress\": {\"addressLine1\": \"1 First Street\",\"addressLine2\": \"Apt 3\",\"city\": \"Chicago\",\"stateCode\": \"IL\",\"postalCode\": \"60106\"}}],\"contacts\": {\"item\": [{\"primary\": true,\"fullName\": \"Hildegard Ccrimson\",\"firstName\": \"Hildegard\",\"lastName\": \"Ccrimson\",\"telephones\": {\"phoneNumber\": \"3195551212\",\"phoneType\": \"Mobile\",\"isPrimary\": true},\"emailAddresses\": {\"address\": \"HildegardCcrimson@msn.com\",\"isPrimary\": true},\"creditProfile\": {\"ssn\": \"666666660\",\"dateOfBirth\": \"1970-01-01\"}},{\"primary\": false,\"fullName\": \"Jane Doe2\",\"firstName\": \"Jane\",\"lastName\": \"Doe\",\"telephones\":{\"phoneNumber\": \"3195553434\",\"phoneType\":\"Mobile\",\"isPrimary\":true},\"emailAddresses\": {\"address\": \"jane@msn.com\",\"isPrimary\": true},\"creditProfile\": {\"ssn\": \"123456790\",\"dateOfBirth\": \"2000-02-06\"}}]}}';
        JSONParser parser = JSON.createParser(jsonString);
        Account CreateAccount=new Account();
        Contact con=new Contact();
        List<Contact> conlis=new List<Contact>();
        while(parser.nextToken()!= null) {
            if(parser.getCurrentToken() == JSONToken.FIELD_NAME && parser.getCurrentName()!='contacts') {
                parser.nextValue();
                if(parser.getCurrentName() == 'accountName') {
                    CreateAccount.Name = parser.getText();
                   // System.debug(parser.getText());
                } else if (parser.getCurrentName() == 'address') {
                    while(parser.nextToken()!= JSONToken.END_ARRAY){
                         if(parser.getCurrentToken() == JSONToken.FIELD_NAME) {
                             parser.nextValue();
                              if(parser.getCurrentName() == 'billingAddress') {
                                  while(parser.nextToken()!=JSONToken.END_OBJECT){
                                      parser.nextValue();
                                      System.debug(parser.getCurrentName());
                                      if(parser.getCurrentName()=='addressLine1' || parser.getCurrentName()=='addressLine2')
                                      {
                                          CreateAccount.BillingStreet+=parser.getText()+' ';
                                         // System.debug(parser.getText());
                                      }else if (parser.getCurrentName()=='city'){
                                           CreateAccount.BillingCity=parser.getText();
                                      }
                                      else if (parser.getCurrentName()=='stateCode'){
                                           CreateAccount.BillingState=parser.getText();
                                      }
                                      else if(parser.getCurrentName()== 'postalCode'){
                                           CreateAccount.BillingPostalCode=parser.getText();
                                      }
                                  }
                                }
                             if(parser.getCurrentName() == 'shipingAddress') {
                                  while(parser.nextToken()!=JSONToken.END_OBJECT){
                                      parser.nextValue();
                                     // System.debug('pass');
                                      //System.debug(parser.getCurrentName());
                                      if(parser.getCurrentName()=='addressLine1' || parser.getCurrentName()=='addressLine2')
                                      {
                                          CreateAccount.ShippingStreet+=parser.getText()+' ';
                                         // System.debug(parser.getText());
                                      }else if (parser.getCurrentName()=='city'){
                                           CreateAccount.ShippingCity=parser.getText();
                                      }
                                      else if (parser.getCurrentName()=='stateCode'){
                                           CreateAccount.ShippingState=parser.getText();
                                      }
                                      else if(parser.getCurrentName()== 'postalCode'){
                                           CreateAccount.ShippingPostalCode=parser.getText();
                                      }
                                  }
                                }
                         }
                    }
                }}//if ended
         if(parser.getCurrentName()=='contacts'){
                    //system.debug('enter');
                    while(parser.nextToken()!=JSONToken.END_OBJECT){
                        system.debug(parser.nextValue());
                        parser.nextValue();
                        if(Parser.getCurrentName()=='primary'){
                        }else if(Parser.getCurrentName()=='fullName'){
                            //create
                        }else if(Parser.getCurrentName()=='firstName'){
                            con.FirstName=parser.getText();
                        }else if(Parser.getCurrentName()=='lastName'){
                            con.LastName=parser.getText()+'+';
                        }else if(Parser.getCurrentName()=='telephone'){
                         while(parser.nextToken()!=JSONToken.END_OBJECT){
                          if (parser.getCurrentToken() == JSONToken.FIELD_NAME) {
                                 if (parser.getCurrentToken() == JSONToken.FIELD_NAME) {
                                    switch on parser.getText() {
                                        when 'phoneNumber' {
                                        // Advance to the label value.
                                        parser.nextToken();
                                            con.Phone=parser.getText();
                                        }
                                    }}}}}
                        system.debug('battery');
                   if(parser.getCurrentToken() == JSONToken.END_OBJECT){ 
                   }}
         conlis.add(con); 
                       system.debug(conlis);
                            con=new Contact(); 
         }
        }//while block 
    //insert CreateAccount;
    // insert conlis;
    }
}