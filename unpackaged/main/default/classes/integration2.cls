public class integration2 {
  public static void parseJSONResponse1() {        
 
        //String jsonString ='{\"accountId\": \"CK123\",\"accountName\": \"CHARLES KKEEKYT\",\"firstName\": \"CHARLES\",\"lastName\": \"KKEEKYT\",\"address\": [{\"billingAddress\": {\"addressLine1\": \"1 First Street\",\"addressLine2\": \"Apt 3\",\"city\": \"Chicago\",\"stateCode\": \"IL\",\"postalCode\": \"60106\"},\"shipingAddress\": {\"addressLine1\": \"1 First Street\",\"addressLine2\": \"Apt 3\",\"city\": \"Chicago\",\"stateCode\": \"IL\",\"postalCode\": \"60106\"}}],\"contacts\": {\"item\": [{\"primary\": true,\"fullName\": \"Hildegard Ccrimson\",\"firstName\": \"Hildegard\",\"lastName\": \"Ccrimson\",\"telephones\": {\"phoneNumber\": \"3195551212\",\"phoneType\": \"Mobile\",\"isPrimary\": true},\"emailAddresses\": {\"address\": \"HildegardCcrimson@msn.com\",\"isPrimary\": true},\"creditProfile\": {\"ssn\": \"666666660\",\"dateOfBirth\": \"1970-01-01\"}},{\"primary\": false,\"fullName\": \"Jane Doe2\",\"firstName\": \"Jane\",\"lastName\": \"Doe\",\"telephones\":{\"phoneNumber\": \"3195553434\",\"phoneType\":\"Mobile\",\"isPrimary\":true},\"emailAddresses\": {\"address\": \"jane@msn.com\",\"isPrimary\": true},\"creditProfile\": {\"ssn\": \"123456790\",\"dateOfBirth\": \"2000-02-06\"}}]}}';
      /*	String jsonString ='{\"accountId\": \"CK123\",\"accountName\": \"CHARLES KKEEKYT\",\"firstName\": \"CHARLES\",\"lastName\": \"KKEEKYT\",\"address\": [{\"billingAddress\": {\"addressLine1\": \"1 First Street\",\"addressLine2\": \"Apt 3\",\"city\": \"Chicago\",\"stateCode\": \"IL\",\"postalCode\": \"60106\"},\"shipingAddress\": {\"addressLine1\": \"1 First Street\",\"addressLine2\": \"Apt 3\",\"city\": \"Chicago\",\"stateCode\": \"IL\",\"postalCode\": \"60106\"}}]}';
        JSONParser parser = JSON.createParser(jsonString);
     	parser.nextToken();
      	System.debug(parser.getCurrentName());
      	parser.nextToken();
      	System.debug(parser.getCurrentName());
      	parser.nextToken();
      	System.debug(parser.gettext());
      	parser.nextToken();
      	System.debug(parser.getCurrentName());
      	parser.nextValue();
      	System.debug(parser.gettext());
      	parser.nextToken();
      	System.debug(parser.getCurrentName());
      while(parser.nextToken()!=null){
          System.debug(parser.getText());
      }
      	*/
      
      
}
}