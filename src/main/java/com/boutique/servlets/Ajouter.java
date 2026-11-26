package com.boutique.servlets;

import java.io.IOException;
import java.util.Set;
import java.util.Vector;

import com.boutique.beans.Article;
import com.boutique.util.CatalogueData;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Contrôleur : ajoute un article au panier.
 * <p>
 * Paramètres attendus :
 * <ul>
 *   <li>id : identifiant de l'article à ajouter ;</li>
 *   <li>origine : page appelante ("catalogue1" ou "catalogue2") pour y revenir.</li>
 * </ul>
 * Le panier est un {@code Vector<Article>} stocké en session sous le nom "panier".
 * Après l'ajout, redirection (pattern Post/Redirect/Get) vers la page d'origine
 * avec un message de confirmation ("flash" stocké en session, affiché une seule fois).
 */
@WebServlet(name = "Ajouter", urlPatterns = "/Ajouter")
public class Ajouter extends HttpServlet {

    private static final long serialVersionUID = 1L;

    /** Pages vers lesquelles on accepte de rediriger (évite les redirections arbitraires). */
    private static final Set<String> PAGES_AUTORISEES = Set.of("catalogue1", "catalogue2");

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(); // récupération de la session

        // 1. Page de retour (par défaut : catalogue1)
        String origine = request.getParameter("origine");
        if (origine == null || !PAGES_AUTORISEES.contains(origine)) {
            origine = "catalogue1";
        }

        // 2. Recherche de l'article demandé
        Article article = null;
        String idParam = request.getParameter("id");
        if (idParam != null) {
            try {
                article = CatalogueData.trouverArticle(Integer.parseInt(idParam.trim()));
            } catch (NumberFormatException e) {
                article = null; // identifiant non numérique
            }
        }

        // 3. Ajout au panier ou message d'erreur
        if (article == null) {
            session.setAttribute("flashType", "danger");
            session.setAttribute("flashMessage", "L'article demandé n'existe pas dans notre catalogue.");
        } else {
            Vector<Article> panier = recupererPanier(session);
            panier.add(article);
            session.setAttribute("flashType", "success");
            session.setAttribute("flashMessage", "« " + article.getNom() + " » a bien été ajouté à votre panier.");
        }

        // 4. Retour à la page d'origine
        response.sendRedirect(request.getContextPath() + "/" + origine + ".jsp");
    }

    /** Le sujet parle d'un "lien" : on accepte aussi l'appel en GET (Ajouter?id=1&origine=catalogue1). */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    /**
     * Retourne le panier de la session, en le créant s'il n'existe pas encore.
     */
    @SuppressWarnings("unchecked")
    private Vector<Article> recupererPanier(HttpSession session) {
        Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");
        if (panier == null) {
            panier = new Vector<>();
            session.setAttribute("panier", panier);
        }
        return panier;
    }
}
