# TechNova — Projet E-commerce MVC (Jakarta EE)

Boutique en ligne réalisée avec **Servlets + JSP + JavaBeans** selon le pattern **MVC**, sans base de données ni framework.
Cible : **Apache Tomcat 11** (Jakarta EE 11, Servlet 6.1), **Java 17+**, projet **Maven** (WAR).

## Arborescence

```
boutique-mvc/
├── pom.xml
├── README.md
└── src/main/
    ├── java/com/boutique/
    │   ├── beans/
    │   │   ├── Article.java                  (Modèle : id, nom, prix [+ description])
    │   │   └── Commande.java                 (Modèle : nom, prénom, tél, adresse, achats)
    │   ├── servlets/
    │   │   ├── Ajouter.java                  (Contrôleur : ajout au panier)
    │   │   ├── Supprimer.java                (Contrôleur : retrait du panier)
    │   │   ├── Commander.java                (Contrôleur : validation + enregistrement de la commande)
    │   │   └── Archiver.java                 (Contrôleur : bouton "Archiver" de la maquette admin)
    │   ├── listeners/
    │   │   └── InitialisationApplication.java (place catalogue + listes de commandes dans le ServletContext)
    │   └── util/
    │       └── CatalogueData.java            (données du catalogue)
    └── webapp/
        ├── catalogue1.jsp / catalogue2.jsp   (Vues : catalogue sur 2 pages)
        ├── afficherPanier.jsp                (Vue : panier)
        ├── formulaire.jsp                    (Vue : coordonnées client)
        ├── confirmation.jsp                  (Vue : confirmation de commande)
        ├── admin.jsp                         (Vue : tableau de bord admin)
        ├── detailsCommande.jsp               (Vue : détails d'une commande)
        ├── erreur.jsp                        (Vue : erreurs 404 / 500)
        ├── css/style.css
        └── WEB-INF/
            ├── web.xml                       (UTF-8, page d'accueil, pages d'erreur)
            └── jspf/header.jspf, footer.jspf (fragments communs)
```

## Lancer le projet

### Prérequis
- JDK 17 ou plus récent
- Apache Tomcat **11.0.x** (https://tomcat.apache.org/download-11.cgi), décompressé dans un dossier
- Une connexion Internet au premier lancement (Maven télécharge JSTL ; Bootstrap, Font Awesome et Poppins sont chargés par CDN)

### Eclipse IDE for Enterprise Java and Web Developers (2024-06 ou plus récent)
1. `File > Import… > Maven > Existing Maven Projects`, sélectionner le dossier `boutique-mvc`, puis `Finish`.
2. Clic droit sur le projet `> Maven > Update Project…` (Alt+F5).
3. Vue `Servers` : `New > Server > Apache > Tomcat v11.0 Server`, indiquer le dossier d'installation de Tomcat et un JRE 17+.
4. Clic droit sur le serveur `> Add and Remove…`, ajouter `boutique-mvc`, puis `Start`.
5. Ouvrir http://localhost:8080/boutique-mvc/

### IntelliJ IDEA Ultimate
1. `File > Open…`, choisir `boutique-mvc/pom.xml` puis `Open as Project`.
2. `Run > Edit Configurations… > + > Tomcat Server > Local`, puis `Configure…` pour pointer vers Tomcat 11.
3. Onglet `Deployment` : `+ > Artifact… > boutique-mvc:war exploded`, avec `Application context` = `/boutique-mvc`.
4. Lancer (Shift+F10). *(IntelliJ Community : passer par le WAR ci-dessous.)*

### En ligne de commande (sans IDE)
```bash
mvn clean package
cp target/boutique-mvc.war <TOMCAT>/webapps/
<TOMCAT>/bin/startup.sh      # Windows : startup.bat
```

## URLs de test
| Page | URL |
|---|---|
| Accueil (catalogue p.1) | http://localhost:8080/boutique-mvc/ |
| Catalogue p.2 | http://localhost:8080/boutique-mvc/catalogue2.jsp |
| Panier | http://localhost:8080/boutique-mvc/afficherPanier.jsp |
| Formulaire | http://localhost:8080/boutique-mvc/formulaire.jsp |
| Administration | http://localhost:8080/boutique-mvc/admin.jsp |
| Détails commande n°1 | http://localhost:8080/boutique-mvc/detailsCommande.jsp?numero=1 |

**Scénario de démonstration :** ajouter 2 ou 3 articles, puis ouvrir le panier, en supprimer un, cliquer sur « Commander », remplir le formulaire et cliquer sur « Enregistrer ». Ouvrir ensuite l'admin dans **un autre navigateur** : la commande y apparaît (le ServletContext est partagé alors que la session ne l'est pas). Cliquer sur « Détails », puis sur « Archiver ».

## Choix techniques
- **Panier** : `Vector<Article>` en session (`"panier"`). Un même article peut figurer plusieurs fois ; « Supprimer » en retire une occurrence.
- **Commandes** : `List<Commande>` dans le ServletContext (`"commandes"`, `"archives"`). Les modifications sont faites dans des blocs `synchronized (commandes)`. Les listes sont des `CopyOnWriteArrayList` afin que les JSP puissent les parcourir sans `ConcurrentModificationException`.
- **Post/Redirect/Get** : les servlets redirigent après chaque action, et un message « flash » en session est affiché une seule fois par `header.jspf`. Un F5 ne recrée donc pas la commande.
- **Validation** : HTML5 (`required`, `pattern`, `minlength`) côté navigateur et validation complète côté serveur dans `Commander`. En cas d'erreur, on renvoie au formulaire avec les champs pré-remplis.
- **Sécurité** : `<c:out>` échappe les saisies (pas de XSS), la page de retour d'`Ajouter` passe par une liste blanche, et le cookie de session est `HttpOnly`.
- **UTF-8** partout : `request.setCharacterEncoding("UTF-8")`, `pageEncoding`, `web.xml` (`request/response-character-encoding`, `jsp-property-group`).
- **Aucun scriptlet** : uniquement JSTL (`jakarta.tags.core`, `fmt`, `functions`) et EL.

## Schéma MVC : flux d'une commande

```
 Navigateur                 CONTRÔLEUR (Servlets)           MODÈLE (Beans + portées)            VUE (JSP)
 ──────────                 ─────────────────────           ────────────────────────            ─────────
 catalogue1.jsp ──POST id──▶ Ajouter ───────────────────────▶ session["panier"] : Vector<Article>
                           ◀──────── redirect + message flash ───────────────────────────────── catalogue1.jsp
 afficherPanier.jsp ──POST──▶ Supprimer ────────────────────▶ panier.remove(article)
                           ◀──────── redirect ──────────────────────────────────────────────── afficherPanier.jsp
 formulaire.jsp ──POST nom, prénom, tél, adresse──▶ Commander
                                 │ 1. valide les champs ──(erreurs)──forward──────────────────▶ formulaire.jsp
                                 │ 2. new Commande(nom, prenom, tel, adresse, copie du panier)
                                 │ 3. synchronized(commandes) { numero++ ; commandes.add(c) } ─▶ ServletContext["commandes"]
                                 │ 4. panier.clear()
                                 └ 5. redirect ───────────────────────────────────────────────▶ confirmation.jsp
 admin.jsp (autre utilisateur) ◀── lit applicationScope.commandes ── « Détails » ─────────────▶ detailsCommande.jsp?numero=N
```

**À retenir pour la soutenance :** la **session** est propre à chaque client (son panier), alors que le **contexte d'application** est partagé par tous. C'est ce qui permet à l'administrateur de voir les commandes de tous les clients.
