public with sharing class TRG_BookingLinkTriggerHandler extends TRG_BaseTriggerHandler {
    public override void beforeInsert() {
        SRV_BookingLinkService.beforeInsert((List<Booking_Link__c>)Trigger.new);
    }

    public override void beforeUpdate() {
        SRV_BookingLinkService.beforeUpdate((List<Booking_Link__c>)Trigger.new, (Map<Id, Booking_Link__c>)Trigger.oldMap);
    }

    public override void beforeDelete() {
        SRV_BookingLinkService.beforeDelete((Map<Id, Booking_Link__c>)Trigger.oldMap);
    }

    public override void afterInsert() {
        SRV_BookingLinkService.afterInsert((List<Booking_Link__c>)Trigger.new);
    }

    public override void afterUpdate() {
        SRV_BookingLinkService.afterUpdate((List<Booking_Link__c>)Trigger.new, (Map<Id, Booking_Link__c>)Trigger.oldMap);
    }

    public override void afterDelete() {
        SRV_BookingLinkService.afterDelete((Map<Id, Booking_Link__c>)Trigger.oldMap);
    }

    public override void afterUndelete() {
        SRV_BookingLinkService.afterUndelete((List<Booking_Link__c>)Trigger.new);
    }
}
