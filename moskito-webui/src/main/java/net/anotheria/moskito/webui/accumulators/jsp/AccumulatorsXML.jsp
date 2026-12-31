<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/xml;charset=UTF-8" session="false" isELIgnored="false"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"
%><?xml version="1.0" encoding="UTF-8"?>
<accumulators>
    <ano:iterate name="accumulators" type="net.anotheria.moskito.webui.accumulators.api.AccumulatorDefinitionAO" id="accumulator">
        <accumulator>
            <id>${e:html(accumulator.id)}</id>
            <name>${e:html(accumulator.name)}</name>
            <path>${e:html(accumulator.path)}</path>
            <numberOfValues>${e:html(accumulator.numberOfValues)}</numberOfValues>
            <lastValueTimestamp>${e:html(accumulator.lastValueTimestamp)}</lastValueTimestamp>
        </accumulator>
    </ano:iterate>
</accumulators>
