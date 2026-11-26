package com.boutique.servlets;

import java.io.IOException;
import java.util.List;

import com.boutique.beans.Commande;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Contrôleur : bouton "Archiver" de admin.jsp (présent sur la maquette).
 * <p>
 * Déplace toutes les commandes en cours vers la liste "archives" du contexte
 * d'application. Les commandes archivées restent consultables (lien "Détails").
 */
@WebServlet(name = "Archiver", urlPatterns = "/Archiver")
public class Archiver extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        ServletContext application = getServletContext();

        List<Commande> commandes = (List<Commande>) application.getAttribute("commandes");
        List<Commande> archives = (List<Commande>) application.getAttribute("archives");
        if (commandes == null || archives == null) {
            throw new ServletException("Le contexte d'application n'a pas été initialisé.");
        }

        int nombre;
        // Section critique : copie vers les archives + vidage doivent être atomiques
        synchronized (commandes) {
            nombre = commandes.size();
            archives.addAll(commandes);
            commandes.clear();
        }

        if (nombre == 0) {
            session.setAttribute("flashType", "info");
            session.setAttribute("flashMessage", "Aucune commande en cours à archiver.");
        } else {
            session.setAttribute("flashType", "success");
            session.setAttribute("flashMessage", nombre + " commande(s) archivée(s) avec succès.");
        }

        response.sendRedirect(request.getContextPath() + "/admin.jsp");
    }

    /** Accès direct en GET : retour au tableau de bord. */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin.jsp");
    }
}
