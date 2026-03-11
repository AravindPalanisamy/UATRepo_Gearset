trigger To_Make_primary on Account (before insert,after insert,after update,before update,before delete) {
    switch on Trigger.operationType{
        When BEFORE_INSERT{
       
        for(Account address:trigger.new){
            if(address.Get_Customer_Address__c==true){
           List<Contact> related = [SELECT id,MailingStreet,MailingState,MailingPostalCode,MailingCountry,MailingCity FROM Contact WHERE id =:address.Customer__c];  
       
            for(Contact contact:related){
                
                   address.BillingStreet=contact.MailingStreet;
                    address.BillingState=contact.MailingState;
                   address.BillingPostalCode=contact.MailingPostalCode;
                    address.BillingCountry=contact.MailingCountry;
                    address.BillingCity=contact.MailingCity;
                        }
            }
            
            List<Account> Acc = [SELECT id,Customer__c FROM Account WHERE   Customer__c =:address.Customer__c And Customer__c !=:null];   
            if(Acc.size()!=0){
                address.addError('Chosen Customer is already existing as a primary member in the other Household');
            }
        }
        }
        When BEFORE_UPDATE{
            for(Account address:trigger.new){
           /*List<Contact> related = [SELECT id,MailingStreet,MailingState,MailingPostalCode,MailingCountry,MailingCity FROM Contact WHERE id =:address.Customer__c];  
       
            for(Contact contact:related){
                if(address.Get_Customer_Address__c==true){
                   address.BillingStreet=contact.MailingStreet;
                    address.BillingState=contact.MailingState;
                   address.BillingPostalCode=contact.MailingPostalCode;
                    address.BillingCountry=contact.MailingCountry;
                    address.BillingCity=contact.MailingCity;
                        }
            }*/
                id oldcustomerid;
                for(Account old:trigger.old){
                    oldcustomerid=old.Customer__c;
                }
            List<Account> Acc = [SELECT id,Customer__c FROM Account WHERE   Customer__c =:address.Customer__c AND Customer__c !=:oldcustomerid];   
            if(Acc.size()!=0){
                address.addError('Chosen Customer is already existing as a primary member in the other Household');
            }
               
          }
         }
        
    When AFTER_INSERT{
        for(Account ac:trigger.new){
            List<Contact> contact = [SELECT id,Accountid FROM Contact WHERE id =:ac.Customer__c];   
            for(Contact con1:contact){
                con1.Accountid=ac.Id;
                
            }
            update contact;
            List<AccountContactRelation> acc= [select Roles from AccountContactRelation where Accountid=:ac.Id and Contactid=:ac.Customer__c];
            for(AccountContactRelation acc1:acc){
              
                acc1.Roles='Primary';
                
               
            }
            update acc;
        }
    }
         When AFTER_Update{
        for(Account ac:trigger.new){
            List<Contact> contact = [SELECT id,Accountid FROM Contact WHERE id =:ac.Customer__c];   
            for(Contact con1:contact){
                con1.Accountid=ac.Id;
            }
            update contact;
            
            List<AccountContactRelation> acc= [select Roles from AccountContactRelation where Accountid=:ac.Id and Contactid=:ac.Customer__c];
            
            for(AccountContactRelation acc1:acc){
                if(acc1.Roles=='Beneficiary' || acc1.Roles==null){
                 acc1.Roles='Primary';
            }
               
            }
            update acc;
        }
            for(Account n:trigger.old){
              List<AccountContactRelation> acc2= [select Roles from AccountContactRelation where Accountid=:n.Id and Contactid=:n.Customer__c];
                for(AccountContactRelation acc21:acc2){
                    if(acc21.Roles=='Primary' || acc21.Roles==null){
                        acc21.Roles='Beneficiary';
                    }
                }
               Update acc2;
            }
            
        }
    }
}

     
 /* if(trigger.isafter && trigger.isinsert) {
      id accountid1;
      id contactid1;
      for(Account ac:trigger.new)
      {
          accountid1=ac.id;
          contactid1=ac.Customer__c;
      }
      List< AccountContactRelation> AccountContact=[ Select Roles from  AccountContactRelation where AccountId=:accountid1 and ContactId=:contactid1];
      for(AccountContactRelation a:AccountContact){
          a.Roles='Primary';
      }
      update AccountContact;
  }
    if (trigger.isafter && trigger.isupdate){
      id accountid1;
      id contactid1;
      for(Account ac:trigger.new)
      {
          accountid1=ac.id;
          contactid1=ac.Customer__c;
      }
      id Oldaccountid;
      id Oldcontactid;
        for(Account o:trigger.old){
            Oldaccountid=o.id;
            Oldcontactid=o.Customer__c;
        }
        if(accountid1!=null && contactid1!=null){
            List<AccountContactRelation> AccountContact=[ Select Roles from AccountContactRelation where AccountId=:accountid1 and ContactId=:contactid1];
      for(AccountContactRelation a:AccountContact){
          a.Roles='Primary';
      }
      update AccountContact;

      }
        if(contactid1!=Oldcontactid){
             List<  AccountContactRelation> AccountContact=[ Select Roles from  AccountContactRelation where AccountId=:Oldaccountid and ContactId=:Oldcontactid];
      for(AccountContactRelation a:AccountContact){
          a.Roles='Beneficiary';
      }
      update AccountContact;
        }
    }
}
    /* List<Contact> ToUpdate = new List<Contact>();
        for(Account account:trigger.new){
            System.debug(account.Customer__c);
            List<Contact> related = [SELECT id FROM Contact WHERE id =:account.Customer__c];   
            
            for(Contact contact : related) {      
                if (contact.id == account.Customer__c) {
                    contact.AccountId=account.id;
                    ToUpdate.add(contact);
                }
            } 
            
            
        }
        Update ToUpdate;*/