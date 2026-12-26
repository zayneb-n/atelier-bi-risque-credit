SELECT s.segment_evaluation, COUNT(*) AS dossiers,
       SUM(f.mauvais_risque) AS mauvais_risques_observes,
       SUM(s.prediction_mauvais_risque) AS dossiers_signales,
       AVG(s.score_risque) AS score_moyen,
       COUNT(*) FILTER (WHERE f.mauvais_risque = 1 AND s.prediction_mauvais_risque = 1) AS tp,
       COUNT(*) FILTER (WHERE f.mauvais_risque = 0 AND s.prediction_mauvais_risque = 0) AS tn,
       COUNT(*) FILTER (WHERE f.mauvais_risque = 0 AND s.prediction_mauvais_risque = 1) AS fp,
       COUNT(*) FILTER (WHERE f.mauvais_risque = 1 AND s.prediction_mauvais_risque = 0) AS fn
FROM creditrisk.fact_scoring s
JOIN creditrisk.fact_credit f USING (id_dossier)
GROUP BY s.segment_evaluation
ORDER BY s.segment_evaluation;
