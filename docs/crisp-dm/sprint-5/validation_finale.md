# Validation de bout en bout

Les données sources et les fichiers de scoring ont été rapprochés par identifiant de dossier. Les contrôles d'intégrité PostgreSQL du Sprint 2 ne signalent ni doublon ni référence orpheline. Le chargement du Sprint 5 confirme la correspondance des 1 000 scores avec Neon.

| Contrôle | Résultat |
|---|---|
| Empreinte du fichier source | Concordante avec les métadonnées du modèle |
| Identifiants des scores | 1 000 identifiants distincts, de 1 à 1 000 |
| Classe source par identifiant | Concordante |
| Prédiction au seuil de 0,14 | Concordante |
| Scores chargés dans Neon | 1 000 |
| Dossiers signalés | 633 |
| Score moyen | 29,80 / 100 |
| Test indépendant | 200 dossiers |
| Matrice de confusion | VP 53, VN 61, FP 79, FN 7 |
| Rappel / précision / accuracy | 88,3 % / 40,2 % / 57,0 % |
| ROC-AUC | 0,802 |
| Rapport Power BI | Quatre pages présentes, indicateurs de scoring concordants |
| Filtre du dashboard prédictif | Réponse interactive constatée |

L'importance globale des variables est calculée par permutation sur le test du Sprint 4 ; elle n'est pas recalculée par les filtres du rapport. Le résultat reste celui d'un prototype académique et ne valide pas un processus bancaire de décision automatique.
