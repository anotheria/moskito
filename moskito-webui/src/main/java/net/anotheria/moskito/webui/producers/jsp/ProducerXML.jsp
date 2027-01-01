<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page trimDirectiveWhitespaces="true" %>
<%@ page import="net.anotheria.moskito.core.decorators.value.StatCaptionBean" %>
<%@ page language="java" contentType="text/xml;charset=UTF-8" session="true" %>
<%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="msk" %>
<?xml version="1.0" encoding="UTF-8"?>
<producer id="${e:html(producer.producerId)}">
	<category><msk:write name="producer" property="category" filter="true"/></category>
	<subsystem><msk:write name="producer" property="subsystem" filter="true"/></subsystem>
	<class><msk:write name="producer" property="producerClassName" filter="true"/></class>
	<interval><msk:write name="currentInterval" filter="true"/></interval>
	<timestamp><msk:write name="timestamp" filter="true"/></timestamp>
	<date><msk:write name="timestampAsDate" filter="true"/></date>
	<msk:iterate name="decorators" id="decorator" type="net.anotheria.moskito.webui.shared.bean.StatDecoratorBean">
          <decorator name="<msk:write name="decorator" property="name" filter="true"/>">
          	<msk:iterate name="decorator" property="stats" id="statBean" type="net.anotheria.moskito.webui.shared.bean.StatBean">
          		<method name="<msk:write name="statBean" property="name" filter="true"/>">
          		<msk:define name="decorator" property="captions" type="java.util.List" id="captions"/>
    	      	<msk:iterate name="statBean" property="values" id="value" type="net.anotheria.moskito.core.decorators.value.StatValueAO" indexId="ind"><%
    	      		String tagCaption = ((StatCaptionBean)captions.get(ind.intValue())).getCaption();
				%><value name="<%=tagCaption%>" type="<msk:write name="value" property="type" filter="true"/>"><msk:write name="value" property="value" filter="true"/></value>
	          	</msk:iterate>
	          	</method>
          	</msk:iterate>
          </decorator>
	</msk:iterate>      
</producer>