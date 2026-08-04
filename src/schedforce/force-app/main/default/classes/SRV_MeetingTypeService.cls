public with sharing class SRV_MeetingTypeService {
    public static void validate(List<Meeting_Type__c> records, Map<Id, Meeting_Type__c> oldMap) {
        UTIL_Logger.debug('SRV_MeetingTypeService.validate invoked.');

        for (Meeting_Type__c meetingType : records) {
            if (meetingType.Duration__c != null) {
                if (meetingType.Duration__c <= 0) {
                    meetingType.addError('Duration must be greater than zero.');
                }
                if (meetingType.Duration__c > 480) {
                    meetingType.addError('Maximum meeting duration is 480 minutes.');
                }
            }

            if (meetingType.Buffer_Before__c != null && meetingType.Buffer_Before__c < 0) {
                meetingType.addError('Buffer Before cannot be negative.');
            }

            if (meetingType.Buffer_After__c != null && meetingType.Buffer_After__c < 0) {
                meetingType.addError('Buffer After cannot be negative.');
            }

            if (meetingType.Active__c == true && meetingType.Duration__c == null) {
                meetingType.addError('Active meeting types require a duration.');
            }
        }
    }

    public static void beforeInsert(List<Meeting_Type__c> records) {
        UTIL_Logger.debug('SRV_MeetingTypeService.beforeInsert invoked.');
        validate(records, null);
    }

    public static void beforeUpdate(List<Meeting_Type__c> newRecords, Map<Id, Meeting_Type__c> oldMap) {
        validate(newRecords, oldMap);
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
