package net.anotheria.moskito.webui.threads.action;

import net.anotheria.moskito.webui.shared.csrf.StateChangingAction;
import net.anotheria.maf.action.ActionCommand;
import net.anotheria.maf.action.ActionMapping;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Starts a new thread for testing purposes of the thread history.
 */
public class StartThreadAction extends ThreadsHistoryAction implements StateChangingAction {

	@Override
	public ActionCommand execute(ActionMapping mapping,HttpServletRequest req, HttpServletResponse res) throws Exception {
		
		getThreadAPI().startTestThread();
		
		
		return super.execute(mapping, req, res);
	}

}
