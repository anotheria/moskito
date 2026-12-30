<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8" session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="msk" 
%><msk:define name="moskito.CurrentUnit" property="unitName" id="currentUnit" toScope="page" type="java.lang.String"/>
<msk:iterate name="units" id="unit" type="net.anotheria.moskito.webui.shared.bean.UnitBean">
	<option value="<msk:write name="linkToCurrentPage" filter="true"/>&amp;pUnit=<msk:write name="unit" property="unitName" filter="true"/>" <msk:equal name="unit" property="unitName" value="<%=currentUnit%>">selected="selected"</msk:equal>>		
		<msk:write name="unit" property="unitName" filter="true"/>		
	</option>
</msk:iterate>
