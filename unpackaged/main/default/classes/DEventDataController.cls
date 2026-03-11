public with sharing class DEventDataController {
    @AuraEnabled(cacheable=true) 
    public static List<Contact> ContactListMethod() {
        return [Select id,Name,Phone from Contact limit 5];
    }
}