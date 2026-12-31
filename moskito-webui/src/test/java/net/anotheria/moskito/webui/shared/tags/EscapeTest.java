package net.anotheria.moskito.webui.shared.tags;

import net.anotheria.moskito.webui.shared.bean.GraphDataValueBean;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;

class EscapeTest {

    private static final String PAYLOAD = "<img src=x onerror=\"alert('x')\">&</script>";

    @Test
    void htmlEscapesMarkupAndQuotes() {
        assertEquals("&lt;img src=x onerror=&quot;alert(&#39;x&#39;)&quot;&gt;&amp;&lt;/script&gt;", Escape.html(PAYLOAD));
        assertEquals("plain text", Escape.html("plain text"));
        assertEquals("", Escape.html(null));
        assertEquals("42", Escape.html(42));
    }

    @Test
    void jsEscapesStringBreakoutsAndHtml() {
        String escaped = Escape.js("a'b\"c\\d\ne</script>`${x}\u2028");
        assertEquals("a\\u0027b\\u0022c\\\\d\\ne\\u003c\\u002fscript\\u003e\\u0060${x}\\u2028", escaped);
        for (char c : "<>&'\"`\n\r".toCharArray())
            assertFalse(escaped.indexOf(c) >= 0, "unescaped " + c);
        assertEquals("", Escape.js(null));
    }

    @Test
    void jsonEscapesOnlyHtmlSignificantCharacters() {
        assertEquals("[{\"name\":\"\\u003c/script\\u003e\\u0026\\u0027\",\"n\":1}]",
                Escape.json("[{\"name\":\"</script>&'\",\"n\":1}]"));
        assertEquals("null", Escape.json(null));
    }

    @Test
    void urlEncodesQueryValue() {
        assertEquals("a%26b%3Dc+d%3C", Escape.url("a&b=c d<"));
        assertEquals("", Escape.url(null));
    }

    @Test
    void graphDataValueEscapesNameAndNonNumericValue() {
        assertEquals("['x\\u0027]);alert(1);\\u002f\\u002f',12.5]", new GraphDataValueBean("x']);alert(1);//", "12.5").getJsValue());
        assertEquals("['n',-3]", new GraphDataValueBean("n", "-3").getJsValue());
        assertEquals("['n',NaN]", new GraphDataValueBean("n", "NaN").getJsValue());
        assertEquals("['n','1);alert(1']", new GraphDataValueBean("n", "1);alert(1").getJsValue());
        assertEquals("['n',null]", new GraphDataValueBean("n", null).getJsValue());
    }
}
