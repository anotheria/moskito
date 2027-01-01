<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="application/json;charset=UTF-8" session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"
%>{
<ano:present name="data">
	"data":  [<ano:iterate name="data" id="value" indexId="i"><ano:notEqual name="i" value="0">,</ano:notEqual>${e:json(value)}</ano:iterate>];
	"accNames": [<ano:iterate name="accNames" type="java.lang.String" id="name" indexId="i"><ano:notEqual name="i" value="0">,</ano:notEqual>"${e:js(name)}"</ano:iterate>], 
</ano:present>
	
	"accumulators": [
		<ano:iterate name="accumulators" type="net.anotheria.moskito.webui.accumulators.api.AccumulatorDefinitionAO" id="accumulator" indexId="index">
		<ano:notEqual name="index" value="0">,</ano:notEqual>
		{
		"id": "${e:js(accumulator.id)}",
		"name": "${e:js(accumulator.name)}",
		"path": "${e:js(accumulator.path)}",
		"values": "${e:js(accumulator.numberOfValues)}",
		"lasttimestamp": "${e:js(accumulator.lastValueTimestamp)}"
		}
		</ano:iterate>]
}