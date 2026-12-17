# 🏫 RoomBook API

[![CI/CD Pipeline](https://github.com/hmirinsalma/-roombook-api/actions/workflows/ci-cd.yml/badge.svg)](https://github.com/hmirinsalma/-roombook-api/actions)
[![Java](https://img.shields.io/badge/Java-17+-orange.svg)](https://www.oracle.com/java/)
[![Maven](https://img.shields.io/badge/Maven-3.9+-blue.svg)](https://maven.apache.org/)

API de gestion des réservations de salles pour l'école - Projet TP DevOps CI/CD

## 📋 Description

RoomBook API est une application Java qui gère les réservations de salles de l'école. Elle implémente deux règles métier principales :

1. **Pas de chevauchement** : Une salle ne peut pas être réservée deux fois sur des créneaux qui se chevauchent
2. **Respect de la capacité** : Le nombre de participants ne peut pas dépasser la capacité de la salle

## 🚀 Démarrage Rapide

### Prérequis

- **Java 17+** : [Télécharger Java](https://www.oracle.com/java/technologies/downloads/)
- **Git** : [Télécharger Git](https://git-scm.com/)
- Maven **(optionnel)** : Le projet inclut Maven Wrapper (mvnw)

### Installation en moins de 15 minutes

```bash
# 1. Cloner le dépôt
git clone https://github.com/hmirinsalma/-roombook-api.git
cd roombook-api

# 2. Compiler et tester
./mvnw clean test
# Sous Windows : mvnw.cmd clean test

# 3. Créer le JAR
./mvnw package

# 4. Lancer l'application
java -jar target/roombook-api-1.0.0-SNAPSHOT.jar
```

**Résultat attendu :**
```
RoomBook 1.0.0-SNAPSHOT : 1 reservation(s) enregistree(s).
```

## 🧪 Tests

### Lancer les tests

```bash
./mvnw test
```

**7 tests unitaires** couvrant :
- Validation des salles (2 tests)
- Règles métier de réservation (5 tests)

**Couverture de code :** ~85%

### Voir le rapport de couverture

```bash
./mvnw verify
# Ouvrir : target/site/jacoco/index.html
```

## 📦 Build & Packaging

```bash
# Build complet avec tests et couverture
./mvnw clean verify

# Créer le JAR
./mvnw package

# Lancer le JAR
java -jar target/roombook-api-1.0.0-SNAPSHOT.jar
```

## 🔄 CI/CD Pipeline

Le pipeline GitHub Actions s'exécute automatiquement sur :
- ✅ Push sur `main`
- ✅ Pull Request vers `main`

**Pipeline comprend :**
1. **Build & Tests** : Compilation + tests JUnit + couverture JaCoCo
2. **Deploy** : Déploiement conditionnel (uniquement sur `main`)

Voir les workflows : [Actions](https://github.com/hmirinsalma/-roombook-api/actions)

## 📚 Commandes Maven Utiles

```bash
./mvnw compile       # Compiler
./mvnw test          # Tester
./mvnw package       # Packager
./mvnw clean verify  # Build complet
./mvnw dependency:tree  # Voir les dépendances
```

## 📄 Documentation

- **[Rapport TP CI/CD](RAPPORT-TP-CICD.md)** : Détails complets du TP
- **[Workflow GitHub Actions](.github/workflows/ci-cd.yml)** : Configuration du pipeline

## 👥 Auteur

**Hmirine Salma** - Projet TP DevOps - Pipeline CI/CD

---

**⭐ N'hésitez pas à donner une étoile si ce projet vous a aidé !**

## 🎯 Exercice 11 - Cache Maven

Ce commit teste l'efficacité du **cache Maven** dans le pipeline CI/CD.
- Premier build : télécharge toutes les dépendances (~30-60s)
- Builds suivants : utilise le cache (~10-20s)

**Gain de temps attendu : 50-70%**

## 🚀 Exercice 12 - Déploiement avec Approbation

Le pipeline CI/CD est découpé en 2 stages :
- **Build** : Compilation et tests (toujours exécuté)
- **Deploy** : Déploiement sur environnement recette (uniquement sur `main` avec approbation manuelle)

L'environnement **recette** requiert une approbation avant déploiement.

