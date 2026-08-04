public class UTIL_ValidationUtil {
    public static Boolean isBlank(String value) {
        return String.isBlank(value);
    }

    public static Boolean isNotBlank(String value) {
        return !isBlank(value);
    }
}
