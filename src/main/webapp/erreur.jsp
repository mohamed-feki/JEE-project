<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
  Page d'erreur générique (déclarée dans web.xml pour les codes 404, 500 et les exceptions).
  Aucun détail technique (pile d'appels) n'est affiché à l'utilisateur.
--%>
<c:set var="codeErreur" value="${requestScope['jakarta.servlet.error.status_code']}"/>
<c:set var="titrePage" value="${codeErreur eq 404 ? 'Page introuvable' : 'Erreur'}"/>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<div class="card carte-boutique etat-vide my-4">
    <span class="etat-vide-icone etat-vide-erreur"><i class="fa-solid fa-triangle-exclamation" aria-hidden="true"></i></span>
    <c:choose>
        <c:when test="${codeErreur eq 404}">
            <p class="code-erreur">404</p>
            <h1 class="h3">Page introuvable</h1>
            <p class="text-secondary">La page demandée n'existe pas ou a été déplacée.</p>
        </c:when>
        <c:otherwise>
            <p class="code-erreur"><c:out value="${empty codeErreur ? 'Oups' : codeErreur}"/></p>
            <h1 class="h3">Une erreur est survenue</h1>
            <p class="text-secondary">Nous n'avons pas pu traiter votre demande. Veuillez réessayer dans quelques instants.</p>
        </c:otherwise>
    </c:choose>
    <a class="btn btn-boutique" href="${ctx}/catalogue1.jsp">
        <i class="fa-solid fa-house me-2" aria-hidden="true"></i>Retour à la boutique
    </a>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
