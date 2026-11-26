<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%--
  Vue : contenu du panier (Vector<Article> en session, attribut "panier").
  Actions : "Supprimer" -> servlet Supprimer ; "Commander" -> formulaire.jsp ; "Retour au catalogue" -> catalogue1.jsp
--%>
<c:set var="titrePage" value="Mon panier"/>
<c:set var="pageActive" value="panier"/>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<div class="entete-page">
    <div>
        <nav aria-label="Fil d'Ariane">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/catalogue1.jsp">Catalogue</a></li>
                <li class="breadcrumb-item active" aria-current="page">Panier</li>
            </ol>
        </nav>
        <h1 class="titre-page"><i class="fa-solid fa-cart-shopping" aria-hidden="true"></i> Mon panier</h1>
        <p class="sous-titre-page">Vérifiez vos articles avant de passer commande.</p>
    </div>
    <a class="btn btn-outline-boutique" href="${ctx}/catalogue1.jsp">
        <i class="fa-solid fa-arrow-left me-2" aria-hidden="true"></i>Retour au catalogue
    </a>
</div>

<!-- Étapes de la commande -->
<ol class="etapes-commande" aria-label="Étapes de la commande">
    <li class="active" aria-current="step"><span>1</span> Panier</li>
    <li><span>2</span> Coordonnées</li>
    <li><span>3</span> Confirmation</li>
</ol>

<c:choose>
    <%-- ===== Cas : panier vide ===== --%>
    <c:when test="${empty sessionScope.panier}">
        <div class="card carte-boutique etat-vide">
            <span class="etat-vide-icone"><i class="fa-solid fa-cart-arrow-down" aria-hidden="true"></i></span>
            <h2 class="h4">Votre panier est vide</h2>
            <p class="text-secondary">Parcourez notre catalogue et ajoutez vos articles préférés.</p>
            <a class="btn btn-boutique" href="${ctx}/catalogue1.jsp">
                <i class="fa-solid fa-store me-2" aria-hidden="true"></i>Découvrir le catalogue
            </a>
        </div>
    </c:when>

    <%-- ===== Cas : panier rempli ===== --%>
    <c:otherwise>
        <div class="row g-4">
            <div class="col-lg-8">
                <div class="card carte-boutique">
                    <div class="carte-entete">
                        <h2 class="carte-titre"><i class="fa-solid fa-list" aria-hidden="true"></i> Vos achats</h2>
                        <span class="badge-page">${nbArticlesPanier} article(s)</span>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-boutique align-middle mb-0">
                            <caption class="visually-hidden">Contenu de votre panier</caption>
                            <thead>
                            <tr>
                                <th scope="col">Article</th>
                                <th scope="col" class="d-none d-md-table-cell">Description</th>
                                <th scope="col" class="text-end">Prix</th>
                                <th scope="col" class="text-center">Supprimer</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="article" items="${sessionScope.panier}">
                                <tr>
                                    <td>
                                        <div class="article-cellule">
                                            <span class="vignette-article" aria-hidden="true">
                                                <i class="fa-solid ${applicationScope.icones[article.id]}"></i>
                                            </span>
                                            <div>
                                                <span class="article-nom"><c:out value="${article.nom}"/></span>
                                                <span class="article-desc-mobile d-md-none"><c:out value="${article.description}"/></span>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="d-none d-md-table-cell text-secondary"><c:out value="${article.description}"/></td>
                                    <td class="text-end">
                                        <span class="badge-prix"><fmt:formatNumber value="${article.prix}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</span>
                                    </td>
                                    <td class="text-center">
                                        <form method="post" action="${ctx}/Supprimer" class="d-inline">
                                            <input type="hidden" name="id" value="${article.id}">
                                            <button type="submit" class="btn btn-supprimer" title="Supprimer"
                                                    aria-label="Supprimer <c:out value='${article.nom}'/> du panier">
                                                <i class="fa-solid fa-trash-can" aria-hidden="true"></i>
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                            <tfoot>
                            <tr class="ligne-total">
                                <th scope="row">Total du panier</th>
                                <td class="d-none d-md-table-cell"></td>
                                <td class="text-end">
                                    <span class="montant-total"><fmt:formatNumber value="${totalPanier}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</span>
                                </td>
                                <td></td>
                            </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Récapitulatif + bouton Commander -->
            <aside class="col-lg-4" aria-label="Récapitulatif">
                <div class="card carte-boutique carte-resume">
                    <h2 class="carte-titre mb-3"><i class="fa-solid fa-receipt" aria-hidden="true"></i> Récapitulatif</h2>
                    <dl class="resume-lignes">
                        <div><dt>Articles</dt><dd>${nbArticlesPanier}</dd></div>
                        <div><dt>Sous-total</dt><dd><fmt:formatNumber value="${totalPanier}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</dd></div>
                        <div><dt>Livraison</dt><dd class="text-success fw-semibold">Offerte</dd></div>
                        <div class="resume-total"><dt>Total</dt><dd><fmt:formatNumber value="${totalPanier}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</dd></div>
                    </dl>
                    <a class="btn btn-boutique btn-lg w-100" href="${ctx}/formulaire.jsp">
                        Commander <i class="fa-solid fa-arrow-right ms-2" aria-hidden="true"></i>
                    </a>
                    <a class="btn btn-link lien-discret w-100 mt-2" href="${ctx}/catalogue1.jsp">Continuer mes achats</a>
                    <p class="resume-note"><i class="fa-solid fa-lock" aria-hidden="true"></i> Vos données restent confidentielles.</p>
                </div>
            </aside>
        </div>
    </c:otherwise>
</c:choose>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
