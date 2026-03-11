global class CurrencyIntegration_1 implements database.batchable<sObject> ,Database.Allowscallouts{
    
    global final string query;
    global CurrencyIntegration_1(string query){
        this.query=query;
        
    }
    global database.QueryLocator start(database.batchablecontext Bc){
        System.debug(query);
         return Database.getQueryLocator(query);
    }
    
    global void execute(database.batchablecontext bc,list<Account> accList){
		string Endpoint='https://api..currencylayer.com/live?access_key=30c121e4fa83d52210f16b1a387bb5d5&source=USD&currencies=INR';
        Http P=new Http();
        HttpRequest request= new HttpRequest();
        request.setEndPoint(Endpoint);
        request.setmethod('GET');
        
        HttpResponse response = P.send(request);
        string result=response.getBody();
        Map<String, Object> m=(Map<String, Object>) JSON.deserializeUntyped(result);
        JSONParser newJSON=JSON.createParser(JSON.serialize(m.get('quotes')));
        
        Decimal USDtoINR;
        while(newJSON.nextToken()!=null){
            if(newJSON.getText()=='USDINR'){
                newJSON.nextValue();
                //newJSON.getDecimalValue();
                //Output : 83.82195
                USDtoINR=newJSON.getDecimalValue();
				break;
            }
        }
        
        for(Account rec: accList){
            rec.notes_count__c=rec.Count__c*USDtoINR;
        }
        update accList;
    }
    
    global void finish(database.batchablecontext Bc){
        
    }
}