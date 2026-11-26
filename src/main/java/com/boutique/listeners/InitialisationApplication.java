package com.boutique.listeners;

import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;

import com.boutique.beans.Commande;
import com.boutique.util.CatalogueData;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

/**
 * Initialise le contexte d'application (ServletContext) au démarrage de Tomcat.
 * <p>
 * Attributs créés (partagés par tous les utilisateurs) :
 * <ul>
 *   <li>"catalogue1", "catalogue2" : articles des deux pages du catalogue ;</li>
 *   <li>"icones" : icône Font Awesome de chaque article ;</li>
 *   <li>"commandes" : liste des commandes en cours (consultée par admin.jsp) ;</li>
 *   <li>"archives" : liste des commandes archivées ;</li>
 *   <li>"compteurCommandes" : générateur de numéros de commande.</li>
 * </ul>
 * <p>
 * Concurrence : les listes sont des {@link CopyOnWriteArrayList}. Les JSP peuvent donc
 * les parcourir sans risque de ConcurrentModificationException, tandis que les
 * servlets effectuent leurs modifications dans des blocs {@code synchronized}
 * (verrou = la liste "commandes") pour garantir l'atomicité des opérations composées.
 */
@WebListener
public class InitialisationApplication implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent evenement) {
        ServletContext application = evenement.getServletContext();

        // Données du catalogue
        application.setAttribute("catalogue1", CatalogueData.getCatalogue1());
        application.setAttribute("catalogue2", CatalogueData.getCatalogue2());
        application.setAttribute("icones", CatalogueData.getIcones());

        // Commandes partagées entre toutes les sessions
        application.setAttribute("commandes", new CopyOnWriteArrayList<Commande>());
        application.setAttribute("archives", new CopyOnWriteArrayList<Commande>());
        application.setAttribute("compteurCommandes", new AtomicInteger(0));

        application.log("[TechNova] Contexte d'application initialisé : catalogue et liste des commandes prêts.");
    }

    @Override
    public void contextDestroyed(ServletContextEvent evenement) {
        evenement.getServletContext().log("[TechNova] Arrêt de l'application.");
    }
}
