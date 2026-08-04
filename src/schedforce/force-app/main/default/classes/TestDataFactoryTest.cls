@isTest
private class TestDataFactoryTest {
    @isTest
    static void createsReusableRecords() {
        Meeting_Type__c meetingType = TEST_TestDataFactory.createMeetingType();
        Availability_Rule__c availabilityRule = TEST_TestDataFactory.createAvailabilityRule();
        Booking_Link__c bookingLink = TEST_TestDataFactory.createBookingLink();

        System.assertEquals(TEST_TestConstants.MEETING_TYPE_NAME, meetingType.Name);
        System.assertEquals(true, availabilityRule.Active__c);
        System.assertEquals(TEST_TestConstants.BOOKING_LINK_SLUG, bookingLink.Slug__c);
    }
}
