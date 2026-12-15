package net.anotheria.moskito.core.stats.impl;

import net.anotheria.moskito.core.stats.Interval;

/** A double-valued gauge that keeps its current level across interval updates. */
class DoubleLevelValueHolder extends DoubleValueHolder {
	DoubleLevelValueHolder(Interval interval) {
		super(interval);
	}

	@Override
	public void intervalUpdated(Interval caller) {
		updateLastValueFromCurrent();
	}

	@Override
	public String toString() {
		return getClass().getSimpleName() + " L " + getValueAsDouble() + " / " + getCurrentValueAsDouble();
	}
}
