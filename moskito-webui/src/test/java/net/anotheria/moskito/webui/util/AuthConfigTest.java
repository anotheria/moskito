package net.anotheria.moskito.webui.util;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;

class AuthConfigTest {

    @Test
    void authenticationIsBoundFromMoskitoInspectJson() {
        // src/test/resources/moskito-inspect.json; before allfields = true the whole block was ignored.
        AuthConfig config = WebUIConfig.getInstance().getAuthentication();
        assertFalse(config.isAuthenticationEnabled());
        assertEquals("test-key", config.getEncryptionKey());
        assertEquals(1, config.getCredentials().length);
        assertEquals("tester", config.getCredentials()[0].getUsername());
        assertEquals("secret", config.getCredentials()[0].getPassword());
    }
}
