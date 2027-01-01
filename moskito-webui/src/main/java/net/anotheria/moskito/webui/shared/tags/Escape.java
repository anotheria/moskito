package net.anotheria.moskito.webui.shared.tags;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

/**
 * Context-specific output escaping for MoSKito Inspect pages, exposed to JSPs as EL functions
 * via {@code moskito-escape.tld} (prefix {@code e}):
 * <ul>
 *     <li>{@code ${e:html(x)}} - HTML text and quoted HTML attribute values.</li>
 *     <li>{@code ${e:js(x)}} - inside a quoted JavaScript string literal, in a {@code <script>} block or an
 *     {@code on*} event handler attribute. The result contains no HTML-significant characters, so it is
 *     also safe inside an attribute and cannot close a {@code <script>} element.</li>
 *     <li>{@code ${e:json(x)}} - well-formed JSON embedded as a value in a {@code <script>} block.</li>
 *     <li>{@code ${e:url(x)}} - a single URL query parameter value.</li>
 * </ul>
 * Producer, stat, journey and other names can originate from request data (User-Agent, Referer, headers),
 * so every such value must pass through the matching function before it is written to a page.
 */
public final class Escape {

    private Escape() {
    }

    public static String html(Object value) {
        if (value == null)
            return "";
        String s = value.toString();
        StringBuilder sb = null;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            String replacement = switch (c) {
                case '<' -> "&lt;";
                case '>' -> "&gt;";
                case '&' -> "&amp;";
                case '"' -> "&quot;";
                case '\'' -> "&#39;";
                default -> null;
            };
            if (replacement == null) {
                if (sb != null)
                    sb.append(c);
                continue;
            }
            if (sb == null)
                sb = new StringBuilder(s.length() + 16).append(s, 0, i);
            sb.append(replacement);
        }
        return sb == null ? s : sb.toString();
    }

    public static String js(Object value) {
        if (value == null)
            return "";
        String s = value.toString();
        StringBuilder sb = new StringBuilder(s.length() + 16);
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '\\' -> sb.append("\\\\");
                case '\n' -> sb.append("\\n");
                case '\r' -> sb.append("\\r");
                case '\t' -> sb.append("\\t");
                case '\'', '"', '`', '<', '>', '&', '/', '=', ' ', ' ' -> appendUnicode(sb, c);
                default -> {
                    if (c < 0x20)
                        appendUnicode(sb, c);
                    else
                        sb.append(c);
                }
            }
        }
        return sb.toString();
    }

    /**
     * Makes already well-formed JSON (e.g. a Gson {@code JsonElement}) safe to embed in a {@code <script>} block.
     * Gson does not escape HTML-significant characters by default, so a string value containing
     * {@code </script>} would end the script element. Those characters can only occur inside JSON strings,
     * where the backslash-u unicode escape form is equivalent.
     */
    public static String json(Object value) {
        if (value == null)
            return "null";
        String s = value.toString();
        StringBuilder sb = new StringBuilder(s.length() + 16);
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '<', '>', '&', '\'', '\u2028', '\u2029' -> appendUnicode(sb, c);
                default -> sb.append(c);
            }
        }
        return sb.toString();
    }

    public static String url(Object value) {
        if (value == null)
            return "";
        return URLEncoder.encode(value.toString(), StandardCharsets.UTF_8);
    }

    private static void appendUnicode(StringBuilder sb, char c) {
        sb.append("\\u");
        String hex = Integer.toHexString(c);
        sb.append("0".repeat(4 - hex.length())).append(hex);
    }
}
