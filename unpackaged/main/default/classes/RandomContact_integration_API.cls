public class RandomContact_integration_API{
	public cls_results[] results;
	class cls_results {
		public String gender;	//female
		public cls_name name;
		public cls_location location;
		public String email;	//keya.mendonsa@example.com
		public String phone;	//9679418410
		public String cell;	//9348867693
	}
	class cls_name {
		public String title;	//Miss
		public String first;	//Keya
		public String last;	//Mendonsa
	}
	class cls_location {
		public cls_street street;
		public String city;	//Aurangabad
		public String state;	//Meghalaya
		public String country;	//India
		public Integer postcode;	//42829
	}
	class cls_street {
		public Integer Innumber;	//7156
		public String name;	//Ranganathan St
	}
	
	public static RandomContact_integration_API parse(String json){
		return (RandomContact_integration_API) System.JSON.deserialize(json, RandomContact_integration_API.class);
	}
    
    public static void createContacts(String json,Id accId) {
        RandomContact_integration_API obj = parse(json);
       // System.debug(obj.results.size());
        List<Contact> contacts = new List<Contact>();
        
       for (cls_results result : obj.results) {
           System.debug('new-->>'+result);
            Contact contact = new Contact();
           	contact.AccountId=(ID)accId;
            contact.FirstName = result.name.first;
            contact.LastName = result.name.last;
            contact.Email = result.email;
            contact.Phone = result.phone;
            contact.MobilePhone = result.cell;
            contact.MailingStreet = result.location.street.Innumber + ' ' + result.location.street.name;
            contact.MailingCity = result.location.city;
            contact.MailingState = result.location.state;
            contact.MailingPostalCode = String.valueOf(result.location.postcode);
            contact.MailingCountry = result.location.country;
            
            contacts.add(contact);
        }
        
        if (!contacts.isEmpty()) {
            insert contacts;
        }
    }


	public static void RandomContact_integration(string ApiData,ID accId) {
		String jsonString=ApiData;
		createContacts(jsonString,accId);
	}
}