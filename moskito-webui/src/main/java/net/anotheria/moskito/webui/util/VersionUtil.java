package net.anotheria.moskito.webui.util;

import jakarta.servlet.ServletContext;
import net.anotheria.util.maven.MavenVersion;
import net.anotheria.util.maven.MavenVersionReader;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLConnection;
import java.nio.charset.StandardCharsets;

/**
 * Reads the maven versions of the web application and of the libraries it contains.
 * Containers don't have to provide {@code /WEB-INF/lib} or {@code /META-INF} as directories (embedded containers,
 * Spring Boot, unexploded wars), so every method returns {@code null} if the version can't be determined.
 *
 * @author lrosenberg
 * @since 26.04.16 09:55
 */
public final class VersionUtil {

	private static final Logger log = LoggerFactory.getLogger(VersionUtil.class);

	private VersionUtil() {
	}

	/**
	 * Returns the maven version of the web application, read from the pom.properties below {@code /META-INF}.
	 * @param context the servlet context of the web application.
	 * @return the version or {@code null} if it can't be determined.
	 */
	public static MavenVersion getWebappVersion(ServletContext context) {
		File metaInf = directory(context, "/META-INF");
		if (metaInf == null)
			return null;
		try {
			return MavenVersionReader.findVersionInDirectory(metaInf);
		} catch (IllegalArgumentException e) {
			log.debug("Can't read the web application version from {}", metaInf, e);
			return null;
		}
	}

	/**
	 * Returns the maven version of a net.anotheria library of the web application, read from its jar in
	 * {@code /WEB-INF/lib}, or from the library's pom.properties on the classpath if there is no such directory.
	 * @param context the servlet context of the web application.
	 * @param libname the artifact id of the library, e.g. {@code moskito-webui}.
	 * @return the version or {@code null} if it can't be determined.
	 */
	public static MavenVersion getWebappLibVersion(ServletContext context, String libname) {
		File lib = directory(context, "/WEB-INF/lib");
		if (lib != null) {
			try {
				MavenVersion version = MavenVersionReader.findJarInDirectory(lib, libname);
				if (version != null)
					return version;
			} catch (IllegalArgumentException e) {
				log.debug("Can't read the version of {} from {}", libname, lib, e);
			}
		}
		return getLibVersionFromClasspath(libname);
	}

	/**
	 * Reads the version of a net.anotheria library from the pom.properties maven puts into its jar.
	 * @param libname the artifact id of the library.
	 * @return the version or {@code null} if the library has no pom.properties on the classpath.
	 */
	static MavenVersion getLibVersionFromClasspath(String libname) {
		String resource = "META-INF/maven/net.anotheria/" + libname + "/pom.properties";
		URL url = VersionUtil.class.getClassLoader().getResource(resource);
		if (url == null)
			return null;
		try {
			URLConnection connection = url.openConnection();
			try (InputStream in = connection.getInputStream()) {
				return MavenVersionReader.readVersionFromString(new String(in.readAllBytes(), StandardCharsets.UTF_8),
						connection.getLastModified());
			}
		} catch (IOException | RuntimeException e) {
			log.debug("Can't read the version of {} from {}", libname, resource, e);
			return null;
		}
	}

	private static File directory(ServletContext context, String path) {
		String realPath = context.getRealPath(path);
		if (realPath == null)
			return null;
		File dir = new File(realPath);
		return dir.isDirectory() ? dir : null;
	}
}
