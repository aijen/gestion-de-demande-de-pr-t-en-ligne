# Architecture Microservices Kafka avec Spring Boot

Ce projet est une architecture microservices robuste utilisant Spring Boot, Apache Kafka pour la communication asynchrone, et Kubernetes (Minikube) pour l'orchestration.

## 🏗️ Architecture du Système

L'application est composée de plusieurs microservices spécialisés :

1.  **Eureka Server (`eureka-server`)** : Le registre de services qui permet aux microservices de se découvrir mutuellement.
2.  **API Gateway (`api-gateway`)** : Point d'entrée unique utilisant Spring Cloud Gateway pour router les requêtes.
3.  **Parcour Client (`parcour-client`)** : Service permettant de créer des demandes, agissant comme producteur Kafka.
4.  **Parcour Conseiller (`parcour-conseiller`)** : Service traitant les demandes, agissant comme consommateur Kafka.
5.  **Infrastructure Kafka** : Utilise Zookeeper et Kafka pour la messagerie événementielle.

## 🛠️ Prérequis

-   **Java 21**
-   **Maven 3.9+**
-   **Docker Desktop**
-   **Minikube** & **kubectl** (pour le déploiement Kubernetes)

## 🚀 Lancement Local (Windows)

Pour lancer tous les services sur votre machine locale :
1.  Assurez-vous que Kafka est installé et en cours d'exécution.
2.  Exécutez le script de démarrage :
    ```cmd
    start-all.bat
    ```

## ☸️ Déploiement Kubernetes (Minikube)

Pour déployer l'intégralité de la stack sur Minikube :

1.  **Démarrer Minikube** :
    ```powershell
    minikube start --cpus 4 --memory 8192
    ```

2.  **Construire les images Docker dans Minikube** :
    ```powershell
    minikube image build -t eureka-server:latest ./eureka-server
    minikube image build -t api-gateway:latest ./api-gateway
    minikube image build -t parcour-client:latest ./parcour-client
    minikube image build -t parcour-conseiller:latest ./parcour-conseiller
    ```

3.  **Appliquer les manifests** :
    ```powershell
    kubectl apply -f k8s/
    ```

4.  **Accéder aux services** :
    -   Eureka Dashboard : `minikube service eureka-server`
    -   Kafka UI : `minikube service kafka-ui`
    -   API Gateway : `minikube service api-gateway`

## 📊 Monitoring

Une interface **Kafka UI** est disponible pour visualiser les topics et les messages Kafka. En mode Kubernetes, elle est accessible via le service `kafka-ui`.

## 📝 Licence

Ce projet est sous licence MIT.
