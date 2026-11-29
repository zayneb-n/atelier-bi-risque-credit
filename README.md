# Atelier BI – Prédiction du risque de défaut de paiement client

Projet réalisé dans le cadre du module **Atelier Business Intelligence** (M2 Business Analytics, Esprit School of Business, classe 2BA5).
Enseignant : M. Anis Ben Haddada.

**Auteure :** Zeineb Nouiri (projet réalisé en solo, tous rôles Scrum et techniques)

## 1. Problématique métier

Comment prédire le risque de défaut de paiement d'un client à partir de son profil et de son historique, afin d'aider le service crédit à fixer les limites de crédit et à cibler les relances ?

**Critère de succès :** un modèle qui identifie au moins 70 % des clients à risque (rappel sur la classe « défaut »), et le top 3 des facteurs explicatifs du risque.

## 2. Données

- **Source :** Statlog (German Credit Data), UCI Machine Learning Repository – https://archive.ics.uci.edu/dataset/144/statlog+german+credit+data
- **Volume :** 1 000 clients, 20 variables + 1 variable cible (bon / mauvais payeur)
- **Licence :** à vérifier et citer (page UCI)
- **Aucune donnée personnelle identifiable, aucune donnée d'entreprise.**

## 3. Méthodologie

- **Scrum** pour l'organisation du travail (Jira : backlog, sprints, burndown, vélocité).
- **CRISP-DM** pour la démarche d'analyse (6 phases, une epic Jira par phase).

| Sprint | Phase CRISP-DM | Incrément livré |
|---|---|---|
| Sprint 0 | 1. Compréhension du métier | Note de cadrage, Definition of Done, Product Backlog |
| Sprint 1 | 2. Compréhension des données | Dictionnaire de données, exploration, rapport de qualité |
| Sprint 2 | 3. Préparation des données | Script de préparation, journal des transformations, jeu final |
| Sprint 3 | 4. Modélisation | Modèles comparés |
| Sprint 4 | 5–6. Évaluation et déploiement | Métriques, tableau de bord Power BI, recommandations |

## 4. Organisation du dépôt

```
data/
  raw/          Données brutes, telles que téléchargées (non modifiées)
  processed/    Jeu de données préparé, prêt pour la modélisation
notebooks/      Notebooks Jupyter (exploration, préparation, modélisation, évaluation)
src/            Scripts Python réutilisables (téléchargement, préparation)
dashboard/      Tableau de bord Power BI (.pbix) et son export PDF
docs/
  scrum/        Product Backlog, Sprint Backlogs, Reviews, Rétrospectives, dailies, Excel de suivi
  crisp-dm/     Note de cadrage, dictionnaire de données, journal des transformations
  rapport/      Rapport final (PDF) et support de soutenance
```

## 5. Reproduire les résultats

Prérequis : Python 3.10 ou plus récent.

```bash
# 1. Installer les dépendances
pip install -r requirements.txt

# 2. Télécharger les données brutes dans data/raw/
python src/download_data.py

# 3. Ouvrir et exécuter les notebooks dans l'ordre (01, 02, 03...)
jupyter notebook notebooks/
```

## 6. Outils

| Catégorie | Outil |
|---|---|
| Gestion de projet agile | Jira (Scrum) |
| Versionnement | GitHub |
| Préparation des données | Python (pandas) |
| Analyse et modélisation | Python (scikit-learn) |
| Visualisation et BI | Power BI |
| Documentation | Markdown, Word |

## 7. Usage de l'IA

Conformément au cahier des charges, l'usage d'outils d'IA comme aide est déclaré dans le rapport (outil, usage, parties concernées).
