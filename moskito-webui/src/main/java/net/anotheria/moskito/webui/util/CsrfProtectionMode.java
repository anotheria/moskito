package net.anotheria.moskito.webui.util;

/**
 * How MoSKito Inspect protects state-changing actions against cross-site request forgery.
 * See {@link net.anotheria.moskito.webui.shared.csrf.CsrfGuard}.
 */
public enum CsrfProtectionMode {
    /**
     * Refuse requests that a browser marks as coming from another site ({@code Sec-Fetch-Site}, {@code Origin}
     * or {@code Referer}). Requests without any of these headers, e.g. from scripts or curl, are allowed. Default.
     */
    LENIENT,
    /**
     * Like {@link #LENIENT}, but also refuse requests without any of these headers. Scripts then have to send
     * {@code Sec-Fetch-Site: same-origin} or an {@code Origin} header naming the Inspect host.
     */
    STRICT,
    /**
     * No protection. Not recommended.
     */
    OFF
}
