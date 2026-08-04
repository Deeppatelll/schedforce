public with sharing class TRG_MeetingTypeTriggerHandler extends TRG_BaseTriggerHandler {
    public override void beforeInsert() {
        SRV_MeetingTypeService.beforeInsert((List<Meeting_Type__c>)Trigger.new);
    }

    public override void beforeUpdate() {
        SRV_MeetingTypeService.beforeUpdate((List<Meeting_Type__c>)Trigger.new, (Map<Id, Meeting_Type__c>)Trigger.oldMap);
    }

    public override void beforeDelete() {
        SRV_MeetingTypeService.beforeDelete((Map<Id, Meeting_Type__c>)Trigger.oldMap);
    }

    public override void afterInsert() {
        SRV_MeetingTypeService.afterInsert((List<Meeting_Type__c>)Trigger.new);
    }

    public override void afterUpdate() {
        SRV_MeetingTypeService.afterUpdate((List<Meeting_Type__c>)Trigger.new, (Map<Id, Meeting_Type__c>)Trigger.oldMap);
    }

    public override void afterDelete() {
        SRV_MeetingTypeService.afterDelete((Map<Id, Meeting_Type__c>)Trigger.oldMap);
    }

    public override void afterUndelete() {
        SRV_MeetingTypeService.afterUndelete((List<Meeting_Type__c>)Trigger.new);
    }
}
