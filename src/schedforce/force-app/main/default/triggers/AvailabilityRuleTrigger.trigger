trigger AvailabilityRuleTrigger on Availability_Rule__c (
    before insert,
    before update,
    before delete,
    after insert,
    after update,
    after delete,
    after undelete
) {
    TRG_AvailabilityRuleTriggerHandler handler = new TRG_AvailabilityRuleTriggerHandler();

    if (Trigger.isBefore) {
        if (Trigger.isInsert) {
            handler.beforeInsert();
        } else if (Trigger.isUpdate) {
            handler.beforeUpdate();
        } else if (Trigger.isDelete) {
            handler.beforeDelete();
        }
    }

    if (Trigger.isAfter) {
        if (Trigger.isInsert) {
            handler.afterInsert();
        } else if (Trigger.isUpdate) {
            handler.afterUpdate();
        } else if (Trigger.isDelete) {
            handler.afterDelete();
        } else if (Trigger.isUndelete) {
            handler.afterUndelete();
        }
    }
}