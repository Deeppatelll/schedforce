public with sharing class MeetingTypeService {
    public static void validate(List<Meeting_Type__c> records, Map<Id, Meeting_Type__c> oldMap) {
        // TODO: Implement validation.
    }

    public static void beforeInsert(List<Meeting_Type__c> records) {
        Logger.debug('MeetingTypeService.beforeInsert invoked.');
        // TODO: Implement before-insert processing.
    }

    public static void beforeUpdate(List<Meeting_Type__c> newRecords, Map<Id, Meeting_Type__c> oldMap) {
        // TODO: Implement before-update processing.
    }

    public static void beforeDelete(Map<Id, Meeting_Type__c> oldMap) {
        // TODO: Implement before-delete processing.
    }

    public static void afterInsert(List<Meeting_Type__c> records) {
        // TODO: Implement after-insert processing.
    }

    public static void afterUpdate(List<Meeting_Type__c> newRecords, Map<Id, Meeting_Type__c> oldMap) {
        // TODO: Implement after-update processing.
    }

    public static void afterDelete(Map<Id, Meeting_Type__c> oldMap) {
        // TODO: Implement after-delete processing.
    }

    public static void afterUndelete(List<Meeting_Type__c> records) {
        // TODO: Implement after-undelete processing.
    }
}
