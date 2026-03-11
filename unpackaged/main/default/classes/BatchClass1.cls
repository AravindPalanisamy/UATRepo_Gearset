global class BatchClass1 implements Database.Batchable<sObject> {
        
        list<Account> ac=new list<Account>();
    global Database.QueryLocator start(Database.BatchableContext BC) {
        // collect the batches of records or objects to be passed to execute
       
        String query = 'SELECT Id,Name FROM Account';
        return Database.getQueryLocator(query);
    }
    
    global void execute(Database.BatchableContext BC, List<Account> accList) {
       
        // process each batch of records
       
        for(Account acc : accList)
        {        
               // Update the Account Name 
            acc.Name = acc.Name + 'Webkul';
            ac.add(acc);
        }
        try {
            // Update the Account Record
            
            //update accList;
        
        } catch(Exception e) {
            System.debug(e);
        }
        
    }   
    
    global void finish(Database.BatchableContext BC) {
        // execute any post-processing operations
         System.debug(ac);
  }
}