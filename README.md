<p><a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/"><img src="visuels/projets.png" width="129" alt="Mes projets"></a> &nbsp; <a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/#GL/video"><img src="visuels/lecture.png" width="154" alt="Vidéo Power BI"></a> <a href="09_Note/Synthese.pdf"><img src="visuels/fiche.png" width="147" alt="Synthèse PDF"></a> <a href="#fichiers-et-code"><img src="visuels/sources.png" width="162" alt="Fichiers et code"></a></p>

<img src="visuels/entete.jpg" width="100%" alt="Global Logistics · Comment livrer à la fois à temps et au complet ?">

<table><tr><td width="43%"><a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/#GL/video"><img src="visuels/demo.jpg" width="100%" alt="Voir la vidéo Power BI · Global Logistics"></a></td><td valign="middle"><strong>À Lyon, 128 des 648 commandes de 2025 sont en retard. Parmi elles, 15 sont aussi incomplètes. Avancer leur livraison laisserait une partie du problème intacte.</strong><br><br>Je décalerais une vague de préparation à Lyon sur les créneaux saturés. Je suivrais les commandes complètes livrées à temps, le coût par commande et les colis préparés par heure.</td></tr></table>

| Service du réseau | Service à Lyon | Plafond sans retard |
| :--- | :--- | :--- |
| **85,6 %** | **73,5 %** | **94,1 %** |

Aissatou Diallo · Données simulées · [Télécharger la vidéo MP4](https://github.com/AissatouDiallo-Portfolio/Global-Logistics/raw/refs/heads/main/14_Videos/GL_PowerBI_Aissatou_Diallo.mp4) · [Rapport détaillé](08_Analyse/Analyse.pdf)

## Ma démarche

Je distingue les retards seuls, les commandes incomplètes livrées à temps et les cas qui cumulent les deux incidents. Je recalcule ensuite le taux de livraison à temps et au complet, ou OTIF, en corrigeant 40 % des retards seuls sur le réseau.

**Point de vigilance**

Les commandes incomplètes restent hors cible même si elles arrivent à l’heure. Le scénario doit donc être complété par un contrôle de la préparation.

## Fichiers et code

<a href="https://github.com/AissatouDiallo-Portfolio/Global-Logistics/archive/refs/heads/main.zip"><img src="visuels/zip.png" width="152" alt="Télécharger le projet complet en ZIP"></a>

Pour consulter les résultats sans logiciel supplémentaire, ouvrez la synthèse ou la vidéo. Pour explorer les mesures dans Power BI Desktop, décompressez le ZIP Power BI dans un dossier court et ouvrez **Aissatou_Diallo_GL.pbip** en conservant les dossiers associés. La vidéo illustre le fonctionnement attendu du rapport. Les contrôles locaux sont détaillés dans la [fiche de validation](17_Tests/Validation.pdf).

| Ressource | Contenu | Accès |
| --- | --- | --- |
| Synthèse | Décision proposée et principaux chiffres | [PDF](09_Note/Synthese.pdf) |
| Analyse détaillée | Hypothèses, résultats et limites | [PDF](08_Analyse/Analyse.pdf) |
| Power BI | Projet PBIP, modèle et fichiers associés | [ZIP](https://github.com/AissatouDiallo-Portfolio/Global-Logistics/raw/refs/heads/main/01_BI/GL_BI_Aissatou_Diallo.zip) |
| Guide Power BI | Ouverture du rapport et navigation | [PDF](01_BI/Guide/Guide.pdf) |
| Excel | Classeur de pilotage | [XLSX](https://github.com/AissatouDiallo-Portfolio/Global-Logistics/raw/refs/heads/main/03_Excel/Pilotage.xlsx) |
| Données Excel | Classeur source | [XLSX](https://github.com/AissatouDiallo-Portfolio/Global-Logistics/raw/refs/heads/main/03_Excel/Sources.xlsx) |
| SQL | Scenario.sql | [SQL](04_SQL/Scenario.sql) |
| Base SQLite | Données et vues à interroger | [SQLite](https://github.com/AissatouDiallo-Portfolio/Global-Logistics/raw/refs/heads/main/07_Data/Etude.sqlite) |
| Mesures DAX | Définition et calcul des indicateurs | [DAX](01_BI/DAX/Catalogue.dax) |
| Python | Préparation et analyse | [PY](05_Python/Analyse.py) |
| Notebook | Étapes de calcul et interprétation | [IPYNB](05_Python/Etude.ipynb) |
| Modélisation | Comparaison de modèles et réseau de neurones | [PY](06_DL/Reseau.py) |
| Données | Dictionnaire.csv | [CSV](https://github.com/AissatouDiallo-Portfolio/Global-Logistics/raw/refs/heads/main/07_Data/Dictionnaire.csv) |
| Présentation | Support de restitution | [PPTX](https://github.com/AissatouDiallo-Portfolio/Global-Logistics/raw/refs/heads/main/10_Slides/Comite.pptx) |
| Contrôles | Vérifications effectuées et limites | [PDF](17_Tests/Validation.pdf) |
| Vidéo | Aperçu simulé du rapport Power BI | [MP4](https://github.com/AissatouDiallo-Portfolio/Global-Logistics/raw/refs/heads/main/14_Videos/GL_PowerBI_Aissatou_Diallo.mp4) |

## Vérifier le résultat

Dans Etude.sqlite, Scenario.sql récupère 88 commandes sur les 220 en retard sans article manquant. Le réseau passe de 2 218 à 2 306 livraisons conformes sur 2 592, soit 89,0 %.

[Requêtes SQL](04_SQL) · [Scripts Python](05_Python) · [Données](07_Data) · [Documentation Power BI](01_BI) · [Tests](17_Tests)

---

© Aissatou Diallo · [Conditions de réutilisation](NOTICE.md) · [Mes projets](https://aissatoudiallo-portfolio.github.io/Horizon-Group/)
