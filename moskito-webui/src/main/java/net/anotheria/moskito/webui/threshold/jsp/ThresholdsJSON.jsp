<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="application/json;charset=UTF-8" session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"
%>{
"system": {
	"color": "${e:js(systemStatusColor)}",
	"state": "${e:js(systemStatus)}"
},
"setups":[<%--
	--%><ano:iterate name="infos" type="net.anotheria.moskito.webui.threshold.api.ThresholdDefinitionAO" id="info" indexId="i"><%--
	--%><ano:notEqual name="i" value="0">,</ano:notEqual>${e:js(value)}
	{
	 	"id": "${e:js(info.id)}",
		"name": "${e:js(info.name)}",
		"producerName": "${e:js(info.producerName)}",
		"statName": "${e:js(info.statName)}",
		"valueName": "${e:js(info.valueName)}",
		"intervalName": "${e:js(info.intervalName)}",
		"descriptionString": "${e:js(info.descriptionString)}",
		"guards": [<ano:iterate name="info" property="guards" id="guard" type="java.lang.String">"${e:js(guard)}",</ano:iterate>""]
	}<%--
--%></ano:iterate>],
"thresholds":[
	<ano:iterate name="thresholds" type="net.anotheria.moskito.webui.threshold.api.ThresholdStatusAO" id="threshold" indexId="i">
		<ano:notEqual name="i" value="0">,</ano:notEqual>${e:js(value)}
	{
		"setup": "setup${e:js(threshold.id)}",
		"color": "${e:js(threshold.colorCode)}",
		"status": "${e:js(threshold.status)}",
		"value": "${e:js(threshold.value)}",
		"change": "${e:js(threshold.change)}", 
		"timestamp": "${e:js(threshold.timestamp)}", 
		"description": "${e:js(threshold.description)}"
	}
	</ano:iterate>],
"alerts": [
	<ano:iterate name="alerts" type="net.anotheria.moskito.webui.threshold.api.ThresholdAlertAO" id="alert" indexId="i">
		<ano:notEqual name="i" value="0">,</ano:notEqual>${e:js(value)}
	{
		"timestamp": "${e:js(alert.timestamp)}",
		"name": "${e:js(alert.name)}",
		"oldStatus": "${e:js(alert.oldStatus)}",
		"newStatus": "${e:js(alert.newStatus)}",
		"oldValue": "${e:js(alert.oldValue)}",
		"newValue": "${e:js(alert.newValue)}"
	}
	</ano:iterate>]
}