@isTest
public class TEST_TestDataFactory {
    public static Meeting_Type__c createMeetingType() {
        return new Meeting_Type__c(
            Name = TEST_TestConstants.MEETING_TYPE_NAME,
            Active__c = true
        );
    }

    public static Availability_Rule__c createAvailabilityRule() {
        return new Availability_Rule__c(Active__c = true);
    }

    public static Booking_Link__c createBookingLink() {
        return new Booking_Link__c(
            Name = TEST_TestConstants.BOOKING_LINK_NAME,
            Slug__c = TEST_TestConstants.BOOKING_LINK_SLUG,
            Active__c = true
        );
    }
}
