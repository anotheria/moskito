package net.anotheria.moskito.webui.shared.csrf;

import jakarta.servlet.http.HttpServletRequest;
import net.anotheria.maf.action.ActionMapping;
import net.anotheria.maf.action.ActionMappings;
import net.anotheria.moskito.webui.MoskitoMappingsConfigurator;
import net.anotheria.moskito.webui.util.CsrfProtectionMode;
import org.junit.jupiter.api.Test;

import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

import static net.anotheria.moskito.webui.shared.csrf.CsrfGuard.RequestSource.CROSS_SITE;
import static net.anotheria.moskito.webui.shared.csrf.CsrfGuard.RequestSource.SAME_ORIGIN;
import static net.anotheria.moskito.webui.shared.csrf.CsrfGuard.RequestSource.UNKNOWN;
import static net.anotheria.moskito.webui.util.CsrfProtectionMode.LENIENT;
import static net.anotheria.moskito.webui.util.CsrfProtectionMode.OFF;
import static net.anotheria.moskito.webui.util.CsrfProtectionMode.STRICT;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class CsrfGuardTest {

    private static final String[] NONE = new String[0];

    /**
     * A request with Host monitor.example.com:8080 and the given header name/value pairs (later pairs override).
     */
    private static HttpServletRequest request(String... headers) {
        Map<String, String> map = new HashMap<>();
        map.put("host", "monitor.example.com:8080");
        for (int i = 0; i < headers.length; i += 2)
            map.put(headers[i].toLowerCase(), headers[i + 1]);
        return (HttpServletRequest) Proxy.newProxyInstance(CsrfGuardTest.class.getClassLoader(),
                new Class<?>[]{HttpServletRequest.class}, (proxy, method, args) -> switch (method.getName()) {
                    case "getHeader" -> map.get(((String) args[0]).toLowerCase());
                    case "getRequestURI" -> "/moskito-inspect/test";
                    default -> throw new UnsupportedOperationException(method.getName());
                });
    }

    @Test
    void secFetchSiteDecides() {
        assertEquals(SAME_ORIGIN, CsrfGuard.classify(request("Sec-Fetch-Site", "same-origin"), NONE));
        assertEquals(SAME_ORIGIN, CsrfGuard.classify(request("Sec-Fetch-Site", "none"), NONE));
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Sec-Fetch-Site", "cross-site"), NONE));
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Sec-Fetch-Site", "same-site"), NONE));
        // Sec-Fetch-Site wins over a matching Referer, e.g. behind a proxy rewriting Host.
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Sec-Fetch-Site", "cross-site",
                "Referer", "http://monitor.example.com:8080/moskito-inspect/mskDashboard"), NONE));
    }

    @Test
    void originComparedWithHost() {
        assertEquals(SAME_ORIGIN, CsrfGuard.classify(request("Origin", "http://monitor.example.com:8080"), NONE));
        assertEquals(SAME_ORIGIN, CsrfGuard.classify(request("Origin", "HTTP://Monitor.Example.com:8080"), NONE));
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Origin", "http://evil.example.org"), NONE));
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Origin", "http://monitor.example.com:9090"), NONE));
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Origin", "null"), NONE));
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Origin", "http://monitor.example.com.evil.org:8080"), NONE));
    }

    @Test
    void defaultPortsAndForwardedHost() {
        assertEquals(SAME_ORIGIN, CsrfGuard.classify(request("Origin", "https://monitor.example.com", "Host", "monitor.example.com:443"), NONE));
        assertEquals(SAME_ORIGIN, CsrfGuard.classify(request("Origin", "https://public.example.com",
                "Host", "localhost:8080", "X-Forwarded-Host", "public.example.com"), NONE));
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Origin", "https://evil.example.org",
                "Host", "localhost:8080", "X-Forwarded-Host", "public.example.com"), NONE));
    }

    @Test
    void refererUsedWithoutOrigin() {
        assertEquals(SAME_ORIGIN, CsrfGuard.classify(request("Referer", "http://monitor.example.com:8080/moskito-inspect/mskKillSwitch"), NONE));
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Referer", "https://evil.example.org/page"), NONE));
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Referer", "not a url"), NONE));
    }

    @Test
    void trustedOrigins() {
        String[] trusted = {"https://portal.example.com/"};
        assertEquals(SAME_ORIGIN, CsrfGuard.classify(request("Origin", "https://portal.example.com", "Sec-Fetch-Site", "cross-site"), trusted));
        assertEquals(SAME_ORIGIN, CsrfGuard.classify(request("Referer", "https://portal.example.com/x", "Sec-Fetch-Site", "cross-site"), trusted));
        assertEquals(CROSS_SITE, CsrfGuard.classify(request("Origin", "https://evil.example.org", "Sec-Fetch-Site", "cross-site"), trusted));
    }

    @Test
    void modes() {
        HttpServletRequest script = request();
        assertEquals(UNKNOWN, CsrfGuard.classify(script, NONE));
        assertTrue(CsrfGuard.isAllowed(script, LENIENT, NONE));
        assertFalse(CsrfGuard.isAllowed(script, STRICT, NONE));
        assertTrue(CsrfGuard.isAllowed(script, (CsrfProtectionMode) null, NONE));

        HttpServletRequest crossSite = request("Sec-Fetch-Site", "cross-site");
        assertFalse(CsrfGuard.isAllowed(crossSite, LENIENT, NONE));
        assertFalse(CsrfGuard.isAllowed(crossSite, STRICT, NONE));
        assertTrue(CsrfGuard.isAllowed(crossSite, OFF, NONE));
    }

    @Test
    void configIsBoundFromMoskitoInspectJson() {
        // src/test/resources/moskito-inspect.json; nested configureme objects need allfields = true.
        var config = net.anotheria.moskito.webui.util.WebUIConfig.getInstance().getCsrfProtection();
        assertEquals(LENIENT, config.getMode());
        assertEquals(1, config.getTrustedOrigins().length);
        assertEquals("https://trusted.example.com", config.getTrustedOrigins()[0]);
    }

    @Test
    void stateChangingActionsAreMarked() throws ClassNotFoundException {
        ActionMappings mappings = new ActionMappings();
        new MoskitoMappingsConfigurator().configureActionMappings(mappings);

        Set<String> marked = new TreeSet<>();
        for (Map.Entry<String, ActionMapping> e : mappings.getMappings().entrySet()) {
            if (StateChangingAction.class.isAssignableFrom(Class.forName(e.getValue().getType())))
                marked.add(e.getKey());
        }

        Set<String> expected = new TreeSet<>(Set.of(
                "mskEnableLogging", "mskDisableLogging", "mskEnableSourceMonitoring", "mskDisableSourceMonitoring",
                "mskDeleteJourney", "mskForceIntervalUpdate",
                "mskThresholdDelete", "mskThresholdCreate", "mskThresholdUpdate",
                "mskAccumulatorDelete", "mskAccumulatorCreate",
                "mskCreateTracer", "mskRemoveTracer", "mskDisableTracer", "mskEnableTracer",
                "mskThreadsSetHistoryListSize", "mskThreadsStartTestThread", "mskThreadsHistoryOff", "mskThreadsHistoryOn",
                "mskSwitchKillSetting", "mskRemoveRemote", "mskRemovePlugin", "mskSelectServer", "mskQuickConnect",
                "mskAddTag", "mskCreateDashboard", "mskDeleteDashboard",
                "mskAddGaugeToDashboard", "mskDashboardRemoveGauge", "mskAddThresholdToDashboard", "mskDashboardRemoveThreshold",
                "mskAddChartToDashboard", "mskDashboardRemoveChart", "mskAddProducerToDashboard", "mskDashboardRemoveProducer",
                "mskNowRunningDelete"));
        assertEquals(expected, marked);
    }
}
