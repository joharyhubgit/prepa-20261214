# Règles de gestion

1. Une tournée est faite par un seul livreur avec une seule moto, du début à la fin.
2. Un livreur peut changer de moto d'un jour à l'autre.
3. Dans une même journée, une moto a un seul livreur et un livreur a une seule moto.
4. Une tournée va d'un dépôt vers une zone de livraison (aller), puis revient au dépôt (retour).
5. La distance de l'aller est connue à l'avance pour chaque couple (dépôt, zone). Les km effectués = aller + retour.
6. Une tournée a une date et heure de début, une date et heure de fin, une recette et un montant de carburant.
7. Le bénéfice d'une tournée = recette − carburant.
8. Une moto peut être en panne sur une période (date de début, date de fin). Elle n'est alors pas disponible.
9. Une moto doit travailler 25 jours par mois. Taux de panne du mois = jours de panne / 25.
10. Le versement d'un livreur pour un jour = total des recettes de sa moto ce jour-là.
11. Chaque moto a un versement minimum.
12. Le livreur gagne 25 % du versement s'il est supérieur ou égal au minimum, 8 % sinon.
13. Les pourcentages et le versement minimum peuvent changer, sans modifier les anciens salaires.

### MLD
moto(id PK, immatriculation)
livreur(id PK, nom)
depot(id PK, nom)
zone(id PK, nom)
distance(#depot_id, #zone_id, km)  PK (depot_id, zone_id)
tournee(id PK, debut, fin, recette, carburant, #moto_id, #livreur_id, #depot_id, #zone_id)
panne(id PK, #moto_id, date_debut, date_fin)
versement_minimum(id PK, #moto_id, montant, date_application)
param_salaire(id PK, date_application, pct_haut, pct_bas)