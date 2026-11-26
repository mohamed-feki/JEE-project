<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%--
  Vue : confirmation après l'enregistrement d'une commande par la servlet Commander.
  Données : sessionScope.derniereCommande (bean Commande).
  Accès direct sans commande : redirection vers le catalogue.
--%>
<c:if test="${empty sessionScope.derniereCommande}">
    <c:redirect url="/catalogue1.jsp"/>
</c:if>
<c:set var="commande" value="${sessionScope.derniereCommande}"/>
<c:set var="titrePage" value="Commande confirmée"/>
<c:set var="pageActive" value="commande"/>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<ol class="etapes-commande mt-2" aria-label="Étapes de la commande">
    <li class="fait"><span><i class="fa-solid fa-check" aria-hidden="true"></i></span> Panier</li>
    <li class="fait"><span><i class="fa-solid fa-check" aria-hidden="true"></i></span> Coordonnées</li>
    <li class="active" aria-current="step"><span>3</span> Confirmation</li>
</ol>

<div class="row justify-content-center">
    <div class="col-lg-9 col-xl-8">
        <div class="card carte-boutique carte-confirmation">
            <div class="confirmation-entete">
                <span class="confirmation-icone"><i class="fa-solid fa-check" aria-hidden="true"></i></span>
                <h1 class="h3 mb-1">Merci <c:out value="${commande.prenom}"/>, votre commande est enregistrée !</h1>
                <p class="text-secondary mb-0">
                    Commande <strong>n° ${commande.numero}</strong> du
                    <fmt:formatDate value="${commande.dateCommande}" pattern="dd/MM/yyyy 'à' HH:mm"/>
                </p>
            </div>

            <div class="row g-4 mt-1">
                <div class="col-md-5">
                    <h2 class="sous-titre-section">Livraison</h2>
                    <ul class="infos-client">
                        <li><i class="fa-solid fa-user" aria-hidden="true"></i><span><c:out value="${commande.prenom}"/> <c:out value="${commande.nom}"/></span></li>
                        <li><i class="fa-solid fa-phone" aria-hidden="true"></i><span><c:out value="${commande.tel}"/></span></li>
                        <li><i class="fa-solid fa-location-dot" aria-hidden="true"></i><span><c:out value="${commande.adresse}"/></span></li>
                    </ul>
                </div>
                <div class="col-md-7">
                    <h2 class="sous-titre-section">Articles (${commande.nombreArticles})</h2>
                    <ul class="liste-recap">
                        <c:forEach var="article" items="${commande.achats}">
                            <li>
                                <span class="vignette-article vignette-petite" aria-hidden="true">
                                    <i class="fa-solid ${applicationScope.icones[article.id]}"></i>
                                </span>
                                <span class="flex-grow-1"><c:out value="${article.nom}"/></span>
                                <span class="fw-semibold"><fmt:formatNumber value="${article.prix}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</span>
                            </li>
                        </c:forEach>
                    </ul>
                    <dl class="resume-lignes">
                        <div class="resume-total"><dt>Total payé</dt><dd><fmt:formatNumber value="${commande.total}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</dd></div>
                    </dl>
                </div>
            </div>

            <div class="actions-confirmation">
                <a class="btn btn-boutique btn-lg" href="${ctx}/catalogue1.jsp">
                    <i class="fa-solid fa-store me-2" aria-hidden="true"></i>Continuer mes achats
                </a>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
