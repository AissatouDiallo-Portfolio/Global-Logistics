-- Aissatou Diallo / Global Logistics
-- Où agir pour livrer à temps et au complet ?  |  Exécuter dans Etude.sqlite
-- Évolution annuelle par segment
SELECT *, Indicateur1-LAG(Indicateur1) OVER (PARTITION BY Groupe ORDER BY Annee) AS Variation FROM V_Pilotage ORDER BY Annee,Groupe;

-- Charge des plateformes
SELECT Groupe, SUM(Tardif)-SUM(Double) AS Retard_seul,SUM(Incomplet)-SUM(Double) AS Manquant_seul,SUM(Double) AS Cumul,SUM(OTIF+Cible)-COUNT(*) AS Controle_zero FROM Faits GROUP BY Groupe;

-- Moyenne mobile simple des trois derniers indicateurs mensuels
WITH serie AS (SELECT Mois, 1.0*(SUM(OTIF))/NULLIF(SUM(Nombre),0) AS Valeur FROM Mensuel GROUP BY Mois) SELECT Mois,Valeur,AVG(Valeur) OVER(ORDER BY Mois ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS Tendance_3_mois FROM serie ORDER BY Mois;

-- Vingt premières lignes classées
SELECT ID, Groupe, Famille, ROUND(Score,4) AS Score, Cible FROM V_Revue ORDER BY Rang LIMIT 20;

-- Couverture du contrôle par segment
SELECT Groupe, COUNT(*) AS Cas, SUM(Cible) AS Positifs, SUM(CASE WHEN Rang<=260 THEN Cible ELSE 0 END) AS Trouves FROM V_Revue GROUP BY Groupe;