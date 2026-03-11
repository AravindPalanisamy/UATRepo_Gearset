public class WapperClassDemo {
    Public String FullName;
    Public Integer Age;
    public List<Account> AccList;
    Public List<Contact> ConList;
    
    Public WapperClassDemo(string Firstname, string Lastname,integer age, List<Account> AccList, List<Contact> ContList){
        FullName=createFullName(Firstname,Lastname);
        this.age=age;
        this.AccList=AccList;
        this.ConList =ContList;
    }
    
    Public static string createFullName(String Firstname, String Lastname){
        return (Firstname+Lastname).toUpperCase();
    }
   
}