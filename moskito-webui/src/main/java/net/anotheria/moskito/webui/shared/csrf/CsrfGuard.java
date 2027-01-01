package net.anotheria.moskito.webui.shared.csrf;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import net.anotheria.maf.action.AbortExecutionException;
import net.anotheria.moskito.webui.util.CsrfConfig;
import net.anotheria.moskito.webui.util.CsrfProtectionMode;
import net.anotheria.moskito.webui.util.WebUIConfig;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.net.URI;
import java.util.Locale;

/**
 * Protects state-changing MoSKito Inspect actions against cross-site request forgery.
 * <p>
 * A request is classified by the headers browsers set and pages cannot forge, in this order:
 * <ol>
 *     <li>{@code Origin} (or, without it, the origin of {@code Referer}) listed in the configured trusted origins: allowed.</li>
 *     <li>{@code Sec-Fetch-Site}: {@code same-origin} and {@code none} (typed URL, bookmark) are allowed, anything else is refused.</li>
 *     <li>{@code Origin}: allowed if its host is the host the request was sent to ({@code Host}, {@code X-Forwarded-Host}).</li>
 *     <li>{@code Referer}: same host comparison.</li>
 * </ol>
 * Requests with none of these headers (scripts, curl, monitoring tools) are allowed in
 * {@link CsrfProtectionMode#LENIENT} mode and refused in {@link CsrfProtectionMode#STRICT} mode. Browsers always send
 * at least one of them, as Inspect pages don't suppress the referrer.
 */
public final class CsrfGuard {

    private static final Logger log = LoggerFactory.getLogger(CsrfGuard.class);

    /**
     * Where a request comes from, judged by its headers.
     */
    enum RequestSource {
        SAME_ORIGIN, CROSS_SITE, UNKNOWN
    }

    private CsrfGuard() {
    }

    /**
     * Refuses the request with 403 and aborts the action if the action changes state and the request comes from
     * another site.
     */
    public static void checkAction(Object action, HttpServletRequest req, HttpServletResponse res) throws IOException, AbortExecutionException {
        if (!(action instanceof StateChangingAction) || isAllowed(req))
            return;
        log.warn("Refused cross-site request to {} (Origin: {}, Sec-Fetch-Site: {}, Referer: {})",
                req.getRequestURI(), req.getHeader("Origin"), req.getHeader("Sec-Fetch-Site"), req.getHeader("Referer"));
        res.sendError(HttpServletResponse.SC_FORBIDDEN, "Cross-site request refused. See csrfProtection in moskito-inspect.json.");
        throw new AbortExecutionException();
    }

    /**
     * @return true if the request may change state according to the configured protection mode.
     */
    public static boolean isAllowed(HttpServletRequest req) {
        CsrfConfig config = WebUIConfig.getInstance().getCsrfProtection();
        return isAllowed(req, config.getMode(), config.getTrustedOrigins());
    }

    static boolean isAllowed(HttpServletRequest req, CsrfProtectionMode mode, String[] trustedOrigins) {
        if (mode == null)
            mode = CsrfProtectionMode.LENIENT;
        if (mode == CsrfProtectionMode.OFF)
            return true;
        return switch (classify(req, trustedOrigins)) {
            case SAME_ORIGIN -> true;
            case CROSS_SITE -> false;
            case UNKNOWN -> mode == CsrfProtectionMode.LENIENT;
        };
    }

    static RequestSource classify(HttpServletRequest req, String[] trustedOrigins) {
        String origin = req.getHeader("Origin");
        String referer = req.getHeader("Referer");

        String claimedOrigin = origin != null ? origin : originOf(referer);
        if (isTrusted(claimedOrigin, trustedOrigins))
            return RequestSource.SAME_ORIGIN;

        String fetchSite = req.getHeader("Sec-Fetch-Site");
        if (fetchSite != null) {
            return switch (fetchSite.trim().toLowerCase(Locale.ROOT)) {
                case "same-origin", "none" -> RequestSource.SAME_ORIGIN;
                default -> RequestSource.CROSS_SITE;
            };
        }

        if (origin != null)
            return isOwnHost(hostOf(origin), req) ? RequestSource.SAME_ORIGIN : RequestSource.CROSS_SITE;
        if (referer != null)
            return isOwnHost(hostOf(referer), req) ? RequestSource.SAME_ORIGIN : RequestSource.CROSS_SITE;
        return RequestSource.UNKNOWN;
    }

    private static boolean isTrusted(String origin, String[] trustedOrigins) {
        if (origin == null || trustedOrigins == null)
            return false;
        String normalized = normalizeOrigin(origin);
        for (String trusted : trustedOrigins) {
            if (trusted != null && normalizeOrigin(trusted).equals(normalized))
                return true;
        }
        return false;
    }

    private static String normalizeOrigin(String origin) {
        String s = origin.trim().toLowerCase(Locale.ROOT);
        return s.endsWith("/") ? s.substring(0, s.length() - 1) : s;
    }

    /**
     * @return scheme://host[:port] of the url, or null if it can't be parsed.
     */
    private static String originOf(String url) {
        URI uri = parse(url);
        if (uri == null || uri.getScheme() == null || uri.getHost() == null)
            return null;
        return uri.getScheme() + "://" + uri.getHost() + (uri.getPort() == -1 ? "" : ":" + uri.getPort());
    }

    /**
     * @return host[:port] of the url in lower case, or null if it can't be parsed (e.g. "null" origin).
     */
    private static String hostOf(String url) {
        URI uri = parse(url);
        if (uri == null || uri.getHost() == null)
            return null;
        return hostAndPort(uri.getHost(), uri.getPort());
    }

    private static URI parse(String url) {
        if (url == null)
            return null;
        try {
            return URI.create(url.trim());
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    private static String hostAndPort(String host, int port) {
        String h = host.toLowerCase(Locale.ROOT);
        return port == -1 || port == 80 || port == 443 ? h : h + ':' + port;
    }

    private static boolean isOwnHost(String host, HttpServletRequest req) {
        if (host == null)
            return false;
        if (host.equals(hostHeaderValue(req.getHeader("Host"))))
            return true;
        String forwarded = req.getHeader("X-Forwarded-Host");
        if (forwarded != null) {
            for (String f : forwarded.split(",")) {
                if (host.equals(hostHeaderValue(f)))
                    return true;
            }
        }
        return false;
    }

    /**
     * Normalizes a Host header value ("example.com:8080", "[::1]:8080") to the form {@link #hostOf} returns.
     */
    private static String hostHeaderValue(String value) {
        if (value == null || value.isBlank())
            return null;
        URI uri = parse("http://" + value.trim());
        if (uri == null || uri.getHost() == null)
            return null;
        return hostAndPort(uri.getHost(), uri.getPort());
    }
}
