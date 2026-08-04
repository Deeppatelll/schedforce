public with sharing class TRG_AvailabilityRuleTriggerHandler extends TRG_BaseTriggerHandler {
    public override void beforeInsert() {
        SRV_AvailabilityRuleService.beforeInsert((List<Availability_Rule__c>)Trigger.new);
    }

    public override void beforeUpdate() {
        SRV_AvailabilityRuleService.beforeUpdate((List<Availability_Rule__c>)Trigger.new, (Map<Id, Availability_Rule__c>)Trigger.oldMap);
    }

    public override void beforeDelete() {
        SRV_AvailabilityRuleService.beforeDelete((Map<Id, Availability_Rule__c>)Trigger.oldMap);
    }

    public override void afterInsert() {
        SRV_AvailabilityRuleService.afterInsert((List<Availability_Rule__c>)Trigger.new);
    }

    public override void afterUpdate() {
        SRV_AvailabilityRuleService.afterUpdate((List<Availability_Rule__c>)Trigger.new, (Map<Id, Availability_Rule__c>)Trigger.oldMap);
    }

    public override void afterDelete() {
        SRV_AvailabilityRuleService.afterDelete((Map<Id, Availability_Rule__c>)Trigger.oldMap);
    }

    public override void afterUndelete() {
        SRV_AvailabilityRuleService.afterUndelete((List<Availability_Rule__c>)Trigger.new);
    }
}
