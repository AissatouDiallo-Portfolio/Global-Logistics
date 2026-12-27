# Global Logistics | Chemins de filtre

Aissatou Diallo / Global Logistics

Les flèches suivent la propagation depuis les tables de référence vers le détail. Une flèche pointillée indique une relation inactive. Les paramètres de scénario peuvent rester sans relation physique.

```mermaid
flowchart LR
  T0["Calendrier"] --> T5["Operations"]
  T1["Entite"] --> T5["Operations"]
  T2["Categorie"] --> T5["Operations"]
  T0["Calendrier"] --> T6["Revue"]
  T1["Entite"] --> T6["Revue"]
  T2["Categorie"] --> T6["Revue"]
```

## Lecture du modèle

Une commande en retard et incomplète compte une seule fois parmi les échecs. Les volumes sont mesurés à la commande.

Seuls les retards sans manque de colis sont corrigibles. Le nombre résolu est arrondi sur le périmètre choisi. Chaque scénario garde son propre arrondi.

Le classement ne démontre pas la cause des incidents. Une amélioration de la ponctualité peut augmenter le coût de préparation.

## Habilitations

Les rôles restreignent des périmètres de lecture. Pour tester, ouvrir Modélisation, choisir Afficher comme et activer un seul rôle. Vérifier les totaux, le détail, les exclusions et le comportement après effacement. Les comptes et groupes se gèrent dans le service Power BI si le rapport est publié. Les droits de modification du modèle et les appartenances multiples demandent une vérification distincte.

Le fichier transmis peut être inspecté ou modifié par son destinataire. Les données intégrées à cet exercice sont simulées. Un rôle ne protège pas les copies locales des sources.

## Traçabilité

[Indicateurs et formules](Indicateurs.csv) · [Champs](Champs.csv) · [Relations et clés](Relations.csv) · [Permissions de lecture](Habilitations.csv)

La source de référence est le modèle sémantique du projet PBIP. Les exports Power Query et DAX séparés sont des copies pour lecture. Toute mise à jour impose de versionner les entrées, de rapprocher les agrégats et de rejouer la recette.
