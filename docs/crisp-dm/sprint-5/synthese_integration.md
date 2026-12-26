# Intégration du scoring

Le modèle XGBoost, retenu au Sprint 4, est intégré dans la base creditrisk_dw via la table creditrisk.fact_scoring. La clé id_dossier relie chaque prédiction à la table fact_credit.

Les contrôles confirment l'identité du jeu de données source et la correspondance des 1000 scores. Les deux segments sont conservés : 800 dossiers de développement avec scores hors pli et 200 dossiers de test indépendants.

Au seuil de 0.14, le rappel sur le test atteint 88.3% et l'accuracy 57.0%. Le modèle reste un prototype académique fondé sur une classe historique de risque non calibrée.

La validation de la restitution Power BI constitue une étape distincte de la validation du chargement.
