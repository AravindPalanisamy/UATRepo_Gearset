trigger invest on Investment__c (before insert,after insert,before update,after update) {

    switch on Trigger.operationType{

        when AFTER_INSERT{
            for( Investment__c investfields : trigger.new){
  
                Date Date_to_be_invest = investfields.Start_date__c+1;
                Decimal Installment_amount=investfields.Installment_amount__c;
                date transactiondates;
                
                List<Transactions__c> TranList = new List<Transactions__c>();
                for(integer i=0; i<investfields.Number_of_Installments__c; i++)
                {
                    Transactions__c objTrant = new Transactions__c();
                    if(investfields.Frequency__c=='Monthly'){
                       
                            objTrant.Transaction_Date__c = Date_to_be_invest.addMonths(i);
                        	transactiondates=Date_to_be_invest.addMonths(i);
                    }
                        
                    if(investfields.Frequency__c=='Yearly'){
                        
                            objTrant.Transaction_Date__c = Date_to_be_invest.addYears(i);
                        	transactiondates=Date_to_be_invest.addYears(i);
                        	
                            system.debug(objTrant.Transaction_Date__c);
                        
                    } 
                   
                    objTrant.Investmentid__c=investfields.id;
                    objTrant.Name=investfields.Name;
                    
                    if(investfields.End_Date__c<=date.today() || transactiondates<=date.today()){
                         objTrant.Transaction_Status__c='Completed';
                    }
                    else{
                         objTrant.Transaction_Status__c='Planned';
                    }
                   
                    objTrant.Amount__c=Installment_amount;
                    
                    TranList.add(objTrant);
                }
                insert TranList;
            }
        }
        /*when BEFORE_UPDATE{
            date myDate = date.today()+1;
            String Previous_Frequency;
            for(Investment__c ins:trigger.old){
                Previous_Frequency=ins.Frequency__c;
            }
            for( Investment__c investfields : trigger.new){
                
                if(Previous_Frequency!=investfields.Frequency__c){
                    investfields.Start_date__c=myDate;
                }
            }
        }*/
        when AFTER_UPDATE{
            //old version of record
            Integer old_Number_of_Installments;
            Date previous_Date;
            String Previous_Frequency;
            Decimal old_instalment_amount;
            for(Investment__c ins:trigger.old){
                old_Number_of_Installments=(ins.Number_of_Installments__c).intValue();
                previous_Date=ins.End_Date__c;
                Previous_Frequency=ins.Frequency__c;
                old_instalment_amount=ins.Installment_amount__c;
            }
            //new version of reocrd
            
            Integer current_Number_of_Installments;
            Date current_Last_Date;
            String current_Frequency;
            id current_id;
            String current_Name;
            Decimal Installment_amount;
            for( Investment__c investfields : trigger.new){
                current_Number_of_Installments=(investfields.Number_of_Installments__c).intValue();
                current_Last_Date=investfields.End_Date__c;
                current_Frequency=investfields.Frequency__c;
                current_id=investfields.id;
                Current_Name=investfields.Name;
                Installment_amount=investfields.Installment_amount__c;
                
            }
 
                
			// Below code Only for extending end date 
            if(current_Number_of_Installments!=old_Number_of_Installments){
                
                if(Previous_Frequency==current_Frequency && previous_Date != current_Last_Date){
                 List<Transactions__c> TranList = new List<Transactions__c>();
                for(integer i=0; i<current_Number_of_Installments-old_Number_of_Installments; i++)
                {
                    Transactions__c objTrant = new Transactions__c();
                    if(current_Frequency=='Monthly'){
                       
                            objTrant.Transaction_Date__c = (previous_Date+1).addMonths(i);
                            system.debug(objTrant.Transaction_Date__c);
                    }
                        
                    if(current_Frequency=='Yearly'){
                        
                            objTrant.Transaction_Date__c = (previous_Date+1).addYears(i);
                        	system.debug(objTrant.Transaction_Date__c);
                        
                    } 
                
                    objTrant.Transaction_Status__c='Planned';
                    objTrant.Investmentid__c=current_id;
                    objTrant.Name=Current_Name;
                    
                    objTrant.Amount__c=Installment_amount;
                    TranList.add(objTrant);
                }
                insert TranList;
            
            } 
            //Below code for change the frequency
            if(Previous_Frequency!=current_Frequency){
                 date myDate = date.today()+1;
                
                List<Transactions__c> ToUpdate = new List<Transactions__c>();
                
                List<Transactions__c> Lastdate = [select id,Transaction_Status__c from Transactions__c where Investmentid__c=:current_id and Transaction_Status__c=:'Planned'];
      
                for (Transactions__c l:Lastdate){
                    l.Transaction_Status__c='Cancelled';
                    ToUpdate.add(l);
                }
                update ToUpdate;
                
                // current frequency change Yearly to Monthly or Monthly to Yearly
               
                if(current_Frequency=='Monthly'){
                    
                List<Transactions__c> TranList = new List<Transactions__c>();
                for(integer i=0; i<myDate.monthsBetween(current_Last_Date); i++)
                {
                    Transactions__c objTrant = new Transactions__c();
                                          
                    objTrant.Transaction_Date__c = myDate.addMonths(i);
                    objTrant.Investmentid__c=current_id;
                    objTrant.Name=Current_Name;
                    objTrant.Transaction_Status__c='Planned';
                    objTrant.Amount__c=Installment_amount;
                    TranList.add(objTrant);
                }
                insert TranList;
                }
                if(current_Frequency=='Yearly'){
                    
                List<Transactions__c> TranList = new List<Transactions__c>();
                    
                for(integer i=0; i<current_Last_Date.year()-myDate.year(); i++)
                {
                    Transactions__c objTrant = new Transactions__c();
                                          
                    objTrant.Transaction_Date__c = myDate.addYears(i);
                    objTrant.Investmentid__c=current_id;
                    objTrant.Name=Current_Name;
                    
                    objTrant.Transaction_Status__c='Planned';
                    objTrant.Amount__c=Installment_amount;
                    TranList.add(objTrant);
                }
                insert TranList;
                }
                
               
            }
            }
            
             if(old_instalment_amount!=Installment_amount){
                 
                  List<Transactions__c> CurrentAmount = [select id,Amount__c from Transactions__c where Investmentid__c=:current_id and (Transaction_Status__c!=:'Completed' and Transaction_Status__c!=:'Cancelled')];
                  List<Transactions__c> TranList = new List<Transactions__c>();
                 for(Transactions__c amt:CurrentAmount){
                     amt.Amount__c=Installment_amount;
                 }
                 update CurrentAmount;
        }
    
    }
}
}