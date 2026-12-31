<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8" session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="msk"
%><% String currentCategory = (String)request.getAttribute("currentCategory");%>
<msk:iterate name="categories" id="category" type="net.anotheria.moskito.webui.producers.api.UnitCountAO">
	<option value="mskShowProducersByCategory?pCategory=<msk:write name="category" property="unitName" filter="true"/>" <msk:equal name="category" property="unitName" value="<%=currentCategory%>">selected="selected"</msk:equal>>		
		<msk:write name="category" property="unitName" filter="true"/><msk:notEqual name="category" property="unitCount" value="0">(<msk:write name="category" property="unitCount" filter="true"/>)</msk:notEqual>		
	</option>
</msk:iterate>
