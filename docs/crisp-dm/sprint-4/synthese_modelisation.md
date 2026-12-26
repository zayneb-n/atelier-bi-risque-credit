# Synthèse de la modélisation

Le modèle retenu est **XGBoost**. Le choix repose sur une validation croisée stratifiée à cinq plis et un coût d'erreur de 5 pour un faux négatif contre 1 pour un faux positif. Le seuil choisi est de 0.14.

Sur les 200 dossiers de test indépendants, l'accuracy est de 57.0%, le rappel de 88.3%, le F1-score de 0.552 et l'AUC de 0.802. La matrice de confusion contient 61 vrais négatifs, 79 faux positifs, 7 faux négatifs et 53 vrais positifs.

Les 1 000 scores correspondent à 800 prédictions hors pli et 200 prédictions indépendantes de test. Le score mesure le risque historique estimé, sans calibration bancaire. Les résultats restent exploratoires et les écarts entre groupes nécessitent une validation sur un échantillon plus large.

Source : Hans Hofmann, Statlog (German Credit Data), UCI, https://doi.org/10.24432/C5NC77.
