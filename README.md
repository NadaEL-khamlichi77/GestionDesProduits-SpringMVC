# GestionDesProduits — Spring MVC

Application CRUD de gestion des produits avec Spring MVC, IoC, JSP & JSTL.

## Technologies
- Java 11+
- Spring MVC 5.3.30
- JSP + JSTL
- Apache Tomcat 9.x
- Maven

## Structure du projet
```
GestionDesProduits/
├── pom.xml
└── src/
    ├── main/
    │   ├── java/
    │   │   ├── controller/
    │   │   │   └── ProduitController.java   ← @Controller (annotations)
    │   │   ├── dao/
    │   │   │   ├── Produit.java             ← Modèle
    │   │   │   ├── ProduitDAO.java          ← Interface DAO
    │   │   │   └── ProduitImpl.java         ← Implémentation en mémoire
    │   │   └── services/
    │   │       ├── ProduitMetier.java       ← Interface Service
    │   │       └── ProduitImplMetier.java   ← Implémentation Service
    │   └── webapp/
    │       ├── Pages/
    │       │   └── produits.jsp             ← Vue JSP
    │       └── WEB-INF/
    │           ├── web.xml                  ← Déploiement web
    │           ├── spring-beans.xml         ← IoC XML (DAO + Service)
    │           └── application-servlet-config.xml ← IoC Annotations (Controller)
    └── test/
        └── java/tests/
            └── ProduitDAOTest.java          ← Tests JUnit
```

## Lancer le projet dans IntelliJ Ultimate

### Étape 1 — Importer le projet
1. **File > Open** → sélectionner le dossier `GestionDesProduits`
2. IntelliJ détecte automatiquement le `pom.xml` Maven → cliquer **OK**
3. Attendre le téléchargement des dépendances (barre de progression en bas)

### Étape 2 — Configurer Tomcat
1. **Run > Edit Configurations...**
2. Cliquer **+** → **Tomcat Server > Local**
3. Onglet **Server** : sélectionner votre installation Tomcat 9
4. Onglet **Deployment** : cliquer **+** → **Artifact...** → choisir `GestionDesProduits:war exploded`
5. Dans **Application context** : saisir `/GestionDesProduits`
6. Cliquer **OK**

### Étape 3 — Lancer
- Cliquer sur le bouton **Run** (triangle vert) ou **Shift+F10**
- Le navigateur s'ouvre automatiquement

### URL d'accès
```
http://localhost:8080/GestionDesProduits/index.aspx
```

## Architecture IoC (Spring)

| Couche       | Configuration        | Fichier                          |
|--------------|----------------------|----------------------------------|
| DAO + Service | XML (spring-beans)  | `spring-beans.xml`               |
| Controller   | Annotations (@Controller) | `application-servlet-config.xml` |

## Fonctionnalités
- ✅ Lister tous les produits
- ✅ Rechercher un produit par ID
- ✅ Ajouter un produit
- ✅ Modifier un produit
- ✅ Supprimer un produit (avec confirmation)
