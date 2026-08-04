public class UTIL_StringUtil {
    public static String capitalizeFirstLetter(String value) {
        if (String.isBlank(value)) {
            return value;
        }
        return value.substring(0, 1).toUpperCase() + value.substring(1);
    }
}
