trigger Acc on Account (after insert) {
    if(trigger.isAfter && trigger.isInsert){
       RandomContact_integration.createContact(Trigger.newMap.keySet());  
    }
}