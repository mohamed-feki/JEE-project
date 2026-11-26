package com.boutique.servlets;

import java.io.IOException;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Vector;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.regex.Pattern;

import com.boutique.beans.Article;
import com.boutique.beans.Commande;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Contrôleur : enregistre la commande.
 * <ol>
 *   <li>Récupère les informations saisies dans formulaire.jsp (nom, prénom, téléphone, adresse) ;</li>
 *   <li>Les valide côté serveur (en complément de la validation HTML5) ;</li>
 *   <li>Crée une instance de Commande avec ces informations et les articles du panier ;</li>
 *   <li>Enregistre la commande dans le contexte d'application (accès synchronisé) ;</li>
 *   <li>Vide le panier puis redirige vers la page de confirmation.</li>
 * </ol>
 */
@WebServlet(name = "Commander", urlPatterns = "/Commander")
public class Commander extends HttpServlet {

    private static final long serialVersionUID = 1L;

    /** Lettres (accentuées comprises), espaces, apostrophes et traits d'union : 2 à 50 caractères. */
    private static final Pattern MOTIF_NOM = Pattern.compile("^[\\p{L}][\\p{L}' -]{1,49}$");

    /** Téléphone : chiffres, espaces, points ou tirets, "+" initial facultatif. */
    private static final Pattern MOTIF_TEL = Pattern.compile("^\\+?[0-9][0-9 .-]{7,18}$");

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();             // récupération de la session
        ServletContext application = getServletContext();        // récupération de l'application

        // 1. Le panier ne doit pas être vide
        Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");
        if (panier == null || panier.isEmpty()) {
            session.setAttribute("flashType", "warning");
            session.setAttribute("flashMessage", "Votre panier est vide : ajoutez des articles avant de commander.");
            response.sendRedirect(request.getContextPath() + "/afficherPanier.jsp");
            return;
        }

        // 2. Lecture et nettoyage des champs
        String nom = nettoyer(request.getParameter("nom"));
        String prenom = nettoyer(request.getParameter("prenom"));
        String tel = nettoyer(request.getParameter("tel"));
        String adresse = nettoyer(request.getParameter("adresse"));

        // 3. Validation côté serveur
        Map<String, String> erreurs = new LinkedHashMap<>();

        if (nom.isEmpty()) {
            erreurs.put("nom", "Le nom est obligatoire.");
        } else if (!MOTIF_NOM.matcher(nom).matches()) {
            erreurs.put("nom", "Le nom doit contenir 2 à 50 lettres (espaces, apostrophes et tirets acceptés).");
        }

        if (prenom.isEmpty()) {
            erreurs.put("prenom", "Le prénom est obligatoire.");
        } else if (!MOTIF_NOM.matcher(prenom).matches()) {
            erreurs.put("prenom", "Le prénom doit contenir 2 à 50 lettres (espaces, apostrophes et tirets acceptés).");
        }

        if (tel.isEmpty()) {
            erreurs.put("tel", "Le numéro de téléphone est obligatoire.");
        } else {
            int nbChiffres = tel.replaceAll("[^0-9]", "").length();
            if (!MOTIF_TEL.matcher(tel).matches() || nbChiffres < 8 || nbChiffres > 15) {
                erreurs.put("tel", "Numéro invalide : 8 à 15 chiffres (ex. 06 12 34 56 78).");
            }
        }

        if (adresse.isEmpty()) {
            erreurs.put("adresse", "L'adresse est obligatoire.");
        } else if (adresse.length() < 5 || adresse.length() > 200) {
            erreurs.put("adresse", "L'adresse doit contenir entre 5 et 200 caractères.");
        }

        // 4. En cas d'erreur : retour au formulaire (les saisies sont conservées via ${param.xxx})
        if (!erreurs.isEmpty()) {
            request.setAttribute("erreurs", erreurs);
            request.getRequestDispatcher("/formulaire.jsp").forward(request, response);
            return;
        }

        // 5. Création de la commande avec une copie du panier
        Vector<Article> achats;
        synchronized (panier) {
            achats = new Vector<>(panier);
        }
        Commande commande = new Commande(nom, prenom, tel, adresse, achats);

        // 6. Enregistrement dans le contexte d'application (partagé entre tous les utilisateurs)
        List<Commande> commandes = (List<Commande>) application.getAttribute("commandes");
        AtomicInteger compteur = (AtomicInteger) application.getAttribute("compteurCommandes");
        if (commandes == null || compteur == null) {
            throw new ServletException("Le contexte d'application n'a pas été initialisé.");
        }

        // Section critique : numérotation + ajout doivent être atomiques
        synchronized (commandes) {
            commande.setNumero(compteur.incrementAndGet());
            commande.setDateCommande(new Date());
            commandes.add(commande);
        }

        // 7. Vidage du panier et mémorisation de la commande pour la page de confirmation
        panier.clear();
        session.setAttribute("derniereCommande", commande);

        // 8. Redirection (Post/Redirect/Get : un rafraîchissement ne recrée pas la commande)
        response.sendRedirect(request.getContextPath() + "/confirmation.jsp");
    }

    /** Accès direct en GET : on renvoie vers le formulaire. */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/formulaire.jsp");
    }

    /** Supprime les espaces superflus ; retourne "" si la valeur est absente. */
    private static String nettoyer(String valeur) {
        if (valeur == null) {
            return "";
        }
        return valeur.trim().replaceAll("\\s+", " ");
    }
}
