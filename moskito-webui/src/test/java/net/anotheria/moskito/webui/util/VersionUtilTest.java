package net.anotheria.moskito.webui.util;

import jakarta.servlet.ServletContext;
import net.anotheria.util.maven.MavenVersion;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import java.lang.reflect.Proxy;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.function.Function;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;

/**
 * See https://github.com/anotheria/moskito/issues/116: containers without /WEB-INF/lib or /META-INF directories.
 */
class VersionUtilTest {

	private static ServletContext context(Function<String, String> realPath) {
		return (ServletContext) Proxy.newProxyInstance(VersionUtilTest.class.getClassLoader(),
				new Class<?>[]{ServletContext.class}, (proxy, method, args) -> switch (method.getName()) {
					case "getRealPath" -> realPath.apply((String) args[0]);
					default -> throw new UnsupportedOperationException(method.getName());
				});
	}

	@Test
	void noRealPath() {
		//e.g. an unexploded war or spring boot.
		ServletContext context = context(path -> null);
		assertNull(VersionUtil.getWebappVersion(context));
		assertNull(VersionUtil.getWebappLibVersion(context, "no-such-lib"));
		//the library version falls back to the pom.properties in the library's jar.
		MavenVersion maf = VersionUtil.getWebappLibVersion(context, "ano-maf");
		assertNotNull(maf);
		assertEquals("ano-maf", maf.getArtifact());
		assertNotNull(maf.getVersion());
	}

	@Test
	void missingDirectories(@TempDir Path root) {
		ServletContext context = context(path -> root.resolve(path.substring(1)).toString());
		assertNull(VersionUtil.getWebappVersion(context));
		assertNotNull(VersionUtil.getWebappLibVersion(context, "ano-maf"));
	}

	@Test
	void emptyDirectories(@TempDir Path root) throws Exception {
		Files.createDirectories(root.resolve("META-INF"));
		Files.createDirectories(root.resolve("WEB-INF/lib"));
		ServletContext context = context(path -> root.resolve(path.substring(1)).toString());
		assertNull(VersionUtil.getWebappVersion(context));
		assertNotNull(VersionUtil.getWebappLibVersion(context, "ano-maf"));
	}
}
