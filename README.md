# 🎓 Projet Étudiants — Partie 1

## Vue d'ensemble
API REST Spring Boot + PostgreSQL + Application mobile Flutter

---

## 🚀 Lancement avec Docker

```bash
# À la racine du projet (où se trouve docker-compose.yml)
docker compose up --build
```

L'API sera accessible à : **http://localhost:8080/api/etudiants**

---

## 📁 Structure du projet

```
projet-etudiants/
├── api-spring-boot/
│   ├── src/
│   ├── Dockerfile
│   └── pom.xml
├── mobile-app/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── models/etudiant.dart
│   │   ├── screens/home_screen.dart
│   │   ├── services/api_service.dart
│   │   └── widgets/etudiant_card.dart
│   └── pubspec.yaml
└── docker-compose.yml
```

---

## 📱 Application Flutter

### Prérequis
- Flutter SDK >= 3.0.0
- Android Studio ou VS Code avec extension Flutter

### Lancement

```bash
cd mobile-app
flutter pub get
flutter run
```

> ⚠️ Dans `lib/services/api_service.dart`, l'URL `10.0.2.2` est l'adresse de l'hôte depuis l'émulateur Android.  
> Si vous utilisez un **appareil physique**, remplacez par l'IP locale de votre machine (ex: `192.168.1.x`).

---

## 🔌 Endpoints API

| Méthode | URL | Description |
|---------|-----|-------------|
| GET | `/api/etudiants` | Retourne la liste de tous les étudiants |

---

## 🗃️ Données initiales

5 étudiants sont insérés automatiquement au premier démarrage via `CommandLineRunner`.
