<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page language="java" contentType="text/html;charset=UTF-8" session="true" %>
<%@ taglib prefix="ano" uri="http://www.anotheria.net/ano-tags" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<jsp:include page="../../shared/jsp/Header.jsp" flush="false"/>
<section id="main">
    <jsp:include page="../../shared/jsp/Alerts.jsp"/>

    <div class="content">
        <div class="box">
            <div class="box-title">
                <h3 class="pull-left">
                    MBeans (${e:html(mbeansCount)})
                </h3>
                <div class="box-right-nav">
                    <a href="" class="tooltip-bottom" title="Help"><i class="fa fa-info-circle"></i></a>
                </div>
            </div>

            <div id="collapse1" class="box-content accordion-body collapse in hscrollbar">
                <table class="table table-striped tree">
                    <thead>
                        <tr>
                            <th>Domain</th>
                            <th>Type</th>
                            <th>Description</th>
                            <th>Class</th>
                            <th>Attributes</th>
                            <th>Operations</th>
                            <th>Canonical name</th>
                        </tr>
                    </thead>
                    <tbody>
                        <ano:iterate name="mbeans" type="net.anotheria.moskito.webui.shared.api.MBeanWrapperAO" id="mbean" indexId="index">
                            <tr data-level="0">
                                <td><div><i class="minus">–</i><i class="plus">+</i>${e:html(mbean.domain)}</div></td>
                                <td>${e:html(mbean.type)}</td>
                                <td class="wrap">${e:html(mbean.description)}</td>
                                <td>${e:html(mbean.className)}</td>
                                <td>${e:html(mbean.attributesCount)}</td>
                                <td>${e:html(mbean.operationsCount)}</td>
                                <td>${e:html(mbean.canonicalName)}</td>
                            </tr>
                            <ano:greaterThan name="mbean" property="attributesCount" value="0">
                                <tr data-level="1" class="treegrid-parent">
                                    <td><b>Attributes:</b></td>
                                    <td colspan="6">
                                        <table class="table table-striped">
                                            <thead>
                                                <tr>
                                                    <th>Name</th>
                                                    <th>Type</th>
                                                    <th>Value</th>
                                                    <th>Description</th>
                                                    <th>Read</th>
                                                    <th>Write</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <ano:iterate id="info" name="mbean" property="attributes" type="net.anotheria.moskito.webui.shared.api.MBeanAttributeWrapperAO" indexId="index2">
                                                    <tr>
                                                        <td>${e:html(info.name)}</td>
                                                        <td>${e:html(info.type)}</td>
                                                        <td class="wrap">${e:html(info.value)}</td>
                                                        <td class="wrap">${e:html(info.description)}</td>
                                                        <td><ano:equal name="info" property="readable" value="true">+</ano:equal></td>
                                                        <td><ano:equal name="info" property="writable" value="true">+</ano:equal></td>
                                                    </tr>
                                                </ano:iterate>
                                            </tbody>
                                        </table>
                                    </td>
                                </tr>
                            </ano:greaterThan>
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