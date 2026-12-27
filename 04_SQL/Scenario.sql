-- Aissatou Diallo / Global Logistics
-- Test de capacité | OTIF simulé
-- Régler les hypothèses dans la première ligne de paramètres.
WITH param(part,cout) AS (VALUES(0.40,6)),
base AS (SELECT SUM(OTIF) AS ok, SUM(Nombre) AS n, SUM(Tardif)-SUM(Double) AS eligibles
         FROM V_Metier WHERE Annee='2025')
SELECT (ok+ROUND(eligibles*part,0))/n AS Resultat,
       ROUND(eligibles*part,0)*cout AS Frais FROM base,param;
