public class BookingRequestDTO {
    public Id meetingTypeId { get; set; }
    public Id hostId { get; set; }
    public Datetime requestedStart { get; set; }
    public Datetime requestedEnd { get; set; }
}
