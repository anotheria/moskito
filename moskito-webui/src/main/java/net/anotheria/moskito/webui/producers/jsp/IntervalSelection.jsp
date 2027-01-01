<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8" session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano" 
%>
<ano:define name="currentInterval" id="currentInterval" toScope="page" type="java.lang.String"/>
<ano:iterate name="intervals" id="interval" type="net.anotheria.moskito.webui.shared.api.IntervalInfoAO">
	<option value="<ano:write name="linkToCurrentPage" filter="true"/>&amp;pInterval=<ano:write name="interval" property="name" filter="true"/>" <ano:equal name="interval" property="name" value="<%=currentInterval%>">selected="selected"</ano:equal>>		
			<ano:write name="interval" property="name" filter="true"/>		
	</option>
</ano:iterate>
