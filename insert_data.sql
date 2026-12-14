INSERT INTO motos (id, immatriculation) VALUES
(1, '1234 TAA'),
(2, '5678 TBB'),
(3, '9012 TBC'),
(4, '3456 TBD');

INSERT INTO livreurs (id, nom) VALUES
(1, 'Rakoto'),
(2, 'Rabe'),
(3, 'Randria'),
(4, 'Rasoa');

INSERT INTO depots (id, nom) VALUES
(1, 'Andraharo'),
(2, 'Anosizato');

INSERT INTO zones (id, nom) VALUES
(1, 'Analakely'),
(2, 'Ivandry'),
(3, 'Itaosy'),
(4, 'Ankorondrano');

INSERT INTO trajets (depot_id, zone_id, distance_km) VALUES
(1, 1, 10),
(1, 2, 12),
(1, 3, 18),
(1, 4, 8),
(2, 1, 9),
(2, 2, 16),
(2, 3, 11),
(2, 4, 13);

INSERT INTO pannes (moto_id, date_debut, date_fin) VALUES
(2, '2026-10-28', '2026-11-04'),
(3, '2026-10-12', '2026-10-14'),
(1, '2026-11-18', '2026-11-19'),
(4, '2026-12-10', NULL);

INSERT INTO versements_minimum (moto_id, date_application, montant) VALUES
(1, '2026-10-01', 50000),
(2, '2026-10-01', 50000),
(3, '2026-10-01', 45000),
(4, '2026-10-01', 55000),
(1, '2026-11-01', 55000);

INSERT INTO parametres_salaire (date_application, pct_atteint, pct_non_atteint) VALUES
('2026-10-01', 25, 8),
('2026-11-16', 27, 10);