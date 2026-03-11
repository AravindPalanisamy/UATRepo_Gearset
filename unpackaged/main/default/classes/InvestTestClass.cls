@istest
Private class InvestTestClass {
	@istest
    private static void PositiveTesting(){
        //Insert new Record for checking Frequency as Month
        integer monthCount;
        Investment__c inv1=new Investment__c();
        inv1.Start_date__c=date.parse('10/5/2023');
        inv1.End_Date__c=date.parse('10/5/2024');
        inv1.Frequency__c='Monthly';
        inv1.Installment_amount__c=500;
        monthCount=inv1.Start_date__c.monthsBetween(inv1.End_Date__c);
        insert inv1;
        integer InvestCount1=[Select Count() from Investment__c where id=:inv1.Id];
        System.assertEquals(1, InvestCount1);
        integer tranCount1=[Select Count() from Transactions__c where Investmentid__c=:inv1.Id];
        System.assertEquals(monthCount, tranCount1);
        
        //Insert new Record for checking Frequency as Year
        integer YearCount;
        Investment__c inv2=new Investment__c();
        inv2.Start_date__c=date.parse('10/5/2021');
        inv2.End_Date__c=date.parse('10/5/2022');
        inv2.Frequency__c='Yearly';
        inv2.Installment_amount__c=500;
        YearCount=math.abs(inv1.Start_date__c.Year()-inv1.End_Date__c.year());
        insert inv2;
        integer InvestCount2=[Select Count() from Investment__c where id=:inv2.Id];
         System.assertEquals(1, InvestCount2);
        integer tranCount2=[Select Count() from Transactions__c where Investmentid__c=:inv2.Id];
        System.assertEquals(YearCount, tranCount2);
        
        //Update the record to extend the End Date as month wise
        Investment__c invRecord1=[Select id,Start_date__c,End_Date__c,Frequency__c,Installment_amount__c from Investment__c where id=:inv1.Id];
		invRecord1.End_Date__c=date.parse('10/5/2026');
        update invRecord1;
       	integer tranCount3=[Select Count() from Transactions__c where Investmentid__c=:inv1.Id];
        System.assertEquals(invRecord1.Start_date__c.monthsBetween(invRecord1.End_Date__c), tranCount3);
        
        //Update the record to extend the End Date as Year wise
		Investment__c invRecord2=[Select id,Start_date__c,End_Date__c,Frequency__c,Installment_amount__c from Investment__c where id=:inv2.Id]; 
        invRecord2.End_Date__c=date.parse('10/5/2025');
        update invRecord2;
        integer tranCount4=[Select Count() from Transactions__c where Investmentid__c=:inv2.Id];
        System.debug(tranCount4);
        System.assertEquals(math.abs(invRecord2.Start_date__c.Year()-invRecord2.End_Date__c.year()),tranCount4);
        
        //Update the record Frequency__c Monthly to Yearly
        invRecord1.Frequency__c='Yearly';
        update invRecord1;
       integer tranCount5=[Select Count() from Transactions__c where Investmentid__c=:invRecord1.Id and Transaction_Status__c=:'Planned'];
        System.assertEquals(math.abs(date.today().Year()-invRecord1.End_Date__c.year()),tranCount5);
        
        invRecord2.Frequency__c='Monthly';
        update invRecord2;
        System.debug(invRecord2.Frequency__c);
        integer tranCount6=[Select Count() from Transactions__c where Investmentid__c=:invRecord2.Id and Transaction_Status__c=:'Planned' and Transaction_Date__c>today];
       // System.debug(tranCount6.size());
        System.assertEquals((Date.today()+1).monthsBetween(invRecord2.End_Date__c),tranCount6);
        

        invRecord1.Installment_amount__c=3000;
        update invRecord1;
        integer tranCount7=[Select Count() from Transactions__c where Investmentid__c=:invRecord1.Id and Transaction_Status__c=:'Planned' and 	Amount__c=: invRecord1.Installment_amount__c];

     
    }
   
}