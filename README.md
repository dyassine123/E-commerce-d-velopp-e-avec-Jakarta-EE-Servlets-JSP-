# E-commerce développé avec Jakarta EE (Servlets/JSP)

Une application web e-commerce complète développée en utilisant les technologies Java EE modernes, suivant l'architecture MVC (Modèle-Vue-Contrôleur).

## 🚀 Technologies utilisées

*   **Langage :** Java 17+
*   **Framework Web :** Jakarta EE (Servlets & JSP)
*   **Template Engine :** JSTL (Jakarta Standard Tag Library)
*   **Base de données :** MySQL
*   **Gestion de dépendances :** Maven
*   **Sécurité :** jBCrypt pour le hachage des mots de passe
*   **Serveur :** Apache Tomcat 10+

## ✨ Fonctionnalités

### Partie Client
*   Navigation par catégories de produits.
*   Consultation des détails des produits.
*   Gestion du panier d'achat.
*   Authentification sécurisée des utilisateurs (Inscription/Connexion).
*   Passage de commandes.

### Partie Administration
*   Gestion des produits (Ajouter, Modifier, Supprimer).
*   Gestion des catégories.
*   Suivi des commandes des clients.
*   Tableau de bord statistique.

## 🛠️ Installation et Configuration

1.  **Cloner le dépôt :**
    ```bash
    git clone https://github.com/dyassine123/E-commerce-d-velopp-e-avec-Jakarta-EE-Servlets-JSP-.git
    ```
2.  **Configuration de la base de données :**
    *   Créer une base de données MySQL.
    *   Importer le schéma SQL (si disponible).
    *   Mettre à jour les informations de connexion dans la classe `DBConnection` ou le fichier de configuration correspondant.
3.  **Déploiement :**
    *   Compiler le projet avec Maven : `mvn clean install`
    *   Déployer le fichier `.war` généré sur un serveur Tomcat 10+.

## 📂 Structure du Projet

*   `src/main/java/com/ecommerce/servlet` : Contrôleurs (Servlets)
*   `src/main/java/com/ecommerce/dao` : Data Access Objects (Interaction BD)
*   `src/main/java/com/ecommerce/model` : Classes de modèles (Beans)
*   `src/main/webapp` : Vues (JSP), CSS, JS et ressources statiques.

---
Développé avec ❤️ par [dyassine123](https://github.com/dyassine123)
