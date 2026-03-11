public with sharing class fetchNotes {
    @AuraEnabled(cacheable=true) 
    public static list<Note__c> fetchNotesData(String SearchValue){

        String SearchName='%'+SearchValue+'%';

        return [Select id,Name,Notes__C from Note__c where Name LIKE :SearchName];
    }

}