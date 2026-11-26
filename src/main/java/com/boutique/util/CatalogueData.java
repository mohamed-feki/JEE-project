package com.boutique.util;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

import com.boutique.beans.Article;

/**
 * Classe utilitaire contenant les données du catalogue (pas de base de données).
 * <p>
 * Le catalogue est réparti sur deux pages (catalogue1.jsp et catalogue2.jsp).
 * Les listes sont placées dans le contexte d'application au démarrage par
 * {@link com.boutique.listeners.InitialisationApplication}, puis lues par les JSP.
 */
public final class CatalogueData {

    /** Articles affichés sur catalogue1.jsp (les deux premiers reprennent la maquette). */
    private static final List<Article> CATALOGUE_1 = List.of(
            new Article(1, "Ordinateur portable", 699.99, "HP 15 pouces, 8GB RAM"),
            new Article(2, "Souris sans fil", 12.99, "Logitech M185"),
            new Article(3, "Casque audio Bluetooth", 59.99, "Sony WH-CH520, 50 h d'autonomie")
    );

    /** Articles affichés sur catalogue2.jsp (les deux premiers reprennent la maquette). */
    private static final List<Article> CATALOGUE_2 = List.of(
            new Article(4, "Clavier mécanique", 89.99, "Switches Cherry MX"),
            new Article(5, "Écran 24\"", 199.99, "Full HD, 144Hz"),
            new Article(6, "Webcam HD", 69.99, "Logitech C920, 1080p")
    );

    /** Icône Font Awesome associée à chaque article (clé = id de l'article). */
    private static final Map<Integer, String> ICONES = Map.of(
            1, "fa-laptop",
            2, "fa-computer-mouse",
            3, "fa-headphones",
            4, "fa-keyboard",
            5, "fa-desktop",
            6, "fa-video"
    );

    /** Classe utilitaire : pas d'instanciation. */
    private CatalogueData() {
    }

    public static List<Article> getCatalogue1() {
        return CATALOGUE_1;
    }

    public static List<Article> getCatalogue2() {
        return CATALOGUE_2;
    }

    public static Map<Integer, String> getIcones() {
        return ICONES;
    }

    /** Retourne tous les articles du catalogue (pages 1 et 2). */
    public static List<Article> getTousLesArticles() {
        List<Article> tous = new ArrayList<>(CATALOGUE_1);
        tous.addAll(CATALOGUE_2);
        return Collections.unmodifiableList(tous);
    }

    /**
     * Recherche un article par son identifiant.
     *
     * @param id identifiant recherché
     * @return l'article trouvé, ou {@code null} s'il n'existe pas
     */
    public static Article trouverArticle(int id) {
        for (Article article : getTousLesArticles()) {
            if (article.getId() == id) {
                return article;
            }
        }
        return null;
    }
}
