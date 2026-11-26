<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%--
  Vue : catalogue (page 1 sur 2).
  Données : applicationScope.catalogue1 (placé dans le contexte par InitialisationApplication).
  Actions : "Ajouter au panier" -> servlet Ajouter ; "Suivant" -> catalogue2.jsp ; "Afficher panier" -> afficherPanier.jsp
--%>
<c:set var="titrePage" value="Catalogue · Page 1"/>
<c:set var="pageActive" value="catalogue"/>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<!-- ===================== HERO ===================== -->
<section class="hero" aria-labelledby="titre-hero">
    <div class="row align-items-center g-4">
        <div class="col-lg-7">
            <span class="hero-surtitre"><i class="fa-solid fa-star" aria-hidden="true"></i> Nouveautés 2026</span>
            <h1 id="titre-hero" class="hero-titre">Équipez-vous avec le meilleur de la tech</h1>
            <p class="hero-texte">Ordinateurs, périphériques et accessoires sélectionnés pour leur qualité, au juste prix.</p>
            <ul class="hero-atouts">
                <li><i class="fa-solid fa-truck-fast" aria-hidden="true"></i> Livraison offerte</li>
                <li><i class="fa-solid fa-shield-halved" aria-hidden="true"></i> Paiement sécurisé</li>
                <li><i class="fa-solid fa-rotate-left" aria-hidden="true"></i> Retours 30 jours</li>
            </ul>
        </div>
        <div class="col-lg-5 d-none d-lg-block" aria-hidden="true">
            <div class="hero-visuel">
                <span class="tuile tuile-1"><i class="fa-solid fa-laptop"></i></span>
                <span class="tuile tuile-2"><i class="fa-solid fa-headphones"></i></span>
                <span class="tuile tuile-3"><i class="fa-solid fa-computer-mouse"></i></span>
                <span class="hero-cercle"><i class="fa-solid fa-bag-shopping"></i></span>
            </div>
        </div>
    </div>
</section>

<div class="row g-4">
    <!-- ===================== TABLEAU DES ARTICLES ===================== -->
    <div class="col-lg-8">
        <div class="card carte-boutique">
            <div class="carte-entete">
                <h2 class="carte-titre"><i class="fa-solid fa-store" aria-hidden="true"></i> Nos articles</h2>
                <span class="badge-page">Page 1 / 2</span>
            </div>

            <c:choose>
                <c:when test="${empty applicationScope.catalogue1}">
                    <div class="etat-vide etat-vide-compact">
                        <span class="etat-vide-icone"><i class="fa-solid fa-box-open" aria-hidden="true"></i></span>
                        <p class="mb-0">Le catalogue est momentanément indisponible.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-responsive">
                        <table class="table table-boutique align-middle mb-0">
                            <caption class="visually-hidden">Articles disponibles, page 1 du catalogue</caption>
                            <thead>
                            <tr>
                                <th scope="col">Article</th>
                                <th scope="col" class="d-none d-md-table-cell">Description</th>
                                <th scope="col" class="text-end">Prix</th>
                                <th scope="col" class="text-center">Ajouter</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="article" items="${applicationScope.catalogue1}">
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
                                        <form method="post" action="${ctx}/Ajouter" class="d-inline">
                                            <input type="hidden" name="id" value="${article.id}">
                                            <input type="hidden" name="origine" value="catalogue1">
                                            <button type="submit" class="btn btn-ajouter"
                                                    aria-label="Ajouter <c:out value='${article.nom}'/> au panier">
                                                <i class="fa-solid fa-cart-plus" aria-hidden="true"></i>
                                                <span class="d-none d-sm-inline">Ajouter</span>
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Navigation entre les pages du catalogue -->
        <nav class="pagination-catalogue" aria-label="Pages du catalogue">
            <span class="pagination-info">Page <strong>1</strong> sur 2</span>
            <a class="btn btn-boutique" href="${ctx}/catalogue2.jsp">
                Suivant <i class="fa-solid fa-arrow-right ms-2" aria-hidden="true"></i>
            </a>
        </nav>
    </div>

    <!-- ===================== RÉSUMÉ DU PANIER ===================== -->
    <aside class="col-lg-4" aria-label="Résumé du panier">
        <div class="card carte-boutique carte-resume">
            <h2 class="carte-titre mb-3"><i class="fa-solid fa-cart-shopping" aria-hidden="true"></i> Mon panier</h2>
            <dl class="resume-lignes">
                <div><dt>Articles</dt><dd>${nbArticlesPanier}</dd></div>
                <div class="resume-total"><dt>Total</dt><dd><fmt:formatNumber value="${totalPanier}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</dd></div>
            </dl>
            <a class="btn btn-boutique w-100" href="${ctx}/afficherPanier.jsp">
                <i class="fa-solid fa-cart-shopping me-2" aria-hidden="true"></i>Afficher panier
            </a>
            <p class="resume-note"><i class="fa-solid fa-lock" aria-hidden="true"></i> Commande sécurisée, sans création de compte.</p>
        </div>
    </aside>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
