<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8" session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"
%><%@ taglib prefix="c" uri="jakarta.tags.core"
%>
<%@ taglib prefix="mos" uri="http://www.moskito.org/inspect/tags" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" xmlns="http://www.w3.org/1999/html">

<jsp:include page="../../shared/jsp/Header.jsp" flush="false"/>

<section id="main">
    <jsp:include page="../../shared/jsp/Alerts.jsp"/>

    <div class="content">
    <ano:present name="thresholdsPresent">
        <!-- Thresholds start -->
        <div class="dashboard-line">
            <div class="row">
                <ano:iterate name="thresholds" type="net.anotheria.moskito.webui.threshold.bean.ThresholdStatusBean" id="threshold">
                    <div class="col-lg-3 col-md-3 col-sm-4">
                        <div class="box threshold-item tooltip-bottom">
                            <i class="status status-${e:html(threshold.colorCode)}"></i>
                            <span class="threshold-title">${e:html(threshold.name)}&nbsp;${e:html(threshold.value)}</span>
                            <div class="box-right-nav dropdown threshold-body">
                                <a href="#" data-target="#" data-toggle="dropdown"><i class="fa fa-cog"></i></a>
                                <ul class="dropdown-menu dropdown-menu-right" aria-labelledby="dLabel">
                                    <ano:iF test="${threshold.dashboardsToAdd != ''}">
                                        <li><a onclick="addTresholds('${e:js(threshold.name)}', '${e:js(threshold.dashboardsToAdd)}')" >Add to Dashboard</a></li>
                                    </ano:iF>
                                </ul>
                            </div>
                        </div>
                    </div>
                </ano:iterate>
            </div>
        </div>
        <!-- Thresholds end -->
    </ano:present>

    <ano:present name="decorator">
        <div class="box">
            <div class="box-content paddner">
                <dl class="dl-horizontal pull-left">
                    <dt>Decorator:</dt>
                    <dd><ano:write name="decorator" property="name" filter="true"/></dd>

                    <dt>Producers:</dt>
                    <dd>
                        <ano:iterate name="decorator" property="producers" id="producer" type="net.anotheria.moskito.webui.producers.api.ProducerAO" lastId="isLast">
                            <mos:deepLink href="mskShowProducer?pProducerId=${e:url(producer.producerId)}" class="tooltip-bottom" title="Show details for producer ${producer.producerId}">${e:html(producer.producerId)}</mos:deepLink>

                            <ano:iF test="${!isLast}">
                                ,&nbsp;
                            </ano:iF>
                        </ano:iterate>
                    </dd>
                </dl>
            </div>
        </div>

        <div class="box">
            <div class="box-title">
                <a class="accordion-toggle tooltip-bottom" title="Close/Open" data-toggle="collapse" href="#collapseproducer"><i class="fa fa-caret-down"></i></a>
                <h3 class="pull-left">
                    <ano:write name="decorator" property="name" filter="true"/>
                </h3>
                <div class="box-right-nav">
                    <a onclick="showProducerHelpModal('${e:js(decorator.name)}');return false;" href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                </div>
            </div>
            <div id="collapseproducer" class="box-content accordion-body collapse in">
                <table class="table table-striped tablesorter">
                    <thead>
                    <tr>
                        <th>Producer ID</th>
                        <th>Stat Name <i class="fa fa-caret-down"></i></th>
                        <ano:iterate name="decorator" property="captions" type="net.anotheria.moskito.core.decorators.value.StatCaptionBean" id="caption" indexId="ind">
                            <th title="<ano:write name="caption" property="shortExplanation" filter="true"/>" class="{sorter: 'commaNumber'} table-column">
                                <!-- variable for this graph is <ano:write name="decorator" property="name" filter="true"/>_<ano:write name="caption" property="jsVariableName" filter="true"/> -->
                                <input type="hidden" value="<ano:write name="decorator" property="name" filter="true"/>_<ano:write name="caption" property="jsVariableName" filter="true"/>"/>${e:html(caption.caption)} <i class="fa fa-caret-down"></i><i class="chart-icon tooltip-bottom" title="Show chart"></i></th>
                            </th>
                        </ano:iterate>

                    </tr>
                    </thead>
                    <tbody>
                        <ano:iterate name="decorator" property="producers" id="producer" type="net.anotheria.moskito.webui.producers.api.ProducerAO">
                            <ano:iterate name="producer" property="lines" id="statLine" type="net.anotheria.moskito.webui.producers.api.StatLineAO">
                                <tr>
                                    <td>${e:html(producer.producerId)}</td>
                                    <td>${e:html(statLine.statName)}</td>
                                    <ano:iterate name="statLine" property="values" id="value" type="net.anotheria.moskito.core.decorators.value.StatValueAO">
                                        <td title="${e:html(statLine.statName)}.${e:html(value.name)}=${e:html(value.value)}">
                                                ${e:html(value.value)}
                                        </td>
                                    </ano:iterate>
                                </tr>
                            </ano:iterate>
                        </ano:iterate>
                    </tbody>
                    <ano:present name="decorator" property="cumulatedStat">
                    <ano:define id="statLine" name="decorator" property="cumulatedStat" type="net.anotheria.moskito.webui.producers.api.StatLineAO"/>
                    <tfoot>
                        <tr class="cumulated-bold-row">
                            <td>${e:html(statLine.statName)}</td>
                            <td></td>
                            <ano:iterate name="statLine" property="values" id="value" type="net.anotheria.moskito.core.decorators.value.StatValueAO">
                                <td title="${e:html(statLine.statName)}.${e:html(value.name)}=${e:html(value.value)}">
                                        ${e:html(value.value)}
                                </td>
                            </ano:iterate>
                        </tr>
                    <tfoot>
                    </ano:present>
                </table>
            </div>
        </div>
    </ano:present>

    <ano:present name="accumulatorsPresent">
    <ano:present name="accumulatorsColors">
        <script type="text/javascript">
            var accumulatorsColors = ${e:json(accumulatorsColors)};
        </script>
    </ano:present>

    <script type="text/javascript">
        var multipleGraphData = [];
        <ano:iterate name="singleGraphData" type="net.anotheria.moskito.webui.accumulators.api.AccumulatedSingleGraphAO" id="singleGraph">
        multipleGraphData.push([
            <ano:iterate name="singleGraph" property="data" id="value" indexId="i">
            <ano:notEqual name="i" value="0">, </ano:notEqual><ano:write name="value" property="JSONWithNumericTimestamp"/>
            </ano:iterate>
        ]);
        </ano:iterate>
    </script>

    <%-- Chart boxes for multiple charts --%>
    <div>
        <ano:iterate name="singleGraphData"
                         type="net.anotheria.moskito.webui.accumulators.api.AccumulatedSingleGraphAO"
                         id="singleGraph">
                <div class="box" id="parentBox">
                    <div class="box-title">
                        <a class="accordion-toggle tooltip-bottom" title="Close/Open" data-toggle="collapse"
                           href="#collapse-chart-${e:html(singleGraph.nameForJS)}"><i class="fa fa-caret-down"></i></a>

                        <h3 class="pull-left">
                            Chart for ${e:html(singleGraph.name)}
                        </h3>

                        <div class="box-right-nav">
                            <a href="" class="tooltip-bottom" title="Refresh"><i class="fa fa-refresh"></i></a>
                        </div>
                    </div>
                    <div id="collapse-chart-${e:html(singleGraph.nameForJS)}"
                         class="box-content accordion-body collapse in">
                        <div class="paddner">
                            <div id="chart_accum${e:html(singleGraph.nameForJS)}" class="accumulator-chart"></div>
                        </div>
                    </div>
                </div>
            </ano:iterate>
    </div>
    <%-- /charts' boxes --%>

    <script type="text/javascript">
        //changing the order of multiple charts
        $(document).ready(function () {
            $(".up").click(function () {
                var pdiv = $(this).closest('#parentBox');
                pdiv.insertBefore(pdiv.prev());
                return false
            });
            $(".down").click(function () {
                var pdiv = $(this).closest('#parentBox');
                pdiv.insertAfter(pdiv.next());
                return false
            });
        });
    </script>

    <script type="text/javascript">
        // Many charts
        if ('multipleGraphData' in window) {
            var names = '${e:js(accNames)}'.slice(1, -1).split(', ');
            var containerSelectors = $('.accumulator-chart').map(function () {
                return $(this).attr("id");
            });

            multipleGraphData.forEach(function (graphData, index) {
                var chartParams = {
                    container: containerSelectors[index],
                    names: [names[index]],
                    data: graphData,
                    colors: accumulatorsColors,
                    type: '${e:js(type)}',
                    title: names[index],
                    dataType: 'datetime',
                    options: {
                        legendsPerSlice: 7,
                        margin: {top: 20, right: 40, bottom: 30, left: 40}
                    }
                };

                chartEngineIniter.init(chartParams);
            });

        }
        // One chart with one or more lines
        else {
            var names = ('${e:js(singleGraph.name)}' && ['${e:js(singleGraph.name)}']) || '${e:js(accNames)}'.slice(1, -1).split(', ');

            var chartParams = {
                container: 'chart_accum${e:js(singleGraph.nameForJS)}',
                names: names,
                data: data,
                colors: accumulatorsColors,
                type: '${e:js(type)}',
                title: '',
                dataType: 'datetime',
                options: {
                    legendsPerSlice: 7,
                    margin: {top: 20, right: 40, bottom: 30, left: 40}
                }
            };

            chartEngineIniter.init(chartParams);
        }


        $('.refresh').click(function () {
            location.reload(true);
        });


    </script>

    </ano:present>

</div>

<jsp:include page="../../shared/jsp/ChartEngine.jsp"/>

<jsp:include page="../../shared/jsp/Footer.jsp" flush="false"/>
<jsp:include page="snippet/ProducerHelpModal.jsp"/>
</section>
</body>
</html>