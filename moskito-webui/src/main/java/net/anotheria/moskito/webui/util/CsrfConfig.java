package net.anotheria.moskito.webui.util;

import edu.umd.cs.findbugs.annotations.SuppressFBWarnings;
import org.configureme.annotations.ConfigureMe;

/**
 * Configuration of the cross-site request forgery protection of MoSKito Inspect, configured as
 * {@code "csrfProtection"} in {@code moskito-inspect.json}.
 */
@ConfigureMe(allfields = true)
@SuppressFBWarnings(value = {"EI_EXPOSE_REP2", "EI_EXPOSE_REP"},
        justification = "This is the way configureme works, it provides beans for access")
public class CsrfConfig {

    /**
     * Protection mode, {@link CsrfProtectionMode#LENIENT} by default.
     */
    private CsrfProtectionMode mode = CsrfProtectionMode.LENIENT;

    /**
     * Additional origins allowed to call state-changing actions, e.g. {@code "https://portal.example.com"},
     * for setups where Inspect is embedded in or called from another site.
     */
    private String[] trustedOrigins = new String[0];

    public CsrfProtectionMode getMode() {
        return mode;
    }

    public void setMode(CsrfProtectionMode mode) {
        this.mode = mode;
    }

    public String[] getTrustedOrigins() {
        return trustedOrigins;
    }

    public void setTrustedOrigins(String[] trustedOrigins) {
        this.trustedOrigins = trustedOrigins;
    }
}
