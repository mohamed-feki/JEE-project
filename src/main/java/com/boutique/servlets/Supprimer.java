package com.boutique.servlets;

import java.io.IOException;
import java.util.Iterator;
import java.util.Vector;

import com.boutique.beans.Article;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Contrôleur : supprime un article spécifique du panier.
 * <p>
 * Paramètre attendu : id (identifiant de l'article à retirer).
 * Le panier pouvant contenir plusieurs fois le même article, une seule occurrence
 * est retirée à chaque clic sur "Supprimer".
 * Redirige ensuite vers afficherPanier.jsp avec un message.
 */
@WebServlet(name = "Supprimer", urlPatterns = "/Supprimer")
public class Supprimer extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");

        // 1. Lecture de l'identifiant
        Integer id = null;
        String idParam = request.getParameter("id");
        if (idParam != null) {
            try {
                id = Integer.valueOf(idParam.trim());
            } catch (NumberFormatException e) {
                id = null;
            }
        }

        // 2. Traitement
        if (panier == null || panier.isEmpty()) {
            session.setAttribute("flashType", "warning");
            session.setAttribute("flashMessage", "Votre panier est déjà vide.");
        } else if (id == null) {
            session.setAttribute("flashType", "danger");
            session.setAttribute("flashMessage", "Article invalide : impossible de le supprimer.");
        } else {
            Article retire = null;
            // Le Vector est synchronisé, mais le parcours + suppression doit être atomique
            synchronized (panier) {
                Iterator<Article> iterateur = panier.iterator();
                while (iterateur.hasNext()) {
                    Article article = iterateur.next();
                    if (article.getId() == id) {
                        retire = article;
                        iterateur.remove();
                        break; // une seule occurrence retirée
                    }
                }
            }

            if (retire != null) {
                session.setAttribute("flashType", "success");
                session.setAttribute("flashMessage", "« " + retire.getNom() + " » a été retiré de votre panier.");
            } else {
                session.setAttribute("flashType", "danger");
                session.setAttribute("flashMessage", "Cet article ne se trouve pas dans votre panier.");
            }
        }

        // 3. Retour au panier
        response.sendRedirect(request.getContextPath() + "/afficherPanier.jsp");
    }

    /** Accès direct en GET : on renvoie simplement vers le panier. */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/afficherPanier.jsp");
    }
}
