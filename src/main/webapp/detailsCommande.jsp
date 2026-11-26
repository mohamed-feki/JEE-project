<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%--
  Vue administrateur : détails d'une commande (lien "Détails" de admin.jsp).
  Paramètre : numero (numéro de la commande).
  La commande est recherchée dans applicationScope.commandes puis dans applicationScope.archives.
  Cas gérés : paramètre absent, numéro invalide ou inconnu.
--%>
<c:set var="titrePage" value="Détails de la commande"/>
<c:set var="pageActive" value="admin"/>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<%-- Recherche de la commande : comparaison en texte pour supporter un paramètre non numérique --%>
<c:if test="${not empty param.numero}">
    <c:forEach var="cmd" items="${applicationScope.commandes}">
        <c:set var="numeroTexte">${cmd.numero}</c:set>
        <c:if test="${numeroTexte eq param.numero}">
            <c:set var="commande" value="${cmd}"/>
            <c:set var="archivee" value="${false}"/>
        </c:if>
    </c:forEach>
    <c:if test="${empty commande}">
        <c:forEach var="cmd" items="${applicationScope.archives}">
            <c:set var="numeroTexte">${cmd.numero}</c:set>
            <c:if test="${numeroTexte eq param.numero}">
                <c:set var="commande" value="${cmd}"/>
                <c:set var="archivee" value="${true}"/>
            </c:if>
        </c:forEach>
    </c:if>
</c:if>

<div class="entete-page entete-dashboard">
    <div>
        <nav aria-label="Fil d'Ariane">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/admin.jsp">Tableau de bord</a></li>
                <li class="breadcrumb-item active" aria-current="page">Détails</li>
            </ol>
        </nav>
        <h1 class="titre-page">
            Détails de la commande
            <c:if test="${not empty commande}"><span class="numero-commande numero-grand">#${commande.numero}</span></c:if>
        </h1>
    </div>
    <a class="btn btn-outline-boutique" href="${ctx}/admin.jsp">
        <i class="fa-solid fa-arrow-left me-2" aria-hidden="true"></i>Retour aux commandes
    </a>
</div>

<c:choose>
    <%-- ===== Paramètre absent (accès direct à la page) ===== --%>
    <c:when test="${empty param.numero}">
        <div class="card carte-boutique etat-vide">
            <span class="etat-vide-icone"><i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i></span>
            <h2 class="h4">Aucune commande sélectionnée</h2>
            <p class="text-secondary">Choisissez une commande dans le tableau de bord pour en afficher le détail.</p>
            <a class="btn btn-boutique" href="${ctx}/admin.jsp"><i class="fa-solid fa-gauge-high me-2" aria-hidden="true"></i>Tableau de bord</a>
        </div>
    </c:when>

    <%-- ===== Numéro inconnu ou invalide ===== --%>
    <c:when test="${empty commande}">
        <div class="card carte-boutique etat-vide">
            <span class="etat-vide-icone etat-vide-erreur"><i class="fa-solid fa-triangle-exclamation" aria-hidden="true"></i></span>
            <h2 class="h4">Commande introuvable</h2>
            <p class="text-secondary">Aucune commande ne correspond au numéro « <c:out value="${param.numero}"/> ».</p>
            <a class="btn btn-boutique" href="${ctx}/admin.jsp"><i class="fa-solid fa-gauge-high me-2" aria-hidden="true"></i>Tableau de bord</a>
        </div>
    </c:when>

    <%-- ===== Affichage de la commande ===== --%>
    <c:otherwise>
        <div class="row g-4">
            <!-- Informations client -->
            <div class="col-lg-4">
                <div class="card carte-boutique carte-resume">
                    <div class="d-flex justify-content-between align-items-start mb-3">
                        <h2 class="carte-titre"><i class="fa-solid fa-user" aria-hidden="true"></i> Client</h2>
                        <c:choose>
                            <c:when test="${archivee}"><span class="badge-statut statut-archive">Archivée</span></c:when>
                            <c:otherwise><span class="badge-statut statut-encours">En cours</span></c:otherwise>
                        </c:choose>
                    </div>
                    <ul class="infos-client">
                        <li><i class="fa-solid fa-id-card" aria-hidden="true"></i><span><c:out value="${commande.prenom}"/> <c:out value="${commande.nom}"/></span></li>
                        <li><i class="fa-solid fa-phone" aria-hidden="true"></i><span><c:out value="${commande.tel}"/></span></li>
                        <li><i class="fa-solid fa-location-dot" aria-hidden="true"></i><span><c:out value="${commande.adresse}"/></span></li>
                        <li><i class="fa-regular fa-calendar" aria-hidden="true"></i><span><fmt:formatDate value="${commande.dateCommande}" pattern="dd/MM/yyyy 'à' HH:mm"/></span></li>
                    </ul>
                </div>
            </div>

            <!-- Articles commandés -->
            <div class="col-lg-8">
                <div class="card carte-boutique">
                    <div class="carte-entete">
                        <h2 class="carte-titre"><i class="fa-solid fa-boxes-stacked" aria-hidden="true"></i> Articles commandés</h2>
                        <span class="badge-page">${commande.nombreArticles} article(s)</span>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-boutique align-middle mb-0">
                            <caption class="visually-hidden">Articles de la commande n° ${commande.numero}</caption>
                            <thead>
                            <tr>
                                <th scope="col">Article</th>
                                <th scope="col" class="d-none d-md-table-cell">Description</th>
                                <th scope="col" class="text-end">Prix</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="article" items="${commande.achats}">
                                <tr>
                                    <td>
                                        <div class="article-cellule">
                                            <span class="vignette-article" aria-hidden="true">
                                                <i class="fa-solid ${applicationScope.icones[article.id]}"></i>
                                            </span>
                                            <span class="article-nom"><c:out value="${article.nom}"/></span>
                                        </div>
                                    </td>
                                    <td class="d-none d-md-table-cell text-secondary"><c:out value="${article.description}"/></td>
                                    <td class="text-end">
                                        <span class="badge-prix"><fmt:formatNumber value="${article.prix}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</span>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                            <tfoot>
                            <tr class="ligne-total">
                                <th scope="row">Total de la commande</th>
                                <td class="d-none d-md-table-cell"></td>
                                <td class="text-end">
                                    <span class="montant-total"><fmt:formatNumber value="${commande.total}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</span>
                                </td>
                            </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </c:otherwise>
</c:choose>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
