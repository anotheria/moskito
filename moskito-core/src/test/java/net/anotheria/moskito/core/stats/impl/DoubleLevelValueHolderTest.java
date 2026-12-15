package net.anotheria.moskito.core.stats.impl;

import net.anotheria.moskito.core.stats.Interval;
import net.anotheria.moskito.core.stats.StatValueTypes;
import net.anotheria.moskito.core.stats.TypeAwareStatValue;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class DoubleLevelValueHolderTest {

	private static final double DELTA = 0.0001;

	@Test public void testKeepsLevelAcrossIntervalUpdates(){
		DoubleLevelValueHolder h = new DoubleLevelValueHolder(null);
		h.setValueAsDouble(12.5);
		h.intervalUpdated(null);
		assertEquals(12.5, h.getValueAsDouble(), DELTA);
		assertEquals(12.5, h.getCurrentValueAsDouble(), DELTA, "the current value must not be reset");

		//no value set in this interval.
		h.intervalUpdated(null);
		assertEquals(12.5, h.getValueAsDouble(), DELTA);
	}

	@Test public void testPlainDoubleStillResets(){
		DoubleValueHolder h = new DoubleValueHolder(null);
		h.setValueAsDouble(12.5);
		h.intervalUpdated(null);
		h.intervalUpdated(null);
		assertEquals(0.0, h.getValueAsDouble(), DELTA);
	}

	@Test public void testFactoryCreatesDoubleLevel(){
		Interval interval = IntervalRegistry.getInstance().getInterval("1m");
		TypeAwareStatValue value = StatValueFactory.createStatValue(StatValueTypes.DOUBLE_LEVEL, "load", new Interval[]{interval});
		assertEquals(StatValueTypes.DOUBLE_LEVEL, value.getType());
		value.setValueAsDouble(3.5);
		IntervalRegistry.getInstance().forceUpdateIntervalForTestingPurposes("1m");
		IntervalRegistry.getInstance().forceUpdateIntervalForTestingPurposes("1m");
		assertEquals(3.5, value.getValueAsDouble("1m"), DELTA);
	}
}
