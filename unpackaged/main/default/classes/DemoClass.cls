public class DemoClass {  
    Public static List<WapperClassDemo> StoreDifferentTypeData(){
        List<WapperClassDemo> wrapperclass=new List<WapperClassDemo>();
        string FirstName ='Ram';
        string LastName ='Kumar';
        Integer Age=20;
        List<Account> AccountList =[Select Id , Name from Account limit 2];    
        List<Contact>  ContactList=[Select id, Name from Contact limit 2];
        wrapperclass.add(New WapperClassDemo(FirstName,LastName,Age,AccountList,ContactList));
        
        return wrapperclass;
    } 
    
    Public static void ShowWrappedData(List<WapperClassDemo> WrappedData){
        System.debug('AccountList ===>'+ WrappedData[0].FullName);
        System.debug('Contact List ==>'+ WrappedData[0].Age);
        System.debug('Full Name ==>'+ WrappedData[0].AccList);
        System.debug('Age ==>'+ WrappedData[0].ConList);
    }
}