<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8" session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"
%>
<%@ taglib prefix="mos" uri="http://www.moskito.org/inspect/tags" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<jsp:include page="../../shared/jsp/Header.jsp" flush="false"/>
<section id="main">
    <jsp:include page="../../shared/jsp/Alerts.jsp"/>

    <ano:notPresent name="journeysPresent">
        <div class="alert alert-success alert-dismissable">
            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">&times;</button>
            You have no journeys yet, you can start a journey by following the instructions below or programmatically.
        </div>
    </ano:notPresent>


    <div class="content">

        <script type="text/javascript">
            function new_journey(name){
                var link = "${e:js(new_journey_url)}"+name;
                window.open(link );
                //force reload
                location.href = location.href;
            }

            function stop_journey(name){
                var link = "${e:js(stop_journey_url)}"+name;
                window.open(link);
                //force reload
                location.href = location.href;
            }
        </script>

        <div class="box">
            <div class="box-title">
                <h3 class="pull-left">
                    Journeys
                </h3>
                <div class="box-right-nav">
                    <a href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                </div>
            </div>
            <div class="box-content">
                <div class="paddner">
                    <div class="jour-left form-inline">
                        <p>To start a new journey now enter the name for the journey</p>
                        <div class="form-group">
                            <form name="NEWJOURNEY">
                            <input type="text" name="name" class="form-control" placeholder="Enter Name">
                            <button class="btn btn-success" onclick="new_journey(document.NEWJOURNEY.name.value); return false">Start</button>
                            </form>
                        </div>
                    </div>
                    <div class="jour-right">
                        <p>To record a new journey add <span class="text-green">mskJourney=start&mskJourneyName=JOURNEY_NAME</span> to any url on this server.</p>
                        <p>To stop journey recording add <span class="text-green">mskJourney=stop&mskJourneyName=JOURNEY_NAME</span> to any url on this server.</p>
                    </div>
                </div>
            </div>
        </div>

        <ano:present name="journeysPresent">
        <div class="box">
            <div class="box-title">
                <h3 class="pull-left">
                    Recorded journeys.
                </h3>
                <div class="box-right-nav">
                    <a href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                </div>
            </div>
            <div class="box-content">
                <table class="table table-striped tablesorter">
                    <thead>
                    <tr>
                        <th>Journey <i class="fa fa-caret-down"></i></th>
                        <th>Started <i class="fa fa-caret-down"></i></th>
                        <th>Last activity <i class="fa fa-caret-down"></i></th>
                        <th>Calls <i class="fa fa-caret-down"></i></th>
                        <th>Active <i class="fa fa-caret-down"></i></th>
                        <th class="th-actions">&nbsp;</th>
                    </tr>
                    </thead>
                    <tbody>
                    <ano:iterate name="journeys" type="net.anotheria.moskito.webui.journey.api.JourneyListItemAO" id="journey" indexId="index">
                        <tr>
                            <td><mos:deepLink  class="tooltip-bottom" title="Show steps in journey ${journey.name}" href="mskShowJourney?pJourneyName=${e:url(journey.name)}">${e:html(journey.name)}</mos:deepLink ></td>
                            <td>${e:html(journey.created)}</td>
                            <td>${e:html(journey.lastActivity)}</td>
                            <td>${e:html(journey.numberOfCalls)}</td>
                            <td>${e:html(journey.active)}&nbsp;
                                <ano:equal name="journey" property="active" value="true">&nbsp;(<a href="#" onclick="stop_journey('${e:js(journey.name)}')">stop</a>)</ano:equal>
                            </td>

                            <td>
                                <mos:deepLink  class="action-icon delete-icon tooltip-bottom" title="" data-original-title="Delete ${journey.name}" href="mskDeleteJourney?pJourneyName=${e:url(journey.name)}"><i class="fa fa-ban"></i></mos:deepLink >
                                <mos:deepLink  class="action-icon show-icon tooltip-bottom" title="" data-original-title="Show steps in journey ${journey.name}"  href="mskShowJourney?pJourneyName=${e:url(journey.name)}"><i class="fa fa-search"></i></mos:deepLink >
                                <mos:deepLink  class="action-icon show-icon tooltip-bottom" title="" data-original-title="Analyze journey by method ${journey.name}"  href="mskAnalyzeJourneyByMethod?pJourneyName=${e:url(journey.name)}"><i class="fa fa-search-plus"></i></mos:deepLink >
                                <mos:deepLink  class="action-icon show-icon tooltip-bottom" title="" data-original-title="Analyze journey ${journey.name}"  href="mskAnalyzeJourney?pJourneyName=${e:url(journey.name)}"><i class="fa fa-search-plus"></i></mos:deepLink >

                            </td>

                        </tr>
                    </ano:iterate>
                    </tbody>
                </table>
            </div>
        </div>
        </ano:present>

    </div>

    <jsp:include page="../../shared/jsp/Footer.jsp" flush="false"/>
</section>
</body>
</html>