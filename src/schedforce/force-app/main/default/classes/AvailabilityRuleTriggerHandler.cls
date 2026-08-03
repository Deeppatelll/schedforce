public with sharing class AvailabilityRuleTriggerHandler extends BaseTriggerHandler {
    public override void beforeInsert() {
        AvailabilityRuleService.beforeInsert((List<Availability_Rule__c>)Trigger.new);
    }

    public override void beforeUpdate() {
        AvailabilityRuleService.beforeUpdate((List<Availability_Rule__c>)Trigger.new, (Map<Id, Availability_Rule__c>)Trigger.oldMap);
    }

    public override void beforeDelete() {
        AvailabilityRuleService.beforeDelete((Map<Id, Availability_Rule__c>)Trigger.oldMap);
    }

    public override void afterInsert() {
        AvailabilityRuleService.afterInsert((List<Availability_Rule__c>)Trigger.new);
    }

    public override void afterUpdate() {
        AvailabilityRuleService.afterUpdate((List<Availability_Rule__c>)Trigger.new, (Map<Id, Availability_Rule__c>)Trigger.oldMap);
    }

    public override void afterDelete() {
        AvailabilityRuleService.afterDelete((Map<Id, Availability_Rule__c>)Trigger.oldMap);
    }

    public override void afterUndelete() {
        AvailabilityRuleService.afterUndelete((List<Availability_Rule__c>)Trigger.new);
    }
}
