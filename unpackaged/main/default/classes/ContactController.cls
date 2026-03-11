public class ContactController {
    
    public string SearchWord {get;set;}
    public list<Account> accList {get;set;}
    
    public void AccountRecord(){
       String string2= SearchWord+'%';
       System.debug(SearchWord);
        accList=[select id,Name,phone from Account where Name like: string2];
       
    }
    List<contact> c= [Select id,lastname from contact where Accountid IN: accList];
    
}