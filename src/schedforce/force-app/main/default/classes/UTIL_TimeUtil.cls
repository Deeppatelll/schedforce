public class UTIL_TimeUtil {
    public static Integer compareTime(Time firstTime, Time secondTime) {
        if (firstTime == secondTime) {
            return 0;
        }
        return toMilliseconds(firstTime) < toMilliseconds(secondTime) ? -1 : 1;
    }

    public static Long minutesBetween(Time startTime, Time endTime) {
        return (toMilliseconds(endTime) - toMilliseconds(startTime)) / 60000;
    }

    private static Long toMilliseconds(Time value) {
        return (Long) value.hour() * 60 * 60 * 1000
            + (Long) value.minute() * 60 * 1000
            + (Long) value.second() * 1000
            + value.millisecond();
    }
}
