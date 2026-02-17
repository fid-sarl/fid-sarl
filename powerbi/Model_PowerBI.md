# Architecture Power BI — Ferme Intégrée de Diakalel

## 1) Objectif décisionnel

Transformer les données opérationnelles Access en tableaux de bord décisionnels pour :

- performance production,
- performance commerciale,
- santé financière,
- impact emploi/inclusion,
- suivi projets durables (biogaz/compost).

## 2) Modèle de données cible (étoile)

### Tables de faits

- `FactVentes`
- `FactCharges`
- `FactProductionVegetale`
- `FactElevageSante`
- `FactPresence`
- `FactProjetsDurables`

### Tables de dimensions

- `DimDate`
- `DimProduit`
- `DimClient`
- `DimParcelle`
- `DimCulture`
- `DimPersonnel`
- `DimProjet`
- `DimCentreCout`

## 3) Flux d’alimentation

1. Données brutes saisies dans Access.
2. Requêtes Access de préparation (`qryBI_*`) : nettoyage, renommage, clés techniques.
3. Import Power BI via connecteur Access.
4. Modélisation + mesures DAX.
5. Publication et rafraîchissement (Power BI Service si disponible).

## 4) Pages de tableau de bord recommandées

1. **Direction Générale**
   - Chiffre d’affaires, charges, résultat net, cash in/out.
2. **Production & Rendement**
   - Rendement par culture/parcelle, coûts unitaires, tendances saisonnières.
3. **Ventes & Marché**
   - Volume vendu, panier moyen, top clients, répartition par canal.
4. **Ressources Humaines & Inclusion**
   - Effectif actif, part femmes, productivité horaire.
5. **Durabilité**
   - Volumes transformés en biogaz/compost, valeur économique générée.

## 5) Gouvernance KPI

- Propriétaire des données : Direction de la Ferme.
- Responsable mise à jour : équipe administrative.
- Fréquence de validation : hebdomadaire (opérationnel), mensuelle (stratégique).
- Dictionnaire KPI : versionné et partagé avec les partenaires.

