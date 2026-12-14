# Modèle logique de données

Clé primaire en **gras**, clé étrangère précédée de #.

- motos (**id**, immatriculation)
- livreurs (**id**, nom)
- depots (**id**, nom)
- zones (**id**, nom)
- trajets (**#depot_id**, **#zone_id**, distance_km)
- tournees (**id**, #livreur_id, #moto_id, #depot_id, #zone_id, debut, fin, recette, carburant)
  - (depot_id, zone_id) référence trajets
- pannes (**id**, #moto_id, date_debut, date_fin)
- versements_minimum (**#moto_id**, **date_application**, montant)
- parametres_salaire (**date_application**, pct_atteint, pct_non_atteint)
