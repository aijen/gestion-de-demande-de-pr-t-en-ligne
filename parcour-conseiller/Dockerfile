# Build stage
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app
# Copier le manifest Maven
COPY pom.xml .
# Téléchargement des dépendances hors ligne
RUN mvn dependency:go-offline

# Copier le source
COPY src ./src
# Packager l'application
RUN mvn clean package -DskipTests

# Run stage
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
# Copier le jar du stage précédent
COPY --from=build /app/target/*.jar app.jar

# Point d'entrée
ENTRYPOINT ["java", "-jar", "app.jar"]
