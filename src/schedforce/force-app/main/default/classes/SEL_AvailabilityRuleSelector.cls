public with sharing class SEL_AvailabilityRuleSelector {
    public static Availability_Rule__c getById(Id recordId) {
        return [SELECT Id, Name, Active__c FROM Availability_Rule__c WHERE Id = :recordId LIMIT 1];
    }

    public static List<Availability_Rule__c> getByIds(Set<Id> recordIds) {
        return [SELECT Id, Name, Active__c FROM Availability_Rule__c WHERE Id IN :recordIds];
    }

    public static List<Availability_Rule__c> getAllActive() {
        return [SELECT Id, Name, Active__c FROM Availability_Rule__c WHERE Active__c = true];
    }
}
