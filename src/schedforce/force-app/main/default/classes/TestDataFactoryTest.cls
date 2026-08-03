@isTest
private class TestDataFactoryTest {
    @isTest
    static void createsReusableRecords() {
        Meeting_Type__c meetingType = TestDataFactory.createMeetingType();
        Availability_Rule__c availabilityRule = TestDataFactory.createAvailabilityRule();
        Booking_Link__c bookingLink = TestDataFactory.createBookingLink();

        System.assertEquals(TestConstants.MEETING_TYPE_NAME, meetingType.Name);
        System.assertEquals(true, availabilityRule.Active__c);
        System.assertEquals(TestConstants.BOOKING_LINK_SLUG, bookingLink.Slug__c);
    }
}
