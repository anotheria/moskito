<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8"	session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"
%><%@ taglib prefix="mos" uri="http://www.moskito.org/inspect/tags"
%><!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" xmlns="http://www.w3.org/1999/html">

<jsp:include page="../../shared/jsp/Header.jsp" flush="false"/>

<section id="main">
    <jsp:include page="../../shared/jsp/Alerts.jsp"/>

    <div class="content">

        <ano:iterate name="categories" type="net.anotheria.moskito.webui.topproducers.api.CategoryTopProducersAO" id="category" indexId="catindex">
        <div class="box">
            <div class="box-title">
                <a class="accordion-toggle tooltip-bottom" title="Close/Open" data-toggle="collapse" href="#collapse-${e:html(category.category)}"><i class="fa fa-caret-down"></i></a>
                <h3 class="pull-left">
                    ${e:html(category.category)}
                </h3>
                <div class="box-right-nav">
                    <a onclick="showTopProducersHelpModal('${e:js(category.category)}');return false;" href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                </div>
            </div>
            <div id="collapse-${e:html(category.category)}" class="box-content accordion-body collapse in">
                <table class="table table-striped tablesorter">
                    <thead>
                    <tr>
                        <th>#</th>
                        <th>Producer <i class="fa fa-caret-down"></i></th>
                        <th>Category <i class="fa fa-caret-down"></i></th>
                        <th>Subsystem <i class="fa fa-caret-down"></i></th>
                        <th>Total Score <i class="fa fa-caret-down"></i></th>
                        <th>Average Score<i class="fa fa-caret-down"></i></th>
                        <th>Avg Share % <i class="fa fa-caret-down"></i></th>
                        <th>Top Score<i class="fa fa-caret-down"></i></th>
                        <th>Last Score<i class="fa fa-caret-down"></i></th>
                        <th>Intervals <i class="fa fa-caret-down"></i></th>
                    </tr>
                    </thead>
                    <tbody>
                    <ano:iterate name="category" property="producers" type="net.anotheria.moskito.webui.topproducers.api.TopProducerAO" id="producer" indexId="index">
                    <tr>
                        <td>${e:html(index + 1)}</td>
                        <td><mos:deepLink  href="mskShowProducer?pProducerId=${e:url(producer.producerId)}" class="tooltip-bottom" title="Show details for producer ${producer.producerId}">${e:html(producer.producerId)}</mos:deepLink ></td>
                        <td>${e:html(producer.producerCategory)}</td>
                        <td>${e:html(producer.producerSubsystem)}</td>
                        <td>${e:html(producer.cumulatedScore)}</td>
                        <td>${e:html(producer.averageScore)}</td>
                        <td>${e:html(producer.averageSharePercent)}</td>
                        <td>${e:html(producer.topScore)}</td>
                        <td>${e:html(producer.lastScore)}</td>
                        <td>${e:html(producer.scoreCount)}</td>
                    </tr>
                    </ano:iterate>
                    </tbody>
                </table>
            </div>
        </div>
        </ano:iterate>

    </div>

    <jsp:include page="../../shared/jsp/Footer.jsp" flush="false"/>

</section>

<jsp:include page="snippet/TopProducersHelpModal.jsp"/>

</body>
</html>
