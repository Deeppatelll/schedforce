public class UTIL_Logger {
    public static void info(String message) {
        System.debug('[INFO] ' + message);
    }

    public static void debug(String message) {
        System.debug('[DEBUG] ' + message);
    }

    public static void warn(String message) {
        System.debug('[WARN] ' + message);
    }

    public static void error(String message) {
        System.debug('[ERROR] ' + message);
    }
}
