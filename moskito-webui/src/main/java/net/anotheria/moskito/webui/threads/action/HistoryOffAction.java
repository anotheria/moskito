package net.anotheria.moskito.webui.threads.action;

import net.anotheria.moskito.webui.shared.csrf.StateChangingAction;
import net.anotheria.maf.action.ActionCommand;
import net.anotheria.maf.action.ActionMapping;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Switches the history off.
 */
public class HistoryOffAction extends ThreadsHistoryAction implements StateChangingAction {

	@Override
	public ActionCommand execute(ActionMapping mapping, HttpServletRequest req, HttpServletResponse res) throws Exception {
		getThreadAPI().deactivateHistory();
		return super.execute(mapping, req, res);
	}

}
