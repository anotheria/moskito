package net.anotheria.moskito.webui.accumulators.action;

import net.anotheria.moskito.webui.shared.csrf.StateChangingAction;
import net.anotheria.anoplass.api.APIException;
import net.anotheria.maf.action.ActionCommand;
import net.anotheria.maf.action.ActionMapping;
import net.anotheria.moskito.webui.accumulators.api.AccumulatorPO;
import net.anotheria.moskito.webui.accumulators.api.AccumulatorPOHelper;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * This action creates a new accumulator.
 * @author lrosenberg
 */
public class CreateAccumulatorAction extends BaseAccumulatorsAction implements StateChangingAction {
	@Override
	public ActionCommand execute(ActionMapping mapping, HttpServletRequest req, HttpServletResponse res) throws APIException{
		AccumulatorPO po = AccumulatorPOHelper.fromHttpServletRequest(req);
		getAccumulatorAPI().createAccumulator(po);
		return mapping.redirect().addParameter("newAccumulator", po.getName()).addParameter("pProducerId", po.getProducerId());
	}
}
