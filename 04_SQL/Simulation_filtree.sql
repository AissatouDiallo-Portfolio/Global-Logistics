-- Aissatou Diallo / Global Logistics
-- SQLite. Valeurs de test en première ligne, NULL autorise tous les groupes ou toutes les familles.
-- A = Correction (%). B = Coût unitaire (€). Entrer les taux en points de pourcentage.
-- Seuls les retards sans manque de colis sont corrigibles. Le nombre résolu est arrondi sur le périmètre choisi. Chaque scénario garde son propre arrondi.
WITH RECURSIVE
param(exercice,groupe_vise,famille_visee,a,b) AS (VALUES(2025,NULL,NULL,40,6)),
base AS (
 SELECT * FROM Mensuel JOIN param ON SUBSTR(Mois,1,4)=CAST(exercice AS TEXT)
 WHERE (groupe_vise IS NULL OR Groupe=groupe_vise) AND (famille_visee IS NULL OR Famille=famille_visee)
 AND a BETWEEN 0 AND 100 AND b BETWEEN 0 AND 30
)
SELECT (SUM(OTIF)+ROUND((SUM(Tardif)-SUM(Double))*MAX(a)/100.0,0))/NULLIF(SUM(Nombre),0) AS Resultat,
 ROUND((SUM(Tardif)-SUM(Double))*MAX(a)/100.0,0)*MAX(b) AS Frais FROM base;
