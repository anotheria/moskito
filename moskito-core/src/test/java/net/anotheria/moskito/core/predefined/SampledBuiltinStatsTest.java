package net.anotheria.moskito.core.predefined;

import net.anotheria.moskito.core.stats.Interval;
import net.anotheria.moskito.core.stats.impl.IntervalRegistry;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

/**
 * Sampled built-in stats have to keep their last sample in an interval without a sample (issue #332).
 */
public class SampledBuiltinStatsTest {

	private static final String INTERVAL = "1m";
	private static final double DELTA = 0.0001;

	private static Interval[] intervals(){
		return new Interval[]{IntervalRegistry.getInstance().getInterval(INTERVAL)};
	}

	private static void rollover(){
		IntervalRegistry.getInstance().forceUpdateIntervalForTestingPurposes(INTERVAL);
	}

	@Test public void testThreadCountStatsKeepValuesInIntervalWithoutSample(){
		ThreadCountStats stats = new ThreadCountStats(intervals());
		stats.update(500, 10, 40);
		rollover();
		//no sample in this interval, e.g. the updater was late under load.
		rollover();
		assertEquals(40, stats.getCurrent(INTERVAL));
		assertEquals(40, stats.getMinCurrent(INTERVAL), "min should start at the last sample");
		assertEquals(40, stats.getMaxCurrent(INTERVAL), "max should start at the last sample");
		assertEquals(500, stats.getStarted(INTERVAL));
		assertEquals(10, stats.getDaemon(INTERVAL));
	}

	@Test public void testThreadCountStatsMinMaxWithinInterval(){
		ThreadCountStats stats = new ThreadCountStats(intervals());
		stats.update(1, 1, 50);
		rollover();
		stats.update(1, 1, 30);
		stats.update(1, 1, 35);
		rollover();
		assertEquals(30, stats.getMinCurrent(INTERVAL));
		assertEquals(35, stats.getMaxCurrent(INTERVAL), "max must not report the value from the previous interval");
		assertEquals(30, stats.getMinCurrent(null));
		assertEquals(50, stats.getMaxCurrent(null));
	}

	@Test public void testThreadStateStatsKeepValuesInIntervalWithoutSample(){
		ThreadStateStats stats = new ThreadStateStats("RUNNABLE", intervals());
		stats.updateCurrentValue(7);
		rollover();
		rollover();
		assertEquals(7, stats.getCurrent(INTERVAL));
		assertEquals(7, stats.getMin(INTERVAL));
		assertEquals(7, stats.getMax(INTERVAL));
	}

	@Test public void testThreadStateStatsBeforeFirstSample(){
		ThreadStateStats stats = new ThreadStateStats("RUNNABLE", intervals());
		assertEquals(0, stats.getMin(null), "min must not show Long.MAX_VALUE before the first sample");
		assertEquals(0, stats.getMax(null), "max must not show Long.MIN_VALUE before the first sample");
	}

	@Test public void testRuntimeStatsKeepValuesInIntervalWithoutSample(){
		RuntimeStats stats = new RuntimeStats("Runtime", intervals());
		stats.update("proc", 1000L, 2000L);
		rollover();
		rollover();
		assertEquals(1000L, stats.getStartTime(INTERVAL));
		assertEquals(2000L, stats.getUptime(INTERVAL));
	}

	@Test public void testOSStatsKeepValuesInIntervalWithoutSample(){
		OSStats stats = new OSStats("OS", intervals());
		stats.update(100, 4096, 300L, 900L, 5000L, 8, 0.25, 0.5);
		rollover();
		rollover();
		assertEquals(100, stats.getOpenFiles(INTERVAL));
		assertEquals(100, stats.getMinOpenFiles(INTERVAL));
		assertEquals(100, stats.getMaxOpenFiles(INTERVAL));
		assertEquals(4096, stats.getMaxSupportedOpenFiles(INTERVAL));
		assertEquals(300L, stats.getFreePhysicalMemory(INTERVAL));
		assertEquals(900L, stats.getTotalPhysicalMemory(INTERVAL));
		assertEquals(5000L, stats.getProcessTotalCPUTime(INTERVAL));
		assertEquals(8, stats.getProcessors(INTERVAL));
		assertEquals(25.0, stats.getProcessCpuLoad(INTERVAL), DELTA, "cpu load is a level too");
		assertEquals(50.0, stats.getSystemCpuLoad(INTERVAL), DELTA);
		//cpu time is a per-interval amount, no cpu time was measured in the interval without a sample.
		assertEquals(0L, stats.getProcessCPUTime(INTERVAL));
	}

	@Test public void testOSStatsCpuTimeIsPerInterval(){
		OSStats stats = new OSStats("OS", intervals());
		stats.update(1, 1, 1L, 1L, 5000L, 1, 0, 0);
		rollover();
		stats.update(1, 1, 1L, 1L, 7000L, 1, 0, 0);
		rollover();
		assertEquals(2000L, stats.getProcessCPUTime(INTERVAL));
		assertEquals(7000L, stats.getProcessTotalCPUTime(INTERVAL));
	}

	@Test public void testOSStatsOpenFilesMinMaxWithinInterval(){
		OSStats stats = new OSStats("OS", intervals());
		stats.update(200, 1, 1L, 1L, 1L, 1, 0, 0);
		rollover();
		stats.update(120, 1, 1L, 1L, 1L, 1, 0, 0);
		stats.update(150, 1, 1L, 1L, 1L, 1, 0, 0);
		rollover();
		assertEquals(120, stats.getMinOpenFiles(INTERVAL));
		assertEquals(150, stats.getMaxOpenFiles(INTERVAL));
	}

	@Test public void testGlobalRequestProcessorMaxTimeIsALevel(){
		//uses the default intervals, which contain 1m.
		GlobalRequestProcessorStats stats = new GlobalRequestProcessorStats("http");
		stats.update(10, 250, 0, 0, 0, 0);
		rollover();
		stats.update(20, 250, 0, 0, 0, 0);
		rollover();
		//the peak processing time, not its change between two samples.
		assertEquals(250, stats.getMaxTime(INTERVAL));
		//the request count stays a per-interval amount.
		assertEquals(10, stats.getRequestCount(INTERVAL));
	}
}
