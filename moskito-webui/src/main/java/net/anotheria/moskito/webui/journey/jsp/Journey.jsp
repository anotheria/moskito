<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8"	session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"
%>
<%@ taglib prefix="mos" uri="http://www.moskito.org/inspect/tags" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" xmlns="http://www.w3.org/1999/html">
<jsp:include page="../../shared/jsp/Header.jsp" flush="false"/>
<section id="main">
    <jsp:include page="../../shared/jsp/Alerts.jsp"/>

    <div class="content">
        <div class="box">
            <div class="box-title">
                <a class="accordion-toggle tooltip-bottom" title="Close/Open" data-toggle="collapse" href="#collapse2"><i class="fa fa-caret-down"></i></a>
                <h3 class="pull-left">
                    <mos:deepLink  href="mskShowJourneys">Journeys</mos:deepLink > :: ${e:html(journey.name)}
                </h3>
                <div class="box-right-nav">
                    <a href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                </div>
            </div>
            <p class="paddner">JourneyName: <b>${e:html(journey.name)}</b>, Created: <b>${e:html(journey.created)}</b>, Active: <b>${e:html(journey.active)}</b>, Calls: <b>${e:html(journey.numberOfCalls)}</b>, Last Activity <b>${e:html(journey.lastActivity)}</b></p>
            <div id="collapse2" class="box-content accordion-body collapse in">

                <table class="table table-striped tablesorter">
                    <thead>
                    <tr>
                        <th># <i class="fa fa-caret-down"></i></th>
                        <th>Url</th>
                        <th>Date <i class="fa fa-caret-down"></i></th>
                        <th>Steps <i class="fa fa-caret-down"></i></th>
                        <th>Duration <i class="fa fa-caret-down"></i></th>
                    </tr>
                    </thead>
                    <tbody>
                    <ano:iterate name="calls" type="net.anotheria.moskito.webui.journey.api.JourneySingleTracedCallAO" id="tracedCall" indexId="index">
                        <tr>
                            <td>${e:html(index)}</td>
                            <td>
                                <mos:deepLink  href="mskShowJourneyCall?pJourneyName=${e:url(journey.name)}&pPos=${e:url(index)}">
                                    ${e:html(tracedCall.name)}
                                </mos:deepLink >
                            </td>
                            <td>${e:html(tracedCall.date)}</td>
                            <td>${e:html(tracedCall.containedSteps)}</td>
                            <td>${e:html(tracedCall.duration)}<ano:iF test="${tracedCall.running}"> <i title="The call is still running, the duration is the time so far.">running</i></ano:iF></td>

                        </tr>
                    </ano:iterate>
                    </tbody>
                </table>
            </div>
        </div>

    </div>

<jsp:include page="../../shared/jsp/Footer.jsp" flush="false"/>
</section>
</body>
</html>