<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8" session="true"%>
<%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="msk"%><% 
String currentSubsystem = (String)request.getAttribute("currentSubsystem");
%><msk:iterate name="subsystems" id="subsystem" type="net.anotheria.moskito.webui.producers.api.UnitCountAO">
	<option value="mskShowProducersBySubsystem?pSubsystem=<msk:write name="subsystem" property="unitName" filter="true"/>" <msk:equal name="subsystem" property="unitName" value="<%=currentSubsystem%>">selected="selected"</msk:equal>>		
			<msk:write name="subsystem" property="unitName" filter="true"/><msk:notEqual name="subsystem" property="unitCount" value="0">(<msk:write name="subsystem" property="unitCount" filter="true"/>)</msk:notEqual>		
	</option>
</msk:iterate>
