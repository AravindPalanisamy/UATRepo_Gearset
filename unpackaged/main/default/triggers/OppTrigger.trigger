trigger OppTrigger on Opportunity (after insert) {
    list<Account> acclist=new list<Account>(); 
    for (Opportunity opp:trigger.new){
        Account acc=[select id,name,annualRevenue from Account where id =: opp.accountid];
        acc.annualRevenue=opp.Amount;
        acclist.add(acc);
    }
    update acclist;
}