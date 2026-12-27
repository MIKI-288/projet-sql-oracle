INSERT INTO EPREUVE (nom_epreuve, distance_km, age_minimum) VALUES ('10 km', 10.00, 16);
INSERT INTO EPREUVE (nom_epreuve, distance_km, age_minimum) VALUES ('Semi-marathon', 21.10, 18);
INSERT INTO EPREUVE (nom_epreuve, distance_km, age_minimum) VALUES ('Marathon', 42.19, 20);

INSERT INTO COUREUR (nom, prenom, sexe, date_naissance) VALUES ('El Amrani', 'Youssef', 'H', DATE '1998-04-12');
INSERT INTO COUREUR (nom, prenom, sexe, date_naissance) VALUES ('Benali', 'Salma', 'F', DATE '2001-09-23');
INSERT INTO COUREUR (nom, prenom, sexe, date_naissance) VALUES ('Tazi', 'Mehdi', 'H', DATE '1987-01-05');
INSERT INTO COUREUR (nom, prenom, sexe, date_naissance) VALUES ('Idrissi', 'Nadia', 'F', DATE '1994-11-18');

INSERT INTO INSCRIPTION (id_coureur, id_epreuve, numero_dossard, certificat_valide, statut) VALUES (1, 3, 1001, 'O', 'TERMINE');
INSERT INTO INSCRIPTION (id_coureur, id_epreuve, numero_dossard, certificat_valide, statut) VALUES (2, 2, 2001, 'N', 'INSCRIT');
INSERT INTO INSCRIPTION (id_coureur, id_epreuve, numero_dossard, certificat_valide, statut) VALUES (3, 3, 1002, 'O', 'TERMINE');
INSERT INTO INSCRIPTION (id_coureur, id_epreuve, numero_dossard, certificat_valide, statut) VALUES (4, 3, 1003, 'O', 'ABANDON');

INSERT INTO POINT_CONTROLE (id_epreuve, libelle, km_position) VALUES (3, 'Semi', 21.10);
INSERT INTO POINT_CONTROLE (id_epreuve, libelle, km_position) VALUES (3, 'Arrivee Marathon', 42.19);

INSERT INTO CHRONO (id_inscription, id_point, temps_ecoule_sec, penalite_sec) VALUES (1, 1, 5120, 0);
INSERT INTO CHRONO (id_inscription, id_point, temps_ecoule_sec, penalite_sec) VALUES (1, 2, 10480, 30);
INSERT INTO CHRONO (id_inscription, id_point, temps_ecoule_sec, penalite_sec) VALUES (3, 1, 4980, 0);
INSERT INTO CHRONO (id_inscription, id_point, temps_ecoule_sec, penalite_sec) VALUES (3, 2, 10610, 0);
INSERT INTO CHRONO (id_inscription, id_point, temps_ecoule_sec, penalite_sec) VALUES (4, 1, 5600, 0);

COMMIT;
