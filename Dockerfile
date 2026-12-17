# Étape 1 : Construire le JAR avec Maven
FROM maven:3.9.9-eclipse-temurin-17 AS build
WORKDIR /src

# Copier pom.xml et télécharger les dépendances (pour le cache Docker)
COPY pom.xml .
RUN mvn -B dependency:go-offline

# Copier le code source et compiler
COPY src ./src
RUN mvn -B -ntp package -DskipTests

# Étape 2 : Image d'exécution légère, sans Maven ni JDK complet
FROM eclipse-temurin:17-jre
WORKDIR /app

# Créer un utilisateur non-root pour la sécurité
RUN useradd --create-home appuser
USER appuser

# Copier le JAR depuis l'étape de build
COPY --from=build /src/target/roombook-api-*.jar app.jar

# Point d'entrée de l'application
ENTRYPOINT ["java", "-jar", "app.jar"]
