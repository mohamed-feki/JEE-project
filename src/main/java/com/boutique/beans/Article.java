package com.boutique.beans;

import java.io.Serializable;

/**
 * JavaBean Article (Annexe 2 du sujet).
 * <p>
 * Représente un article vendu dans la boutique : identifiant, nom et prix.
 * Une propriété facultative "description" a été ajoutée (visible sur les maquettes)
 * via un second constructeur, sans modifier le constructeur d'origine (id, nom, prix).
 * <p>
 * Le bean est {@link Serializable} car il est stocké dans la session (panier).
 */
public class Article implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String nom;
    private double prix;
    private String description;

    /** Constructeur sans argument (convention JavaBean). */
    public Article() {
        this.description = "";
    }

    /** Constructeur imposé par le sujet (Annexe 2). */
    public Article(int id, String nom, double prix) {
        this.id = id;
        this.nom = nom;
        this.prix = prix;
        this.description = "";
    }

    /** Constructeur complémentaire avec description (affichée dans les maquettes). */
    public Article(int id, String nom, double prix, String description) {
        this(id, nom, prix);
        this.description = description;
    }

    // ----- Getters -----

    public int getId() {
        return id;
    }

    public String getNom() {
        return nom;
    }

    public double getPrix() {
        return prix;
    }

    public String getDescription() {
        return description;
    }

    // ----- Setters -----

    public void setId(int id) {
        this.id = id;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public void setPrix(double prix) {
        this.prix = prix;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    @Override
    public String toString() {
        return "Article[id=" + id + ", nom=" + nom + ", prix=" + prix + "]";
    }
}
