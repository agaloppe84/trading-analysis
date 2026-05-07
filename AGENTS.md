# Trading Analysis — Instructions Codex

## Objectif

Construire une app locale personnelle d’analyse de marché et de paper trading.

Le projet doit rester strictement limité à:

/Users/work/Trading/trading-analysis

## Règle absolue d’isolation

Ne jamais modifier, lire ou écrire hors de:

/Users/work/Trading/trading-analysis

Ne jamais modifier, lire ou écrire dans:
- mes projets Ruby on Rails
- mes projets Astra
- mes bases PostgreSQL
- mes fichiers Rails
- mes fichiers Ruby
- mes fichiers système
- ~/.zshrc
- ~/.bash_profile
- ~/.profile

Ne jamais utiliser:
- sudo
- brew install
- brew services
- npm install -g
- pip install hors venv
- gem install
- bundle install
- rails
- rake
- createdb
- dropdb
- psql
- launchctl
- docker, sauf demande explicite

Toutes les dépendances doivent être installées localement dans:

/Users/work/Trading/trading-analysis

## Stack autorisée

Frontend:
- React
- Vite
- TypeScript
- CSS simple

Backend:
- Python
- FastAPI
- Pydantic
- SQLite
- DuckDB
- ibapi
- OpenAI SDK

DB:
- SQLite pour l’état applicatif
- DuckDB/Parquet pour analytics et backtests
- Pas de PostgreSQL au MVP

## Sécurité trading

Valeurs par défaut obligatoires:
- BROKER_MODE=paper
- EXECUTION_MODE=readonly
- ALLOW_LIVE_ORDERS=false
- MAX_LIVE_ORDER_EUR=0

Interdictions MVP:
- aucun endpoint d’ordre live
- aucun transfert bancaire
- aucun retrait
- aucun dépôt
- aucun ordre live
- aucun ordre marché
- aucun levier
- aucun short
- aucun CFD
- aucune option
- aucun future

L’IA ne doit jamais appeler directement une fonction broker d’exécution.

## Installation

Avant d’installer une dépendance:
- expliquer pourquoi elle est nécessaire
- vérifier qu’elle s’installe localement
- ne jamais installer globalement
- demander validation si réseau requis

## Après chaque tâche

Résumer:
- fichiers créés ou modifiés
- commandes exécutées
- dépendances installées
- tests/checks lancés
- confirmer si quelque chose a été écrit hors /Users/work/Trading/trading-analysis