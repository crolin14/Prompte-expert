# PromptExpert Flutter Project - Makefile
# Automatisation des tâches de développement

# Variables
PROJECT_NAME = prompt_expert
FLUTTER = flutter
ANDROID_EMULATOR = Pixel_4_API_30
IOS_SIMULATOR = iPhone 14

# Couleurs pour les messages
RED = \033[0;31m
GREEN = \033[0;32m
YELLOW = \033[1;33m
BLUE = \033[0;34m
NC = \033[0m # No Color

# Messages d'aide
.PHONY: help
help:
	@echo "$(BLUE)📱 PromptExpert Flutter - Makefile$(NC)"
	@echo ""
	@echo "$(GREEN)Commandes disponibles:$(NC)"
	@echo "  $(YELLOW)install$(NC)     - Installation des dépendances"
	@echo "  $(YELLOW)clean$(NC)       - Nettoyage du projet"
	@echo "  $(YELLOW)run$(NC)         - Lancer l'application"
	@echo "  $(YELLOW)run-android$(NC) - Lancer sur Android"
	@echo "  $(YELLOW)run-ios$(NC)     - Lancer sur iOS"
	@echo "  $(YELLOW)build$(NC)       - Build release"
	@echo "  $(YELLOW)test$(NC)        - Exécuter les tests"
	@echo "  $(YELLOW)analyze$(NC)     - Analyser le code"
	@echo "  $(YELLOW)format$(NC)      - Formatter le code"
	@echo "  $(YELLOW)upgrade$(NC)     - Mettre à jour les dépendances"
	@echo "  $(YELLOW)doctor$(NC)      - Vérifier l'environnement Flutter"
	@echo "  $(YELLOW)clean-build$(NC) - Clean + build complet"
	@echo "  $(YELLOW)firebase$(NC)    - Déployer Firebase"
	@echo "  $(YELLOW)all$(NC)         - Installation + test + build"

# Installation des dépendances
.PHONY: install
install:
	@echo "$(BLUE)📦 Installation des dépendances Flutter...$(NC)"
	$(FLUTTER) pub get
	@echo "$(GREEN)✅ Dépendances installées$(NC)"
	@echo "$(BLUE)🔥 Installation des dépendances Firebase Functions...$(NC)"
	cd functions && npm install
	@echo "$(GREEN)✅ Dépendances Firebase installées$(NC)"

# Nettoyage du projet
.PHONY: clean
clean:
	@echo "$(YELLOW)🧹 Nettoyage du projet...$(NC)"
	$(FLUTTER) clean
	@echo "$(GREEN)✅ Projet nettoyé$(NC)"

# Lancer l'application
.PHONY: run
run:
	@echo "$(BLUE)🚀 Lancement de l'application...$(NC)"
	$(FLUTTER) run

# Lancer sur Android
.PHONY: run-android
run-android:
	@echo "$(BLUE)🤖 Lancement sur Android...$(NC)"
	$(FLUTTER) run -d $(ANDROID_EMULATOR)

# Lancer sur iOS
.PHONY: run-ios
run-ios:
	@echo "$(BLUE)🍎 Lancement sur iOS...$(NC)"
	$(FLUTTER) run -d $(IOS_SIMULATOR)

# Build release
.PHONY: build
build:
	@echo "$(BLUE)🔨 Build en cours...$(NC)"
	$(FLUTTER) build apk --release
	$(FLUTTER) build ios --release
	@echo "$(GREEN)✅ Build terminé$(NC)"

# Build Android uniquement
.PHONY: build-android
build-android:
	@echo "$(BLUE)🤖 Build Android...$(NC)"
	$(FLUTTER) build apk --release
	@echo "$(GREEN)✅ APK généré dans build/app/outputs/flutter-apk/app-release.apk$(NC)"

# Build iOS uniquement
.PHONY: build-ios
build-ios:
	@echo "$(BLUE)🍎 Build iOS...$(NC)"
	$(FLUTTER) build ios --release
	@echo "$(GREEN)✅ Build iOS terminé$(NC)"

# Exécuter les tests
.PHONY: test
test:
	@echo "$(BLUE)🧪 Exécution des tests...$(NC)"
	$(FLUTTER) test
	@echo "$(GREEN)✅ Tests terminés$(NC)"

# Tests avec couverture
.PHONY: test-coverage
test-coverage:
	@echo "$(BLUE)📊 Tests avec couverture...$(NC)"
	$(FLUTTER) test --coverage
	@echo "$(GREEN)✅ Couverture générée dans coverage/lcov.info$(NC)"

# Analyser le code
.PHONY: analyze
analyze:
	@echo "$(BLUE)🔍 Analyse du code...$(NC)"
	$(FLUTTER) analyze
	@echo "$(GREEN)✅ Analyse terminée$(NC)"

# Formatter le code
.PHONY: format
format:
	@echo "$(BLUE)📝 Formatage du code...$(NC)"
	$(FLUTUTER) format .
	@echo "$(GREEN)✅ Code formaté$(NC)"

# Mettre à jour les dépendances
.PHONY: upgrade
upgrade:
	@echo "$(BLUE)⬆️ Mise à jour des dépendances...$(NC)"
	$(FLUTTER) pub upgrade
	@echo "$(GREEN)✅ Dépendances mises à jour$(NC)"

# Vérifier l'environnement Flutter
.PHONY: doctor
doctor:
	@echo "$(BLUE)👨‍⚕️ Vérification de l'environnement Flutter...$(NC)"
	$(FLUTTER) doctor -v
	@echo "$(GREEN)✅ Vérification terminée$(NC)"

# Clean + build complet
.PHONY: clean-build
clean-build: clean install build
	@echo "$(GREEN)✅ Clean + build terminé$(NC)"

# Déployer Firebase
.PHONY: firebase
firebase:
	@echo "$(BLUE)🔥 Déploiement Firebase...$(NC)"
	$(FLUTTER) pub run build_runner build --delete-conflicting-outputs
	firebase deploy --only functions
	firebase deploy --only firestore:rules
	firebase deploy --only storage
	@echo "$(GREEN)✅ Firebase déployé$(NC)"

# Toutes les commandes d'installation et vérification
.PHONY: all
all: install doctor analyze test
	@echo "$(GREEN)✅ Installation et vérifications complètes$(NC)"

# Générer les fichiers de localisation
.PHONY: l10n
l10n:
	@echo "$(BLUE)🌐 Génération des fichiers de localisation...$(NC)"
	$(FLUTTER) gen-l10n
	@echo "$(GREEN)✅ Fichiers l10n générés$(NC)"

# Lancer les émulateurs
.PHONY: emulators
emulators:
	@echo "$(BLUE)📱 Démarrage des émulateurs Firebase...$(NC)"
	firebase emulators:start
	@echo "$(GREEN)✅ Émulateurs démarrés$(NC)"

# Vérifier la sécurité
.PHONY: security-check
security-check:
	@echo "$(BLUE)🔒 Vérification de sécurité...$(NC)"
	@echo "Vérification des clés API exposées..."
	grep -r "AIza" lib/ --exclude-dir=.git || echo "$(GREEN)✅ Aucune clé API exposée détectée$(NC)"
	@echo "Vérification des mots de passe..."
	grep -r -i "password" lib/ --exclude-dir=.git | grep -v "example" || echo "$(GREEN)✅ Aucun mot de passe dur détecté$(NC)"

# Optimisation des assets
.PHONY: optimize-assets
optimize-assets:
	@echo "$(BLUE)🖼️ Optimisation des assets...$(NC)"
	@echo "Optimisation des images..."
	# Ajoutez ici vos commandes d'optimisation d'images
	@echo "$(GREEN)✅ Assets optimisés$(NC)"

# Pré-commit hook
.PHONY: pre-commit
pre-commit: format analyze test
	@echo "$(GREEN)✅ Pré-commit terminé$(NC)"

# Watch mode pour le développement
.PHONY: watch
watch:
	@echo "$(BLUE)👀 Mode watch activé...$(NC)"
	$(FLUTTER) pub run build_runner watch --delete-conflicting-outputs

# Informations sur le projet
.PHONY: info
info:
	@echo "$(BLUE)📊 Informations sur le projet:$(NC)"
	@echo "$(YELLOW)Nom:$(NC) $(PROJECT_NAME)"
	@echo "$(YELLOW)Version Flutter:$(NC) $(shell $(FLUTTER) --version | head -n 1)"
	@echo "$(YELLOW)Dart Version:$(NC) $(shell dart --version)"
	@echo "$(YELLOW)Dependencies:$(NC) $(shell wc -l < pubspec.yaml)"
	@echo "$(YELLOW)Tests:$(NC) $(shell find test -name "*.dart" | wc -l)"
	@echo "$(YELLOW)Lib files:$(NC) $(shell find lib -name "*.dart" | wc -l)"

# Nettoyage complet (inclut les dépendances)
.PHONY: deep-clean
deep-clean: clean
	@echo "$(YELLOW)🧹 Nettoyage complet...$(NC)"
	rm -rf .dart_tool/
	rm -rf build/
	rm -rf coverage/
	rm -rf functions/node_modules/
	@echo "$(GREEN)✅ Nettoyage complet terminé$(NC)"

# Installation de développement complet
.PHONY: dev-setup
dev-setup: deep-clean install doctor
	@echo "$(GREEN)✅ Environnement de développement prêt$(NC)"

# Build pour différentes plateformes
.PHONY: build-all
build-all: build-android build-ios build-web
	@echo "$(GREEN)✅ Build multi-plateforme terminé$(NC)"

# Build web
.PHONY: build-web
build-web:
	@echo "$(BLUE)🌐 Build Web...$(NC)"
	$(FLUTTER) build web --release
	@echo "$(GREEN)✅ Build web terminé$(NC)"

# Lancer en mode web
.PHONY: run-web
run-web:
	@echo "$(BLUE)🌐 Lancement Web...$(NC)"
	$(FLUTTER) run -d web-server --web-port=8080

# Vérification des performances
.PHONY: performance-check
performance-check:
	@echo "$(BLUE)⚡ Vérification des performances...$(NC)"
	$(FLUTTER) test --performance
	@echo "$(GREEN)✅ Tests de performance terminés$(NC)"
