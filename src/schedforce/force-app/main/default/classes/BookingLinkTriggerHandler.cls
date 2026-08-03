public with sharing class BookingLinkTriggerHandler extends BaseTriggerHandler {
    public override void beforeInsert() {
        BookingLinkService.beforeInsert((List<Booking_Link__c>)Trigger.new);
    }

    public override void beforeUpdate() {
        BookingLinkService.beforeUpdate((List<Booking_Link__c>)Trigger.new, (Map<Id, Booking_Link__c>)Trigger.oldMap);
    }

    public override void beforeDelete() {
        BookingLinkService.beforeDelete((Map<Id, Booking_Link__c>)Trigger.oldMap);
    }

    public override void afterInsert() {
        BookingLinkService.afterInsert((List<Booking_Link__c>)Trigger.new);
    }

    public override void afterUpdate() {
        BookingLinkService.afterUpdate((List<Booking_Link__c>)Trigger.new, (Map<Id, Booking_Link__c>)Trigger.oldMap);
    }

    public override void afterDelete() {
        BookingLinkService.afterDelete((Map<Id, Booking_Link__c>)Trigger.oldMap);
    }

    public override void afterUndelete() {
        BookingLinkService.afterUndelete((List<Booking_Link__c>)Trigger.new);
    }
}
