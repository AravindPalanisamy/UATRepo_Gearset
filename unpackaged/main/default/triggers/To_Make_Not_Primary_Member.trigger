trigger To_Make_Not_Primary_Member on Contact (before insert,before update,after update,after insert,after delete ) {
        switch on Trigger.operationType{ 
          When BEFORE_INSERT,BEFORE_UPDATE{
           id cusid;
           id accid; 
            for(Contact contact:trigger.new){
                cusid=contact.Id;
                accid=contact.AccountId;
               if(contact.Get_HouseHold_Address__c==true){
			List<Account> related = [SELECT id,BillingStreet,BillingState,BillingPostalCode,BillingCountry,BillingCity FROM Account WHERE id =:accid];
            for(Account address:related){
                       
                           contact.MailingStreet=address.BillingStreet;
                           contact.MailingState=address.BillingState;
                           contact.MailingPostalCode=address.BillingPostalCode;
                           contact.MailingCountry=address.BillingCountry;
                           contact.MailingCity=address.BillingCity;
                       }
               }
     
           }
        }
     
        When AFTER_INSERT{
            id cusid;
           id accid; 
            for(Contact contact:trigger.new){
                cusid=contact.Id;
                accid=contact.AccountId;
                	
        }
            if(accid!=null){
                 List<Contact> related = [SELECT id FROM Contact WHERE AccountId =:accid];  
  
        List<AccountContactRelation> acc= [select Roles from AccountContactRelation where Accountid=:accid and Contactid=:cusid];
            if(related.size()==1){
                Account AccRel = [SELECT id,Customer__c FROM Account WHERE id =:accid];
                for(AccountContactRelation loop1:acc){
                    AccRel.Customer__c=cusid;
                    loop1.Roles='Primary';
                }
                 Update AccRel;
            }
            else{
                for(AccountContactRelation loop1:acc){
                    loop1.Roles='Beneficiary';
                }
            }
            
                Update acc;
            
            
            }
       
           
}
}
}
    
 /*   if(trigger.isAfter){
       
        if(trigger.isInsert || trigger.isUpdate || trigger.isDelete || trigger.isUndelete){
            set<id> accountids=new set<id>();
            id customerid;
            id accountid;
            if(trigger.new!=null){
                 for(Contact c1:trigger.new)
            	{ 
                if(c1.AccountId!=null){
                    accountid=c1.AccountId;
                    accountids.add(accountid);
                    customerid=c1.id;
                      
                }
            }
            }
           
            if(trigger.old!=null){ 
                for(Contact c2:trigger.old)
            	{
                if(c2.AccountId!=null){
                    accountids.add(c2.AccountId);
                 
                }
            }
            }
           List<Account> acc=[Select id,Customer_Count__c,Customer__c, (select id from Contacts  ) from Account where id in:accountids];
                for(Account a:acc){
                    if(a.Contacts.size()==1){
                        a.Customer_Count__c=a.Contacts.size();
                        a.Customer__c=customerid;
                    }
                    else{
                        
                        a.Customer_Count__c=a.Contacts.size();
           
                    }
               }
         
            update acc;

           
        }
    }
}
    

                       // if(a.Contacts.size()>1){

              //  List<AccountContactRelation> AccCon=[Select id,contactid,accountid,Roles from AccountContactRelation where accountid in:accountids and contactid =: customerid];

    
          // for(AccountContactRelation aa:AccCon){
                        //    aa.Roles='Beneficiary';
                       // }
         
                   /* if(a.Contacts.size()==1){
                         a.Customer_Count__c=a.Contacts.size();
                        a.Customer__c=customerid;
                       
                        for(AccountContactRelation aa:AccCon){
                            aa.Roles='Primay';
                        }
                    }*/
                   
  
           //if((trigger.isafter && trigger.isinsert) || (trigger.isafter && trigger.isupdate)  ) {
      //  List<Account> ToUpdate = new List<Account>();
       // for(Contact contact:trigger.new){
        //    List<Contact> Co = [SELECT id FROM Contact WHERE AccountId =:contact.AccountId];
        //    List<Account> related = [SELECT id , Customer_Count__c FROM Account WHERE id =:contact.AccountId];    
            
         //   for(Account account : related) {      
              //  if (contact.id == account.id) {
                  	//account.Customer_Count__c='89';
                   // ToUpdate.add(account);
               // }
          //  } 
            
            
    //    }
       // Update ToUpdate;
   // }           
  

    /*  if(trigger.isbefore && trigger.isinsert){
         for(Contact con:trigger.new){
            con.Primary_member_or_not__c='Not Primary Member of any HouseHold';
             System.debug(con.id); 
      }
    }
  
    if(trigger.isbefore && trigger.isupdate){
        Set<id> myset = new Set<id>(); 
         for(Contact C:trigger.new){
         List<Account> related = [select Customer__c from Account where Customer__c=:C.Id]; 
             for(Account re:related){
                 myset.add(re.Customer__c);
             }
             if(myset.size()==1 ){
                 C.Primary_member_or_not__c ='Primary Member';
                 
             }
             if(myset.size()==0){
                 C.Primary_member_or_not__c='Not Primary Member of any HouseHold';
             }     
    }        
    }*/