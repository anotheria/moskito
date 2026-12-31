<%@ page language="java" contentType="text/xml;charset=UTF-8" session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"
%><?xml version="1.0" encoding="UTF-8"?>
<thresholds>
  <system>
  	<color><ano:write name="systemStatusColor" filter="true"/></color>
  	<state><ano:write name="systemStatus" filter="true"/></state>
  </system>
  <setups>
	<ano:iterate name="infos" type="net.anotheria.moskito.webui.threshold.api.ThresholdDefinitionAO" id="info">
		<setup>
			<id><ano:write name="info" property="id" filter="true"/></id>
			<name><ano:write name="info" property="name" filter="true"/></name>
			<producerName><ano:write name="info" property="producerName" filter="true"/></producerName>
			<statName><ano:write name="info" property="statName" filter="true"/></statName>
			<valueName><ano:write name="info" property="valueName" filter="true"/></valueName>
			<intervalName><ano:write name="info" property="intervalName" filter="true"/></intervalName>
			<descriptionString><ano:write name="info" property="descriptionString" filter="true"/></descriptionString>
			<guards><ano:iterate name="info" property="guards" id="guard" type="java.lang.String"><guard><ano:write name="guard" filter="true"/></guard></ano:iterate></guards>
		</setup>
		</ano:iterate>
	</setups>
	<thresholds>
	<ano:iterate name="thresholds" type="net.anotheria.moskito.webui.threshold.api.ThresholdStatusAO" id="threshold" indexId="index">
	<threshold>
		<setup>setup<ano:write name="threshold" property="id" filter="true"/></setup>
		<color><ano:write name="threshold" property="colorCode" filter="true"/></color>
		<status><ano:write name="threshold" property="status" filter="true"/></status>
		<value><ano:write name="threshold" property="value" filter="true"/></value>
		<change><ano:write name="threshold" property="change" filter="true"/></change>
		<timestamp><ano:write name="threshold" property="timestamp" filter="true"/></timestamp>
		<description><ano:write name="threshold" property="description" filter="true"/></description>
	</threshold>
	</ano:iterate>
	</thresholds>
	<alerts>
	<ano:iterate name="alerts" type="net.anotheria.moskito.webui.threshold.api.ThresholdAlertAO" id="alert" indexId="index">
		<alert>
			<timestamp><ano:write name="alert" property="timestamp" filter="true"/></timestamp>
			<name><ano:write name="alert" property="name" filter="true"/></name>
			<oldStatus><ano:write name="alert" property="oldStatus" filter="true"/></oldStatus>
			<newStatus><ano:write name="alert" property="newStatus" filter="true"/></newStatus>
			<oldValue><ano:write name="alert" property="oldValue" filter="true"/></oldValue>
			<newValue><ano:write name="alert" property="newValue" filter="true"/></newValue>
		</alert>
	</ano:iterate>
	</alerts>
</thresholds>
	