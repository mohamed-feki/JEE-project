package com.boutique.beans;

import java.io.Serializable;
import java.util.Date;
import java.util.Vector;

/**
 * JavaBean Commande (Annexe 2 du sujet).
 * <p>
 * Représente une commande client : informations personnelles (nom, prénom,
 * téléphone, adresse) et articles commandés (vecteur d'articles).
 * <p>
 * Ajouts par rapport à l'annexe (sans modifier le constructeur d'origine) :
 * <ul>
 *   <li>numero : identifiant unique attribué par la servlet Commander (lien "Détails") ;</li>
 *   <li>dateCommande : date d'enregistrement ;</li>
 *   <li>getTotal() et getNombreArticles() : propriétés calculées utilisées dans les JSP.</li>
 * </ul>
 */
public class Commande implements Serializable {

    private static final long serialVersionUID = 1L;

    private String nom;
    private String prenom;
    private String tel;
    private String adresse;
    private Vector<Article> achats;

    // Propriétés complémentaires
    private int numero;
    private Date dateCommande;

    /** Constructeur sans argument (convention JavaBean). */
    public Commande() {
        this.achats = new Vector<>();
        this.dateCommande = new Date();
    }

    /** Constructeur imposé par le sujet (Annexe 2). */
    public Commande(String nom, String prenom, String tel, String adresse, Vector<Article> achats) {
        this.nom = nom;
        this.prenom = prenom;
        this.tel = tel;
        this.adresse = adresse;
        this.achats = achats;
        this.dateCommande = new Date();
    }

    // ----- Getters -----

    public String getNom() {
        return nom;
    }

    public String getPrenom() {
        return prenom;
    }

    public String getTel() {
        return tel;
    }

    public String getAdresse() {
        return adresse;
    }

    public Vector<Article> getAchats() {
        return achats;
    }

    public int getNumero() {
        return numero;
    }

    public Date getDateCommande() {
        return dateCommande;
    }

    // ----- Propriétés calculées (lecture seule, utilisables en EL) -----

    /** Montant total de la commande : ${commande.total}. */
    public double getTotal() {
        double total = 0;
        if (achats != null) {
            synchronized (achats) {
                for (Article article : achats) {
                    total += article.getPrix();
                }
            }
        }
        return total;
    }

    /** Nombre d'articles commandés : ${commande.nombreArticles}. */
    public int getNombreArticles() {
        return achats == null ? 0 : achats.size();
    }

    // ----- Setters -----

    public void setNom(String nom) {
        this.nom = nom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public void setTel(String tel) {
        this.tel = tel;
    }

    public void setAdresse(String adresse) {
        this.adresse = adresse;
    }

    public void setAchats(Vector<Article> achats) {
        this.achats = achats;
    }

    public void setNumero(int numero) {
        this.numero = numero;
    }

    public void setDateCommande(Date dateCommande) {
        this.dateCommande = dateCommande;
    }

    @Override
    public String toString() {
        return "Commande[numero=" + numero + ", nom=" + nom + ", prenom=" + prenom
                + ", articles=" + getNombreArticles() + "]";
    }
}
