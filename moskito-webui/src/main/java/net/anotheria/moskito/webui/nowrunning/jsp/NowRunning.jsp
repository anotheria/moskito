<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8"	session="true"
%><%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"
%><!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" xmlns="http://www.w3.org/1999/html">

<jsp:include page="../../shared/jsp/Header.jsp" flush="false"/>

<section id="main">
    <jsp:include page="../../shared/jsp/Alerts.jsp"/>
    <div class="content">

        <%-- Overview box --%>
        <div class="box">
            <div class="box-title">
                <a class="accordion-toggle tooltip-bottom" title="Close/Open" data-toggle="collapse" href="#collapsestatus"><i class="fa fa-caret-down"></i></a>
                <h3 class="pull-left">
                    Entry points (Beta Feature)
                </h3>
                <div class="box-right-nav">
                    <a href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                </div>
            </div>
            <div id="collapsestatus" class="box-content accordion-body collapse in">
                <table class="table table-striped tablesorter">
                    <thead>
                    <tr>
                        <th>Name <i class="fa fa-caret-down"></i></th>
                        <th>Current Requests <i class="fa fa-caret-down"></i></th>
                        <th>Total Requests <i class="fa fa-caret-down"></i></th>
                        <th class="th-actions"></th>
                    </tr>
                    </thead>
                    <tbody>
                    <ano:iterate name="entryPoints" type="net.anotheria.moskito.webui.nowrunning.api.EntryPointAO" id="entrypoint" indexId="index">
                        <tr>
                            <td>${e:html(entrypoint.producerId)}</td>
                            <td>${e:html(entrypoint.currentRequestCount)}</td>
                            <td>${e:html(entrypoint.totalRequestCount)}</td>
                            <td>&nbsp;</td>
                        </tr>
                    </ano:iterate>
                    </tbody>
                </table>
            </div>
        </div>



        <ano:iterate name="entryPoints" type="net.anotheria.moskito.webui.nowrunning.api.EntryPointAO" id="entrypoint" indexId="index">
            <ano:equal name="entrypoint" property="currentlyRunning" value="true">
                <div class="box">
                    <div class="box-title">
                        <a class="accordion-toggle tooltip-bottom" title="Close/Open" data-toggle="collapse" href="#collapse${e:html(entrypoint.producerId)}"><i class="fa fa-caret-down"></i></a>
                        <h3 class="pull-left">
                            Now Running in ${e:html(entrypoint.producerId)}
                        </h3>
                        <div class="box-right-nav">
                            <a href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                        </div>
                    </div>
                    <div id="collapse${e:html(entrypoint.producerId)}" class="box-content accordion-body collapse in">
                        <table class="table table-striped tablesorter">
                            <thead>
                            <tr>
                                <th>Start <i class="fa fa-caret-down"></i></th>
                                <th>Age<i class="fa fa-caret-down"></i></th>
                                <th>Description<i class="fa fa-caret-down"></i></th>
                                <th class="th-actions"></th>
                            </tr>
                            </thead>
                            <tbody>
                            <ano:iterate id="measurement" type="net.anotheria.moskito.webui.nowrunning.api.MeasurementAO" name="entrypoint" property="currentMeasurements">
                                <tr>
                                    <td>${e:html(measurement.startTimestamp)}</td>
                                    <td>${e:html(measurement.age)}</td>
                                    <td>${e:html(measurement.description)}</td>
                                    <td>&nbsp;</td>
                                </tr>
                            </ano:iterate>

                            </tbody>
                        </table>
                    </div>
                </div>
            </ano:equal>
        </ano:iterate>


        <ano:iterate name="entryPoints" type="net.anotheria.moskito.webui.nowrunning.api.EntryPointAO" id="entrypoint" indexId="index">
            <div class="box">
                <div class="box-title">
                    <a class="accordion-toggle tooltip-bottom" title="Close/Open" data-toggle="collapse" href="#collapsepast${e:html(entrypoint.producerId)}"><i class="fa fa-caret-down"></i></a>
                    <h3 class="pull-left">
                        Past Requests in in ${e:html(entrypoint.producerId)}
                    </h3>
                    <div class="box-right-nav">
                        <a href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                    </div>
                </div>
                <div id="collapsepast${e:html(entrypoint.producerId)}" class="box-content accordion-body collapse in">
                    <table class="table table-striped tablesorter">
                        <thead>
                        <tr>
                            <th>Position <i class="fa fa-caret-down"></i></th>
                            <th>Start <i class="fa fa-caret-down"></i></th>
                            <th>End <i class="fa fa-caret-down"></i></th>
                            <th>Duration ms<i class="fa fa-caret-down"></i></th>
                            <th>Age sec<i class="fa fa-caret-down"></i></th>
                            <th>Description<i class="fa fa-caret-down"></i></th>
                            <th class="th-actions"></th>
                        </tr>
                        </thead>
                        <tbody>
                        <ano:iterate indexId="position" id="measurement" type="net.anotheria.moskito.webui.nowrunning.api.MeasurementAO" name="entrypoint" property="pastMeasurements">
                            <tr>
                                <td>${e:html(position)}</td>
                                <td>${e:html(measurement.startTimestamp)}</td>
                                <td>${e:html(measurement.endTimestamp)}</td>
                                <td>${e:html(measurement.duration)}</td>
                                <td>${e:html(measurement.age)}</td>
                                <td>${e:html(measurement.description)}</td>
                                <td class="actions-links">
                                    <a href="#mskNowRunningDelete" data-toggle="modal" data-target="#mskNowRunningDelete" data-position="${e:html(position)}" data-producerId="${e:html(entrypoint.producerId)}" class="action-icon delete-icon tooltip-bottom" title="Delete"><i class="fa fa-ban"></i></a>
                                </td>
                            </tr>
                        </ano:iterate>

                        </tbody>
                    </table>
                </div>
            </div>
        </ano:iterate>
        <%--
        <div class="box">
            <div class="box-title">
                <a class="accordion-toggle tooltip-bottom" title="Close/Open" data-toggle="collapse" href="#collapsehistory"><i class="fa fa-caret-down"></i></a>
                <h3 class="pull-left">
                    History (newest first)
                </h3>
                <div class="box-right-nav">
                    <a href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                </div>
            </div>
            <div id="collapsehistory" class="box-content accordion-body collapse in h-scrollbar">
                <table class="table table-striped tablesorter">
                    <thead>
                    <tr>
                        <th>Timestamp <i class="fa fa-caret-down"></i></th>
                        <th>Name <i class="fa fa-caret-down"></i></th>
                        <th>Status change <i class="fa fa-caret-down"></i></th>
                        <th>Value change <i class="fa fa-caret-down"></i></th>
                    </tr>
                    </thead>
                    <tbody>
                    <ano:iterate name="alerts" type="net.anotheria.moskito.webui.threshold.api.ThresholdAlertAO" id="alert" indexId="index">
                    <tr>
                        <td>${alert.timestamp}</td>
                        <td><a class="threshold-update-link" data-id="${alert.id}" href="#">${alert.name}</a></td>
                        <td><i class="status status-${alert.oldColorCode}"></i> <i class="fa fa-long-arrow-right"></i> <i class="status status-${alert.newColorCode}"></i></td>
                        <td>${alert.oldValue} <i class="fa fa-long-arrow-right"></i> ${alert.newValue}</td>
                    </tr>
                    </ano:iterate>
                    </tbody>
                </table>
            </div>
        </div>
              --%>
    </div>

    <div class="modal fade modal-danger" id="mskNowRunningDelete" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
                    <h4 class="modal-title" id="myModalLabel">Delete this past request?</h4>
                </div>
                <div class="modal-footer text-center">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                    <a href="#" class="btn btn-danger past-request-delete-confirm">Delete</a>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="../../shared/jsp/Footer.jsp" flush="false"/>
    <%-- jsp:include page="snippet/ThresholdUpdateModal.jsp"/ --%>

    <script type="text/javascript">
        $(function () {
            $('.actions-links').on('click','.delete-icon', function() {
                var position = encodeURIComponent($(this).attr('data-position'));
                var producerId = encodeURIComponent($(this).attr('data-producerId'));
                $('.past-request-delete-confirm').attr("href", "mskNowRunningDelete?pId=" + position + "&pProducerId=" + producerId);
            });
        });
    </script>

</section>

</body>
</html>


