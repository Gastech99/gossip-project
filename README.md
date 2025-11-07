# Gossip Project

Une application Rails (projet de démonstration) qui gère des "gossips" (messages courts), tags, commentaires, likes, et messages privés.

## Résumé

Ce dépôt contient une application Ruby on Rails prête pour le développement local. Le projet utilise une base SQLite3 en développement, des tâches et outils de sécurité intégrés (Brakeman, bundler-audit), et des scripts d'exécution dans `bin/`.

> Note: Ce README est rédigé en français.

## Prérequis

- Ruby (utilisez rbenv ou rvm). Version recommandée: utilisez la version définie par le projet si elle est spécifiée dans `Gemfile` ou `.ruby-version`.
- Bundler
- SQLite3 (pour l'environnement de développement tel que présent dans `db/`)
- Node.js & yarn (si vous utilisez l'asset pipeline ou webpack/importmap selon configuration)
- Docker (optionnel)

## Installation locale

1. Clonez le dépôt:

```bash
git clone <repo-url> gossip_project
cd gossip_project
```

2. Installez Ruby (avec rbenv/rvm) puis Bundler et gemset si nécessaire:

```bash
# si vous utilisez rbenv
rbenv install <ruby-version> # si nécessaire
rbenv local <ruby-version>

gem install bundler
bundle install
```

3. Configurez la base de données et chargez les seeds:

```bash
bin/rails db:setup
# ou si vous préférez séparer
bin/rails db:create db:migrate db:seed
```

4. (Facultatif) Si le projet utilise les dépendances JS via `yarn`/`npm` :

```bash
# installez les dépendances JS si présentes
# yarn install
# ou
# npm install
```

## Lancer l'application

Démarrer le serveur Rails (mode développement) :

```bash
bin/rails server
# ou
bundle exec rails server
```

Puis ouvrez http://localhost:3000

Note: le dépôt contient des utilitaires dans `bin/` (ex: `bin/rails`, `bin/brakeman`, `bin/bundler-audit`). Utilisez les scripts fournis quand possible.

## Tests

Les tests Rails s'exécutent avec :

```bash
bin/rails test
# ou
bundle exec rails test
```

Les fixtures de test sont situées dans `test/fixtures/`.

## Qualité & sécurité

Le dépôt contient des outils utiles :

- Brakeman (analyse de sécurité statique) — un binaire est présent dans `bin/brakeman`.
- bundler-audit — pour vérifier les vulnérabilités des gems.
- rubocop (peut être présent dans le Gemfile) pour la qualité du code.

Exemples d'utilisation :

```bash
# sécurité
bin/brakeman -A
bin/bundler-audit check --update

# lint
bundle exec rubocop
```

## Docker (optionnel)

Le projet contient un `Dockerfile`. Pour exécuter avec Docker :

```bash
# construction
docker build -t gossip_project:latest .

# exécution (exemple basique)
docker run --rm -p 3000:3000 -e RAILS_ENV=development gossip_project:latest
```

Adaptez la commande (volumes, variables d'environnement, base de données) selon vos besoins.

## Structure principale du projet

- `app/` - contrôleurs, modèles, vues
- `config/` - routes, initializers, configuration d'environnement
- `db/` - migrations et seeds
- `bin/` - scripts utiles (rails, brakeman, bundler-audit, etc.)
- `test/` - tests et fixtures

## Développement et contribution

- Créez une branche descriptive pour chaque fonctionnalité/bugfix.
- Ajoutez des tests pour les nouvelles fonctionnalités.
- Respectez la configuration de style (Rubocop) si présente.

Exemple :

```bash
git checkout -b feat/ma-fonctionnalite
# développez, testez
git add .
git commit -m "Ajout: description"
git push origin feat/ma-fonctionnalite
```

## Points d'attention / Edge cases

- Vérifiez la version de Ruby utilisée par le projet avant d'installer les gems.
- En production, utilisez une base de données robuste (PostgreSQL/MySQL) au lieu de SQLite.

# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...
