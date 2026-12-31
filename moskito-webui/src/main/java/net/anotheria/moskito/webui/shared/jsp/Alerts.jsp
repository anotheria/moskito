<%@ taglib uri="http://www.moskito.org/inspect/escape" prefix="e" %><%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://www.anotheria.net/ano-tags" prefix="ano" %>
<%@ taglib uri="jakarta.tags.core" prefix="core" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://www.moskito.org/inspect/tags" prefix="mos" %>

<ano:iterate id="alertBean" name="alertBeans" type="net.anotheria.moskito.webui.shared.bean.AlertBean">
    <div class="alert ${e:html(alertBean.type.cssStyle)}
                ${e:html(alertBean.animate ? '' : ' alert-noanimation')}
                ${e:html(alertBean.fullWidth ? ' alert-full-width' : '')}
                ${e:html(alertBean.roundBorders ? '' : ' alert-nobradius')}
                ${e:html(alertBean.dismissible ? ' alert-dismissible' : '')}" role="alert">
        <ano:iF test="${alertBean.dismissible}">
            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
        </ano:iF>
            ${e:html(alertBean.message)}
    </div>
</ano:iterate>
