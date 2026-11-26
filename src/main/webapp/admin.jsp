<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%--
  Vue administrateur : liste des commandes clients.
  Données : applicationScope.commandes (commandes en cours) et applicationScope.archives,
            listes stockées dans le contexte d'application (ServletContext).
  Actions : lien "Détails" -> detailsCommande.jsp?numero=N ; bouton "Archiver" -> servlet Archiver.
--%>
<c:set var="titrePage" value="Administration"/>
<c:set var="pageActive" value="admin"/>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<c:set var="commandes" value="${applicationScope.commandes}"/>
<c:set var="archives" value="${applicationScope.archives}"/>

<%-- Indicateurs calculés sur l'ensemble des commandes (en cours + archivées) --%>
<c:set var="chiffreAffaires" value="${0}"/>
<c:set var="articlesVendus" value="${0}"/>
<c:forEach var="cmd" items="${commandes}">
    <c:set var="chiffreAffaires" value="${chiffreAffaires + cmd.total}"/>
    <c:set var="articlesVendus" value="${articlesVendus + cmd.nombreArticles}"/>
</c:forEach>
<c:forEach var="cmd" items="${archives}">
    <c:set var="chiffreAffaires" value="${chiffreAffaires + cmd.total}"/>
    <c:set var="articlesVendus" value="${articlesVendus + cmd.nombreArticles}"/>
</c:forEach>

<div class="entete-page entete-dashboard">
    <div>
        <span class="surtitre-admin"><i class="fa-solid fa-lock" aria-hidden="true"></i> Espace administrateur</span>
        <h1 class="titre-page">Tableau de bord</h1>
        <p class="sous-titre-page">Suivi des commandes passées par les clients de la boutique.</p>
    </div>
    <a class="btn btn-outline-boutique" href="${ctx}/catalogue1.jsp">
        <i class="fa-solid fa-store me-2" aria-hidden="true"></i>Voir la boutique
    </a>
</div>

<!-- ===================== INDICATEURS ===================== -->
<div class="row g-3 mb-4">
    <div class="col-6 col-xl-3">
        <div class="carte-stat">
            <span class="stat-icone stat-primaire"><i class="fa-solid fa-clipboard-list" aria-hidden="true"></i></span>
            <div><span class="stat-valeur">${fn:length(commandes)}</span><span class="stat-libelle">Commandes en cours</span></div>
        </div>
    </div>
    <div class="col-6 col-xl-3">
        <div class="carte-stat">
            <span class="stat-icone stat-gris"><i class="fa-solid fa-box-archive" aria-hidden="true"></i></span>
            <div><span class="stat-valeur">${fn:length(archives)}</span><span class="stat-libelle">Commandes archivées</span></div>
        </div>
    </div>
    <div class="col-6 col-xl-3">
        <div class="carte-stat">
            <span class="stat-icone stat-succes"><i class="fa-solid fa-euro-sign" aria-hidden="true"></i></span>
            <div>
                <span class="stat-valeur"><fmt:formatNumber value="${chiffreAffaires}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</span>
                <span class="stat-libelle">Chiffre d'affaires</span>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-3">
        <div class="carte-stat">
            <span class="stat-icone stat-accent"><i class="fa-solid fa-boxes-stacked" aria-hidden="true"></i></span>
            <div><span class="stat-valeur">${articlesVendus}</span><span class="stat-libelle">Articles vendus</span></div>
        </div>
    </div>
</div>

<!-- ===================== COMMANDES EN COURS ===================== -->
<div class="card carte-boutique">
    <div class="carte-entete">
        <h2 class="carte-titre"><i class="fa-solid fa-clipboard-list" aria-hidden="true"></i> Commandes clients</h2>
        <span class="badge-page">${fn:length(commandes)} en cours</span>
    </div>

    <c:choose>
        <c:when test="${empty commandes}">
            <div class="etat-vide etat-vide-compact">
                <span class="etat-vide-icone"><i class="fa-solid fa-inbox" aria-hidden="true"></i></span>
                <h3 class="h5">Aucune commande pour le moment</h3>
                <p class="text-secondary mb-0">Les nouvelles commandes des clients apparaîtront ici.</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="table-responsive">
                <table class="table table-boutique table-admin align-middle mb-0">
                    <caption class="visually-hidden">Commandes en cours</caption>
                    <thead>
                    <tr>
                        <th scope="col">N°</th>
                        <th scope="col">Nom</th>
                        <th scope="col">Prénom</th>
                        <th scope="col">Tél</th>
                        <th scope="col" class="d-none d-lg-table-cell">Adresse</th>
                        <th scope="col" class="text-end">Total</th>
                        <th scope="col" class="text-center">Commande</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="cmd" items="${commandes}">
                        <tr>
                            <td><span class="numero-commande">#${cmd.numero}</span></td>
                            <td class="fw-semibold"><c:out value="${cmd.nom}"/></td>
                            <td><c:out value="${cmd.prenom}"/></td>
                            <td class="text-nowrap"><c:out value="${cmd.tel}"/></td>
                            <td class="d-none d-lg-table-cell text-secondary cellule-adresse"><c:out value="${cmd.adresse}"/></td>
                            <td class="text-end text-nowrap fw-semibold"><fmt:formatNumber value="${cmd.total}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</td>
                            <td class="text-center">
                                <a class="btn btn-details" href="${ctx}/detailsCommande.jsp?numero=${cmd.numero}">
                                    <i class="fa-solid fa-eye me-1" aria-hidden="true"></i>Détails
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<!-- Bouton Archiver (comme sur la maquette), avec confirmation -->
<div class="text-center my-4">
    <button type="button" class="btn btn-archiver" data-bs-toggle="modal" data-bs-target="#modalArchiver"
            ${empty commandes ? 'disabled' : ''}>
        <i class="fa-solid fa-box-archive me-2" aria-hidden="true"></i>Archiver
    </button>
</div>

<!-- ===================== COMMANDES ARCHIVÉES ===================== -->
<c:if test="${not empty archives}">
    <div class="card carte-boutique carte-archives">
        <div class="carte-entete">
            <h2 class="carte-titre">
                <button class="btn btn-repli" type="button" data-bs-toggle="collapse" data-bs-target="#listeArchives"
                        aria-expanded="false" aria-controls="listeArchives">
                    <i class="fa-solid fa-box-archive me-2" aria-hidden="true"></i>Commandes archivées
                    <i class="fa-solid fa-chevron-down ms-2 icone-repli" aria-hidden="true"></i>
                </button>
            </h2>
            <span class="badge-page">${fn:length(archives)}</span>
        </div>
        <div class="collapse" id="listeArchives">
            <div class="table-responsive">
                <table class="table table-boutique table-admin align-middle mb-0">
                    <caption class="visually-hidden">Commandes archivées</caption>
                    <thead>
                    <tr>
                        <th scope="col">N°</th>
                        <th scope="col">Nom</th>
                        <th scope="col">Prénom</th>
                        <th scope="col">Tél</th>
                        <th scope="col" class="d-none d-lg-table-cell">Adresse</th>
                        <th scope="col" class="text-end">Total</th>
                        <th scope="col" class="text-center">Commande</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="cmd" items="${archives}">
                        <tr>
                            <td><span class="numero-commande numero-archive">#${cmd.numero}</span></td>
                            <td class="fw-semibold"><c:out value="${cmd.nom}"/></td>
                            <td><c:out value="${cmd.prenom}"/></td>
                            <td class="text-nowrap"><c:out value="${cmd.tel}"/></td>
                            <td class="d-none d-lg-table-cell text-secondary cellule-adresse"><c:out value="${cmd.adresse}"/></td>
                            <td class="text-end text-nowrap"><fmt:formatNumber value="${cmd.total}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</td>
                            <td class="text-center">
                                <a class="btn btn-details" href="${ctx}/detailsCommande.jsp?numero=${cmd.numero}">
                                    <i class="fa-solid fa-eye me-1" aria-hidden="true"></i>Détails
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</c:if>

<!-- ===================== FENÊTRE DE CONFIRMATION ===================== -->
<div class="modal fade" id="modalArchiver" tabindex="-1" aria-labelledby="titreModalArchiver" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title h5" id="titreModalArchiver">
                    <i class="fa-solid fa-box-archive me-2" aria-hidden="true"></i>Archiver les commandes
                </h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Fermer"></button>
            </div>
            <div class="modal-body">
                Les <strong>${fn:length(commandes)}</strong> commande(s) en cours vont être déplacées dans les archives.
                Elles resteront consultables via le lien « Détails ».
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-light" data-bs-dismiss="modal">Annuler</button>
                <form method="post" action="${ctx}/Archiver" class="d-inline">
                    <button type="submit" class="btn btn-boutique">
                        <i class="fa-solid fa-check me-2" aria-hidden="true"></i>Confirmer l'archivage
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
