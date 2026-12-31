package net.anotheria.moskito.webui.tracers.action;

import net.anotheria.moskito.webui.shared.csrf.StateChangingAction;
import net.anotheria.maf.action.ActionCommand;
import net.anotheria.maf.action.ActionMapping;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Removes a single tracer.
 *
 * @author lrosenberg
 * @since 05.05.15 17:09
 */
public class RemoveTracerAction extends BaseTracersAction implements StateChangingAction {
	@Override
	public ActionCommand execute(ActionMapping actionMapping, HttpServletRequest httpServletRequest, HttpServletResponse httpServletResponse) throws Exception {
		String tracerId = httpServletRequest.getParameter(PARAM_TRACER_ID);
		getTracerAPI().removeTracer(tracerId);
		return actionMapping.redirect();
	}
}
