public with sharing class SEL_MeetingTypeSelector {
    public static Meeting_Type__c getById(Id recordId) {
        return [SELECT Id, Name, Active__c FROM Meeting_Type__c WHERE Id = :recordId LIMIT 1];
    }

    public static List<Meeting_Type__c> getByIds(Set<Id> recordIds) {
        return [SELECT Id, Name, Active__c FROM Meeting_Type__c WHERE Id IN :recordIds];
    }

    public static List<Meeting_Type__c> getAllActive() {
        return [SELECT Id, Name, Active__c FROM Meeting_Type__c WHERE Active__c = true];
    }
}
