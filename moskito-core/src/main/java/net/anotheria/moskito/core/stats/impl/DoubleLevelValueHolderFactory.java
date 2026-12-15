package net.anotheria.moskito.core.stats.impl;

import net.anotheria.moskito.core.stats.Interval;

/** Creates interval-registered holders for double-valued level statistics. */
class DoubleLevelValueHolderFactory extends AbstractValueHolderFactory {
	@Override
	protected AbstractValueHolder createValueHolderObject(Interval interval) {
		return new DoubleLevelValueHolder(interval);
	}
}
