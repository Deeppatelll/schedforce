@isTest
private class MeetingTypeServiceTest {
    @isTest
    static void insertsValidMeetingType() {
        Meeting_Type__c meetingType = new Meeting_Type__c(
            Name = 'Valid Meeting Type',
            Active__c = true,
            Duration__c = 60,
            Buffer_Before__c = 15,
            Buffer_After__c = 15
        );

        Test.startTest();
        insert meetingType;
        Test.stopTest();

        System.assertNotEquals(null, meetingType.Id);
    }

    @isTest
    static void rejectsNegativeDuration() {
        Meeting_Type__c meetingType = new Meeting_Type__c(
            Name = 'Negative Duration',
            Active__c = false,
            Duration__c = -1
        );

        Database.SaveResult result = Database.insert(meetingType, false);

        System.assertEquals(false, result.isSuccess());
        System.assertEquals('Duration must be greater than zero.', result.getErrors()[0].getMessage());
    }

    @isTest
    static void rejectsNegativeBuffer() {
        Meeting_Type__c meetingType = new Meeting_Type__c(
            Name = 'Negative Buffer',
            Active__c = true,
            Duration__c = 60,
            Buffer_Before__c = -1
        );

        Database.SaveResult result = Database.insert(meetingType, false);

        System.assertEquals(false, result.isSuccess());
        System.assertEquals('Buffer Before cannot be negative.', result.getErrors()[0].getMessage());
    }

    @isTest
    static void rejectsDurationOverMaximum() {
        Meeting_Type__c meetingType = new Meeting_Type__c(
            Name = 'Long Meeting',
            Active__c = true,
            Duration__c = 481
        );

        Database.SaveResult result = Database.insert(meetingType, false);

        System.assertEquals(false, result.isSuccess());
        System.assertEquals('Maximum meeting duration is 480 minutes.', result.getErrors()[0].getMessage());
    }

    @isTest
    static void rejectsActiveMeetingTypeWithoutDuration() {
        Meeting_Type__c meetingType = new Meeting_Type__c(
            Name = 'Missing Duration',
            Active__c = true
        );

        Database.SaveResult result = Database.insert(meetingType, false);

        System.assertEquals(false, result.isSuccess());
        System.assertEquals('Active meeting types require a duration.', result.getErrors()[0].getMessage());
    }

    @isTest
    static void insertsMeetingTypesInBulk() {
        List<Meeting_Type__c> meetingTypes = new List<Meeting_Type__c>();
        for (Integer indexValue = 0; indexValue < 200; indexValue++) {
            meetingTypes.add(new Meeting_Type__c(
                Name = 'Bulk Meeting ' + indexValue,
                Active__c = true,
                Duration__c = 30,
                Buffer_Before__c = 5,
                Buffer_After__c = 5
            ));
        }

        Test.startTest();
        Database.SaveResult[] results = Database.insert(meetingTypes, false);
        Test.stopTest();

        for (Database.SaveResult result : results) {
            System.assertEquals(true, result.isSuccess(), 'Bulk meeting type insert should succeed.');
        }
    }
}
