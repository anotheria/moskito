<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %>    <%@ page import="net.anotheria.moskito.core.decorators.value.StatCaptionBean"%><%@ page language="java" contentType="application/json;charset=UTF-8" session="true"
    %><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"
    %>{
	query: "AllProducers",
	interval: "${e:js(currentInterval)}",
	timestamp: "${e:js(timestamp)}",
	date: "${e:js(timestampAsDate)}", 
    <ano:iterate type="net.anotheria.moskito.webui.shared.bean.ProducerDecoratorBean" id="decorator" name="decorators"><ano:define name="decorator" property="captions" type="java.util.List" id="captions"/>
    "${e:js(decorator.name)}" : {
		<ano:iterate name="decorator" property="producers" id="producer" type="net.anotheria.moskito.webui.producers.api.ProducerAO">
		          "${e:js(producer.producerId)}": {
		            category: "${e:js(producer.category)}",
					subsystem: "${e:js(producer.subsystem)}",
					class: "${e:js(producer.producerClassName)}",
		            values: [
					<ano:iterate name="producer" property="firstStatsValues" id="value" type="net.anotheria.moskito.core.decorators.value.StatValueAO" indexId="ind"><%
						String tagCaption = ((StatCaptionBean)captions.get(ind.intValue())).getCaption();
					%>
					{
						name: "<%=tagCaption%>",
						type: "${e:js(value.type)}",
						value: "${e:js(value.value)}" 
					}, 
					</ano:iterate>
		            ]}
	            }
				</ano:iterate>      
            }
		  </ano:iterate>

		chartdata: [
			<ano:iterate type="net.anotheria.moskito.webui.shared.bean.GraphDataBean" id="graph" name="graphDatas">
			{
				name: "${e:js(graph.caption)}",
				id: "${e:js(graph.jsVariableName)}",
				values: [
				<ano:iterate name="graph" property="values" id="value" type="net.anotheria.moskito.webui.shared.bean.GraphDataValueBean">
					name: "${e:js(value.name)}",
					value: "${e:js(value.value)}"
				</ano:iterate>	
				],
			}
			</ano:iterate> 
		]


    }
