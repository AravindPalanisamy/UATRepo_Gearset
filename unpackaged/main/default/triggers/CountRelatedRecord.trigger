trigger CountRelatedRecord on Contact (After insert,After delete) {
        Map<Id,List<Contact>> CountContact= new Map<id,List<Contact>>();
        if(trigger.isInsert && trigger.isAfter){
            for(Contact c:trigger.new){
               // CountContact.put(c.Accountid,CountContact.get(c.Accountid).add(c));
            }
        }
     	if(trigger.isdelete && trigger.isAfter){
            for(Contact c:trigger.new){
               // CountContact.put(c.Accountid,CountContact.get(c.Accountid)-1);
            }
        }
        list<Account> accList=[Select id, Count__c from Account where id IN:CountContact.keyset()];
        list<Account> newCountList=new List<Account>();
        for (Account acc:accList){
          //  acc.Count__c=CountContact.get(acc.id);
            newCountList.add(acc);
        }
        update newCountList;
    }