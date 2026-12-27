-- Aissatou Diallo / Global Logistics
CREATE INDEX IF NOT EXISTS i_date ON Faits(Mois,Groupe,Famille);
CREATE UNIQUE INDEX IF NOT EXISTS i_faits ON Faits(ID);
DROP VIEW IF EXISTS V_Metier;
CREATE VIEW V_Metier AS
 SELECT substr(Mois,1,4) AS Annee, Mois,Groupe,Famille, Nombre, Cible, Alertes, OTIF,Tardif,Incomplet,Double,Colis,Minutes,Cout FROM Mensuel;
DROP VIEW IF EXISTS V_Revue;
CREATE VIEW V_Revue AS SELECT f.*,s.Score,s.Rang FROM Faits f JOIN Scores s ON f.ID=s.ID;
DROP VIEW IF EXISTS V_Pilotage;
CREATE VIEW V_Pilotage AS
 SELECT Annee,Groupe,
    1.0*(SUM(OTIF))/NULLIF(SUM(Nombre),0) AS Indicateur1  -- Livraisons OTIF
,
    1.0*(SUM(Tardif))/NULLIF(SUM(Nombre),0) AS Indicateur2  -- Retards
,
    1.0*(SUM(Colis)*60)/NULLIF(SUM(Minutes),0) AS Indicateur3  -- Colis par heure
,
    1.0*(SUM(Cout))/NULLIF(SUM(Nombre),0) AS Indicateur4  -- Coût par commande
 FROM V_Metier GROUP BY Annee,Groupe;
