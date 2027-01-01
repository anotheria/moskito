package net.anotheria.moskito.core.util;

import net.anotheria.moskito.core.predefined.MBeanStats;
import net.anotheria.moskito.core.stats.StatValueTypes;
import net.anotheria.moskito.core.stats.impl.IntervalRegistry;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import javax.management.MBeanServer;
import javax.management.ObjectName;
import java.lang.management.ManagementFactory;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class MBeanStatsFactoryTest {

	private static final String INTERVAL = "1m";
	private static final double DELTA = 0.0001;

	public interface SampleMBean {
		long getLongValue();
		int getIntValue();
		double getDoubleValue();
		Long getNullLong();
		String getNullString();
	}

	public static class Sample implements SampleMBean {
		@Override public long getLongValue() { return 42L; }
		@Override public int getIntValue() { return 7; }
		@Override public double getDoubleValue() { return 1.5; }
		@Override public Long getNullLong() { return null; }
		@Override public String getNullString() { return null; }
	}

	private final MBeanServer server = ManagementFactory.getPlatformMBeanServer();
	private ObjectName name;

	@BeforeEach public void register() throws Exception {
		name = new ObjectName("net.anotheria.moskito.test:type=MBeanStatsFactoryTest");
		server.registerMBean(new Sample(), name);
	}

	@AfterEach public void unregister() throws Exception {
		server.unregisterMBean(name);
	}

	@Test public void testNumericAttributesAreLevels() throws Exception {
		MBeanStats stats = MBeanStatsFactory.createMBeanStats(server, name, false, 0);
		assertNotNull(stats);
		assertEquals(StatValueTypes.LEVEL, stats.getValueByName("LongValue").getType());
		assertEquals(StatValueTypes.LEVEL, stats.getValueByName("IntValue").getType());
		assertEquals(StatValueTypes.DOUBLE_LEVEL, stats.getValueByName("DoubleValue").getType());

		//no update in these intervals, the values keep the last sample.
		IntervalRegistry.getInstance().forceUpdateIntervalForTestingPurposes(INTERVAL);
		IntervalRegistry.getInstance().forceUpdateIntervalForTestingPurposes(INTERVAL);
		assertEquals(42L, stats.getValueByName("LongValue").getValueAsLong(INTERVAL));
		assertEquals(7L, stats.getValueByName("IntValue").getValueAsLong(INTERVAL));
		assertEquals(1.5, stats.getValueByName("DoubleValue").getValueAsDouble(INTERVAL), DELTA);
	}

	@Test public void testNullAttributes() throws Exception {
		MBeanStats stats = MBeanStatsFactory.createMBeanStats(server, name, false, 0);
		assertNotNull(stats);
		//value names are kept in lower case. a numeric attribute without value can't be read and is left out.
		assertFalse(stats.getAvailableValueNames().contains("nulllong"));
		//a string attribute without value is kept as "null".
		assertTrue(stats.getAvailableValueNames().contains("nullstring"));
		assertEquals("null", stats.getValueByName("NullString").getValueAsString(null));
	}
}
