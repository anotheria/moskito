<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page trimDirectiveWhitespaces="true" %>
<%@ page import="net.anotheria.moskito.core.decorators.value.StatCaptionBean"%>
<%@ page language="java" contentType="application/json;charset=UTF-8" session="true"%>
<%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"%>
{
    "query": "Producer",
    "interval": "${e:js(currentInterval)}",
    "timestamp": "${e:js(timestamp)}",
    "date": "${e:js(timestampAsDate)}",

    "producerId": "${e:js(producer.producerId)}",
    "category": "${e:js(producer.category)}",
    "subsystem": "${e:js(producer.subsystem)}",
    "class": "${e:js(producer.producerClassName)}",

    "stats": [
        <ano:iterate name="decorators" id="decorator" type="net.anotheria.moskito.webui.shared.bean.StatDecoratorBean" lastId="isLastDecorator">
            <ano:iterate name="decorator" property="stats" id="statBean" type="net.anotheria.moskito.webui.shared.bean.StatBean" lastId="isLastStat">
            {
                "name": "${e:js(statBean.name)}",
                "values": [
                <ano:define name="decorator" property="captions" type="java.util.List" id="captions" />
                <ano:iterate name="statBean" property="values" id="value" type="net.anotheria.moskito.core.decorators.value.StatValueAO" indexId="ind" lastId="isLastValue">
                    {
                        "name": "<%= ((StatCaptionBean)captions.get(ind.intValue())).getCaption() %>",
                        "type": "${e:js(value.type)}",
                        "value": "${e:js(value.value)}"
                    }<ano:iF test="${!isLastValue}">,</ano:iF>
                </ano:iterate>
                ]
            }<ano:iF test="${!isLastStat || !isLastDecorator}">,</ano:iF>
            </ano:iterate>
        </ano:iterate>
    ]
}
