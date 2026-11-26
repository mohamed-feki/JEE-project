<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%--
  Vue : saisie des coordonnées du client (Nom, Prénom, Téléphone, Adresse).
  Le bouton "Enregistrer" envoie le formulaire (POST) à la servlet Commander.
  En cas d'erreur de validation, Commander renvoie ici avec requestScope.erreurs (Map champ -> message)
  et les valeurs saisies sont réaffichées grâce à ${param.xxx}.
--%>
<c:set var="titrePage" value="Vos coordonnées"/>
<c:set var="pageActive" value="commande"/>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<div class="entete-page">
    <div>
        <nav aria-label="Fil d'Ariane">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/catalogue1.jsp">Catalogue</a></li>
                <li class="breadcrumb-item"><a href="${ctx}/afficherPanier.jsp">Panier</a></li>
                <li class="breadcrumb-item active" aria-current="page">Coordonnées</li>
            </ol>
        </nav>
        <h1 class="titre-page"><i class="fa-solid fa-id-card" aria-hidden="true"></i> Vos coordonnées</h1>
        <p class="sous-titre-page">Renseignez vos informations pour finaliser la commande.</p>
    </div>
    <a class="btn btn-outline-boutique" href="${ctx}/afficherPanier.jsp">
        <i class="fa-solid fa-cart-shopping me-2" aria-hidden="true"></i>Afficher panier
    </a>
</div>

<ol class="etapes-commande" aria-label="Étapes de la commande">
    <li class="fait"><span><i class="fa-solid fa-check" aria-hidden="true"></i></span> Panier</li>
    <li class="active" aria-current="step"><span>2</span> Coordonnées</li>
    <li><span>3</span> Confirmation</li>
</ol>

<c:choose>
    <%-- ===== Accès direct sans panier : pas de formulaire ===== --%>
    <c:when test="${empty sessionScope.panier}">
        <div class="card carte-boutique etat-vide">
            <span class="etat-vide-icone"><i class="fa-solid fa-cart-arrow-down" aria-hidden="true"></i></span>
            <h2 class="h4">Aucun article à commander</h2>
            <p class="text-secondary">Votre panier est vide : ajoutez des articles avant de saisir vos coordonnées.</p>
            <a class="btn btn-boutique" href="${ctx}/catalogue1.jsp">
                <i class="fa-solid fa-store me-2" aria-hidden="true"></i>Retour au catalogue
            </a>
        </div>
    </c:when>

    <c:otherwise>
        <div class="row g-4">
            <!-- ===================== FORMULAIRE ===================== -->
            <div class="col-lg-7">
                <div class="card carte-boutique carte-formulaire">

                    <c:if test="${not empty requestScope.erreurs}">
                        <div class="alert alert-danger d-flex gap-2" role="alert">
                            <i class="fa-solid fa-circle-exclamation mt-1" aria-hidden="true"></i>
                            <div>Merci de corriger les champs signalés ci-dessous.</div>
                        </div>
                    </c:if>

                    <form method="post" action="${ctx}/Commander" accept-charset="UTF-8" class="formulaire-commande">
                        <div class="row g-3">
                            <!-- Nom -->
                            <div class="col-md-6">
                                <label for="nom" class="form-label">Nom <span class="obligatoire" aria-hidden="true">*</span></label>
                                <div class="input-group has-validation">
                                    <span class="input-group-text"><i class="fa-solid fa-user" aria-hidden="true"></i></span>
                                    <input type="text" id="nom" name="nom" autocomplete="family-name"
                                           class="form-control ${not empty erreurs.nom ? 'is-invalid' : ''}"
                                           value="<c:out value='${param.nom}'/>"
                                           required minlength="2" maxlength="50" pattern="[\p{L}][\p{L}' \-]{1,49}"
                                           placeholder="Ex. Dupont"
                                           aria-describedby="erreurNom">
                                    <div id="erreurNom" class="invalid-feedback">
                                        <c:out value="${empty erreurs.nom ? 'Veuillez saisir un nom valide (lettres uniquement).' : erreurs.nom}"/>
                                    </div>
                                </div>
                            </div>

                            <!-- Prénom -->
                            <div class="col-md-6">
                                <label for="prenom" class="form-label">Prénom <span class="obligatoire" aria-hidden="true">*</span></label>
                                <div class="input-group has-validation">
                                    <span class="input-group-text"><i class="fa-regular fa-user" aria-hidden="true"></i></span>
                                    <input type="text" id="prenom" name="prenom" autocomplete="given-name"
                                           class="form-control ${not empty erreurs.prenom ? 'is-invalid' : ''}"
                                           value="<c:out value='${param.prenom}'/>"
                                           required minlength="2" maxlength="50" pattern="[\p{L}][\p{L}' \-]{1,49}"
                                           placeholder="Ex. Élodie"
                                           aria-describedby="erreurPrenom">
                                    <div id="erreurPrenom" class="invalid-feedback">
                                        <c:out value="${empty erreurs.prenom ? 'Veuillez saisir un prénom valide (lettres uniquement).' : erreurs.prenom}"/>
                                    </div>
                                </div>
                            </div>

                            <!-- Téléphone -->
                            <div class="col-12">
                                <label for="tel" class="form-label">Téléphone <span class="obligatoire" aria-hidden="true">*</span></label>
                                <div class="input-group has-validation">
                                    <span class="input-group-text"><i class="fa-solid fa-phone" aria-hidden="true"></i></span>
                                    <input type="tel" id="tel" name="tel" autocomplete="tel"
                                           class="form-control ${not empty erreurs.tel ? 'is-invalid' : ''}"
                                           value="<c:out value='${param.tel}'/>"
                                           required maxlength="20" pattern="\+?[0-9][0-9 .\-]{7,18}"
                                           placeholder="Ex. 06 12 34 56 78"
                                           aria-describedby="aideTel erreurTel">
                                    <div id="erreurTel" class="invalid-feedback">
                                        <c:out value="${empty erreurs.tel ? 'Veuillez saisir un numéro valide (8 à 15 chiffres).' : erreurs.tel}"/>
                                    </div>
                                </div>
                                <div id="aideTel" class="form-text">Chiffres, espaces, points ou tirets ; « + » accepté en début de numéro.</div>
                            </div>

                            <!-- Adresse -->
                            <div class="col-12">
                                <label for="adresse" class="form-label">Adresse de livraison <span class="obligatoire" aria-hidden="true">*</span></label>
                                <div class="input-group has-validation">
                                    <span class="input-group-text"><i class="fa-solid fa-location-dot" aria-hidden="true"></i></span>
                                    <textarea id="adresse" name="adresse" rows="3" autocomplete="street-address"
                                              class="form-control ${not empty erreurs.adresse ? 'is-invalid' : ''}"
                                              required minlength="5" maxlength="200"
                                              placeholder="Ex. 5 rue François Truffaut, 75012 Paris"
                                              aria-describedby="erreurAdresse"><c:out value="${param.adresse}"/></textarea>
                                    <div id="erreurAdresse" class="invalid-feedback">
                                        <c:out value="${empty erreurs.adresse ? 'Veuillez saisir une adresse (5 caractères minimum).' : erreurs.adresse}"/>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <p class="mentions-obligatoires"><span class="obligatoire">*</span> Champs obligatoires</p>

                        <div class="actions-formulaire">
                            <a class="btn btn-outline-boutique" href="${ctx}/afficherPanier.jsp">
                                <i class="fa-solid fa-arrow-left me-2" aria-hidden="true"></i>Retour au panier
                            </a>
                            <button type="submit" class="btn btn-boutique btn-lg">
                                <i class="fa-solid fa-floppy-disk me-2" aria-hidden="true"></i>Enregistrer
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- ===================== RÉCAPITULATIF ===================== -->
            <aside class="col-lg-5" aria-label="Récapitulatif de la commande">
                <div class="card carte-boutique carte-resume">
                    <h2 class="carte-titre mb-3"><i class="fa-solid fa-receipt" aria-hidden="true"></i> Votre commande</h2>
                    <ul class="liste-recap">
                        <c:forEach var="article" items="${sessionScope.panier}">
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
                        <div><dt>Livraison</dt><dd class="text-success fw-semibold">Offerte</dd></div>
                        <div class="resume-total"><dt>Total</dt><dd><fmt:formatNumber value="${totalPanier}" minFractionDigits="2" maxFractionDigits="2"/>&nbsp;€</dd></div>
                    </dl>
                </div>
            </aside>
        </div>
    </c:otherwise>
</c:choose>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
