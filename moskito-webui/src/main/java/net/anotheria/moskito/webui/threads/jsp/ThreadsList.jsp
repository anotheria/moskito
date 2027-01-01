<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8"	session="true"%>
<%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano"%>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<jsp:include page="../../shared/jsp/Header.jsp" flush="false"/>

<section id="main">
    <jsp:include page="../../shared/jsp/Alerts.jsp"/>

    <div class="content">
        <div class="box">
            <div class="box-title">
                <a class="accordion-toggle tooltip-bottom" title="Close/Open" data-toggle="collapse" href="#collapse1"><i class="fa fa-caret-down"></i></a>
                <h3 class="pull-left">
                    Threads (${e:html(infosCount)})
                </h3>
                <div class="box-right-nav">
                    <a href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                </div>
            </div>
            <div id="collapse1" class="box-content accordion-body collapse in">
                <table class="table table-striped tablesorter">
                    <thead>
                    <tr>
                        <th>ID <i class="fa fa-caret-down"></i></th>
                        <th>Name <i class="fa fa-caret-down"></i></th>
                        <th>State <i class="fa fa-caret-down"></i></th>
                        <th>inNative <i class="fa fa-caret-down"></i></th>
                        <th>suspened <i class="fa fa-caret-down"></i></th>
                        <th>Lock name <i class="fa fa-caret-down"></i></th>
                        <th>Lock owner id <i class="fa fa-caret-down"></i></th>
                        <th>Lock owner name <i class="fa fa-caret-down"></i></th>
                        <th>Blocked count <i class="fa fa-caret-down"></i></th>
                        <th>Blocked time <i class="fa fa-caret-down"></i></th>
                        <th>Waited count <i class="fa fa-caret-down"></i></th>
                        <th>Waited time <i class="fa fa-caret-down"></i></th>
                    </tr>
                    </thead>
                    <tbody>
                    <ano:iterate name="infos" type="net.anotheria.moskito.webui.threads.api.ThreadInfoAO" id="info">
                        <tr>
                            <td>${e:html(info.threadId)}</td>
                            <td>${e:html(info.threadName)}</td>
                            <td><ano:write name="info" property="threadState" filter="true"/></td>
                            <td align="center"><ano:equal name="info" property="inNative" value="true">X</ano:equal></td>
                            <td align="center"><ano:equal name="info" property="suspended" value="true">X</ano:equal></td>
                            <td><ano:write name="info" property="lockName" filter="true"/></td>
                            <td><ano:write name="info" property="lockOwnerId" filter="true"/></td>
                            <td><ano:write name="info" property="lockOwnerName" filter="true"/></td>
                            <td><ano:write name="info" property="blockedCount" filter="true"/></td>
                            <td><ano:write name="info" property="blockedTime" filter="true"/></td>
                            <td><ano:write name="info" property="waitedCount" filter="true"/></td>
                            <td><ano:write name="info" property="waitedTime" filter="true"/></td>
                        </tr>
                    </ano:iterate>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="box">
            <div class="box-title">
                <a class="accordion-toggle tooltip-bottom" title="Close/Open" data-toggle="collapse" href="#collapse2"><i class="fa fa-caret-down"></i></a>
                <h3 class="pull-left">
                    States
                </h3>
                <div class="box-right-nav">
                    <a href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                </div>
            </div>
            <div id="collapse2" class="box-content accordion-body collapse in">
                <table class="table table-striped tablesorter">
                    <thead>
                    <tr>
                        <th>State</th>
                        <th>Count</th>
                    </tr>
                    </thead>
                    <tbody>
                    <ano:iterate name="states" type="net.anotheria.moskito.webui.threads.bean.ThreadStateInfoBean" id="state">
                        <tr>
                            <td>${e:html(state.state)}</td>
                            <td>${e:html(state.count)}</td>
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
