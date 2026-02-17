# Spécification fonctionnelle et technique — Outil Microsoft Access

## 1. Objectif du système

Déployer un outil Access complet pour :

- gérer les opérations quotidiennes de la ferme,
- tracer les coûts et revenus,
- suivre l’emploi (avec focus inclusion féminine),
- alimenter Power BI pour le pilotage stratégique.

## 2. Modules métiers

1. **Référentiels** : parcelles, cultures, espèces animales, unités, fournisseurs, clients.
2. **Production végétale** : campagnes, intrants, travaux, rendements.
3. **Élevage** : cheptel, alimentation, santé animale, reproduction, mortalité.
4. **Stocks** : entrées/sorties, inventaires, alertes seuil.
5. **Ventes & facturation** : ventes directes, contrats, encaissements.
6. **Finances & coûts** : charges fixes/variables, centres de coûts, marge brute.
7. **Ressources humaines** : personnel, contrats, présence, paie simplifiée.
8. **Projets durables** : biogaz, compost, valorisation des sous-produits.
9. **Reporting opérationnel** : états mensuels et exports pour Power BI.

## 3. Architecture technique recommandée

- **Front-End Access** (`FID_FrontEnd.accdb`) : formulaires, requêtes, états, macros, VBA.
- **Back-End Access** (`FID_BackEnd.accdb`) : tables de données.
- Liaison des tables via `External Data > Linked Table Manager`.
- Sauvegarde quotidienne automatisée du Back-End.

## 4. Formulaires clés

- `F_Menu_Principal`
- `F_Operation_Parcelle`
- `F_Suivi_Cheptel`
- `F_Sortie_Stock`
- `F_Vente`
- `F_Saisie_Charges`
- `F_Presence_Personnel`
- `F_Projet_Biogaz_Compost`

## 5. États (reports) clés

- Rentabilité par activité (mensuel/trimestriel)
- Coût de production par culture et par lot animal
- Productivité du personnel (incluant part féminine)
- Valorisation des déchets (biogaz/compost)
- Tableau de bord synthèse de direction

## 6. Règles de qualité des données

- Clés primaires auto-incrémentées sur toutes les tables transactionnelles.
- Intégrité référentielle activée.
- Listes déroulantes pour les champs de référence.
- Contrôles VBA sur quantités, prix unitaires, dates incohérentes.
- Historisation minimale : `CreatedAt`, `UpdatedAt`, `CreatedBy`.

## 7. Sécurité et gouvernance

- Séparation des profils : saisie, superviseur, direction.
- Chiffrement du fichier front-end distribué.
- Journal de modifications sur les tables critiques (`tblVentes`, `tblCharges`, `tblStockMouvements`).

## 8. Intégration Power BI

- Export des tables nettoyées (requêtes Access) vers des vues de consommation (`qryBI_*`).
- Actualisation planifiée de Power BI Desktop / Service.
- Modèle en étoile (dimensions + faits) pour performance analytique.

## 9. Plan de déploiement (8 semaines)

1. Cadrage et dictionnaire de données (S1)
2. Modélisation et création base (S2)
3. Formulaires de saisie (S3-S4)
4. États et contrôles VBA (S5)
5. Recette utilisateur (S6)
6. Connexion Power BI + KPIs (S7)
7. Formation + mise en production (S8)

