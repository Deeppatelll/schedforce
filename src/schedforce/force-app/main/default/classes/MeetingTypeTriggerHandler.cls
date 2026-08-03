public with sharing class MeetingTypeTriggerHandler extends BaseTriggerHandler {
    public override void beforeInsert() {
        MeetingTypeService.beforeInsert((List<Meeting_Type__c>)Trigger.new);
    }

    public override void beforeUpdate() {
        MeetingTypeService.beforeUpdate((List<Meeting_Type__c>)Trigger.new, (Map<Id, Meeting_Type__c>)Trigger.oldMap);
    }

    public override void beforeDelete() {
        MeetingTypeService.beforeDelete((Map<Id, Meeting_Type__c>)Trigger.oldMap);
    }

    public override void afterInsert() {
        MeetingTypeService.afterInsert((List<Meeting_Type__c>)Trigger.new);
    }

    public override void afterUpdate() {
        MeetingTypeService.afterUpdate((List<Meeting_Type__c>)Trigger.new, (Map<Id, Meeting_Type__c>)Trigger.oldMap);
    }

    public override void afterDelete() {
        MeetingTypeService.afterDelete((Map<Id, Meeting_Type__c>)Trigger.oldMap);
    }

    public override void afterUndelete() {
        MeetingTypeService.afterUndelete((List<Meeting_Type__c>)Trigger.new);
    }
}
