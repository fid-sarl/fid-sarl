# Mesures DAX recommandées

```DAX
CA Total = SUM(FactVentes[Montant])
```

```DAX
Charges Totales = SUM(FactCharges[Montant])
```

```DAX
Résultat Net = [CA Total] - [Charges Totales]
```

```DAX
Marge % = DIVIDE([Résultat Net], [CA Total], 0)
```

```DAX
Effectif Actif = CALCULATE(DISTINCTCOUNT(DimPersonnel[PersonnelID]), DimPersonnel[Actif] = TRUE())
```

```DAX
Effectif Femmes = CALCULATE(DISTINCTCOUNT(DimPersonnel[PersonnelID]), DimPersonnel[Actif] = TRUE(), DimPersonnel[Sexe] = "F")
```

```DAX
Taux Emploi Féminin % = DIVIDE([Effectif Femmes], [Effectif Actif], 0)
```

```DAX
Production Biogaz = CALCULATE(SUM(FactProjetsDurables[QuantiteProduite]), DimProjet[TypeProjet] = "Biogaz")
```

```DAX
Production Compost = CALCULATE(SUM(FactProjetsDurables[QuantiteProduite]), DimProjet[TypeProjet] = "Compost")
```

```DAX
Coût Unitaire Production = DIVIDE(SUM(FactCharges[Montant]), SUM(FactProductionVegetale[Quantite]), 0)
```

