import java.util.Map;
import java.util.Optional;

public final class Sample {
    private static final String DEFAULT_COLOR = "#AAAEB3";

    record Theme(String name, Map<String, String> colors) {
        String resolve(String token) {
            return Optional.ofNullable(colors.get(token)).orElse(DEFAULT_COLOR);
        }
    }

    public static void main(String[] args) {
        var theme = new Theme("Abstractica", Map.of("keyword", "#DC7C57"));
        System.out.printf("%s: %s%n", theme.name(), theme.resolve("keyword"));
    }
}
