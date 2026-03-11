public class CaseTriggerHandler {
	//    Bcs 50 future method can run in a single transaction
    public static void CaseTriggerMethod(List<Case> CaseList){
        if(System.isFuture() || System.isBatch()){
            return ;
        }
        
        for(case CaseRecord: CaseList ){
            ZenDesk_Integration.wrapperData data=new ZenDesk_Integration.wrapperData();
            data.CaseID=CaseRecord.Id;
            data.body='this is my integration learning path'+CaseRecord.CaseNumber;
            data.priority=CaseRecord.Priority.toLowerCase();
            data.subject=CaseRecord.Subject;
            data.name='Welcome';
            data.email='welcome@example.com';
            //convert Object into string
            calloutMethod(JSON.serialize(data));
            
        }
    }
     @Future(callout=true)
        private static void calloutMethod(string params ){
            //convert string into object(Class)
            ZenDesk_Integration.wrapperData NewWrapper= (ZenDesk_Integration.wrapperData) JSON.deserialize(params,ZenDesk_Integration.wrapperData.class);
            ZenDesk_Integration.createTicket(NewWrapper);
        }
    public static void UpdateZendeskid_in_Case(String NewCaseID,String ZenId){
                Case updatecase= new Case(Id=NewCaseID,Subject=ZenId);
       		update updatecase;
            }
}