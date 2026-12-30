<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page trimDirectiveWhitespaces="true" %>
<%@ page language="java" contentType="application/json;charset=UTF-8" session="true"%>
<%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"%>
{
    "query": "CumulatedProducers",
    "interval": "${e:js(currentInterval)}",
    "timestamp": "${e:js(timestamp)}",
    "date": "${e:js(timestampAsDate)}",

    "decorator": {
        "name": "${e:js(decorator.name)}",
        "stats": [
            <ano:iterate name="decorator" property="producers" id="producer" type="net.anotheria.moskito.webui.producers.api.ProducerAO" lastId="isLastProducer">
            <ano:iterate name="producer" property="lines" id="statLine" type="net.anotheria.moskito.webui.producers.api.StatLineAO" lastId="isLastStat">
            {
                "name": "${e:js(statLine.statName)}",
                "producerId": "${e:js(producer.producerId)}",
                "values": [
                    <ano:iterate name="statLine" property="values" id="value" type="net.anotheria.moskito.core.decorators.value.StatValueAO" lastId="isLastValue">
                    {
                        "name": "${e:js(value.name)}",
                        "type": "${e:js(value.type)}",
                        "value": "${e:js(value.value)}"
                    }<ano:iF test="${!isLastValue}">,</ano:iF>
                    </ano:iterate>
                ]
            }<ano:iF test="${!isLastStat || !isLastProducer || decorator.cumulatedStat != null}">,</ano:iF>
            </ano:iterate>
            </ano:iterate>

            <ano:present name="decorator" property="cumulatedStat">
            <ano:define id="statLine" name="decorator" property="cumulatedStat" type="net.anotheria.moskito.webui.producers.api.StatLineAO"/>
            {
                "name": "${e:js(statLine.statName)}",
                "values": [
                    <ano:iterate name="statLine" property="values" id="value" type="net.anotheria.moskito.core.decorators.value.StatValueAO" lastId="isLastValue">
                    {
                        "name": "${e:js(value.name)}",
                        "type": "${e:js(value.type)}",
                        "value": "${e:js(value.value)}"
                    }<ano:iF test="${!isLastValue}">,</ano:iF>
                    </ano:iterate>
                ]
            }
            </ano:present>
        ]
    }
}
