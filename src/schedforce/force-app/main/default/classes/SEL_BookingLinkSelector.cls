public with sharing class SEL_BookingLinkSelector {
    public static Booking_Link__c getById(Id recordId) {
        return [SELECT Id, Name, Active__c FROM Booking_Link__c WHERE Id = :recordId LIMIT 1];
    }

    public static List<Booking_Link__c> getByIds(Set<Id> recordIds) {
        return [SELECT Id, Name, Active__c FROM Booking_Link__c WHERE Id IN :recordIds];
    }

    public static List<Booking_Link__c> getAllActive() {
        return [SELECT Id, Name, Active__c FROM Booking_Link__c WHERE Active__c = true];
    }
}
