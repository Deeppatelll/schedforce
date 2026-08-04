public class UTIL_DateUtil {
    public static Boolean isToday(Date value) {
        return value == Date.today();
    }

    public static Integer compareDates(Date firstDate, Date secondDate) {
        if (firstDate == secondDate) {
            return 0;
        }
        return firstDate < secondDate ? -1 : 1;
    }
}
