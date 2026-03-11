@istest
public class TestDataFactory {
    public static void MonthData(){
        integer monthCount;
        Investment__c inv1=new Investment__c();
        inv1.Start_date__c=date.parse('10/5/2023');
        inv1.End_Date__c=date.parse('10/5/2024');
        inv1.Frequency__c='Monthly';
        inv1.Installment_amount__c=500;
        monthCount=inv1.Start_date__c.monthsBetween(inv1.End_Date__c);
        insert inv1;
    }
}