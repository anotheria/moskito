package net.anotheria.moskito.webui.journey.action;

import net.anotheria.moskito.webui.shared.csrf.StateChangingAction;
import net.anotheria.anoplass.api.APIException;
import net.anotheria.maf.action.ActionCommand;
import net.anotheria.maf.action.ActionMapping;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Deletes a journey.
 *
 * @author lrosenberg
 * @since 22.05.14 09:14
 */
public class DeleteJourneyAction extends BaseJourneyAction implements StateChangingAction {

	@Override
	public ActionCommand execute(ActionMapping mapping, HttpServletRequest req, HttpServletResponse res) throws APIException {

		String journeyName = req.getParameter("pJourneyName");
		getJourneyAPI().deleteJourney(journeyName);
		return mapping.redirect();
	}


}