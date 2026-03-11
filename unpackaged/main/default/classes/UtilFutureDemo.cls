public class UtilFutureDemo {
    /*@future(callout=false)
    public static void insertUser() {
        System.debug('Entered in Future class');
        Profile p = [SELECT Id FROM Profile WHERE Name='Standard User'];
        UserRole r = [SELECT Id FROM UserRole WHERE Name='CEO'];
        User usr = new User();
        update usr;
    }*/
    
     @future
    public static void insertUserWithRole() {

        
        // Create new user with a non-null user role ID 
        User u = new User(id ='2F0055h000008M2yP', alias = 'apexs');
        update u;
    }
}