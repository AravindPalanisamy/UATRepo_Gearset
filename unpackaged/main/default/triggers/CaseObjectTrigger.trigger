trigger CaseObjectTrigger on Case (After insert) {
    if(trigger.isInsert && trigger.IsAfter){
        CaseTriggerHandler.CaseTriggerMethod(trigger.new);
    }
}