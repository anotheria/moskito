package net.anotheria.moskito.webui.shared.csrf;

/**
 * Marker for MoSKito Inspect actions that change state (configuration, thresholds, accumulators, dashboards,
 * tracers, connections, kill switches and so on). Requests to these actions are checked by {@link CsrfGuard}
 * and refused when they come from another site.
 * <p>
 * Plugin actions that change state should implement this interface too.
 */
public interface StateChangingAction {
}
