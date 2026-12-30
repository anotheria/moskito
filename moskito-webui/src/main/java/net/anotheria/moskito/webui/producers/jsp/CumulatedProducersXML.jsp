<%@ page trimDirectiveWhitespaces="true" %>
<%@ page language="java" contentType="text/xml;charset=UTF-8" session="true" %>
<%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano" %>
<?xml version="1.0" encoding="UTF-8"?>
<result>
	<query>CumulatedProducers</query>
	<interval><ano:write name="currentInterval" filter="true"/></interval>
	<timestamp><ano:write name="timestamp" filter="true"/></timestamp>
	<date><ano:write name="timestampAsDate" filter="true"/></date>

	<decorator name="<ano:write name="decorator" property="name" filter="true"/>">
		<stats>
			<ano:iterate name="decorator" property="producers" id="producer" type="net.anotheria.moskito.webui.producers.api.ProducerAO">
				<ano:iterate name="producer" property="lines" id="statLine" type="net.anotheria.moskito.webui.producers.api.StatLineAO">
					<stat name="<ano:write name="statLine" property="statName" filter="true"/>" producerId="<ano:write name="producer" property="producerId" filter="true"/>">
						<values>
							<ano:iterate name="statLine" property="values" id="value" type="net.anotheria.moskito.core.decorators.value.StatValueAO">
								<value name="<ano:write name="value" property="name" filter="true"/>" type="<ano:write name="value" property="type" filter="true"/>">
									<ano:write name="value" property="value" filter="true"/>
								</value>
							</ano:iterate>
						</values>
					</stat>
				</ano:iterate>
			</ano:iterate>

			<ano:present name="decorator" property="cumulatedStat">
				<ano:define id="statLine" name="decorator" property="cumulatedStat" type="net.anotheria.moskito.webui.producers.api.StatLineAO"/>
				<stat name="<ano:write name="statLine" property="statName" filter="true"/>">
					<values>
						<ano:iterate name="statLine" property="values" id="value" type="net.anotheria.moskito.core.decorators.value.StatValueAO">
							<value name="<ano:write name="value" property="name" filter="true"/>" type="<ano:write name="value" property="type" filter="true"/>">
								<ano:write name="value" property="value" filter="true"/>
							</value>
						</ano:iterate>
					</values>
				</stat>
			</ano:present>
		</stats>
	</decorator>
</result>