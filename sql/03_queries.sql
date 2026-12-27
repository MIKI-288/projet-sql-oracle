-- 1. Verification de l'eligibilite avant depart
SELECT * FROM V_ELIGIBILITE_DEPART ORDER BY numero_dossard;

-- 2. Classement final (temps officiel + penalites) par sexe sur le Marathon
SELECT
    c.sexe,
    i.numero_dossard,
    c.nom,
    c.prenom,
    (ch.temps_ecoule_sec + ch.penalite_sec) AS temps_total_sec,
    RANK() OVER (
        PARTITION BY c.sexe
        ORDER BY (ch.temps_ecoule_sec + ch.penalite_sec) ASC
    ) AS rang_sexe
FROM CHRONO ch
JOIN INSCRIPTION i ON i.id_inscription = ch.id_inscription
JOIN COUREUR c ON c.id_coureur = i.id_coureur
JOIN POINT_CONTROLE p ON p.id_point = ch.id_point
WHERE p.libelle = 'Arrivee Marathon'
  AND i.statut = 'TERMINE';

-- 3. Taux d'abandon par epreuve
SELECT
    e.nom_epreuve,
    COUNT(*) AS total_inscrits,
    SUM(CASE WHEN i.statut = 'ABANDON' THEN 1 ELSE 0 END) AS nb_abandons,
    ROUND(
        100 * SUM(CASE WHEN i.statut = 'ABANDON' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS taux_abandon_pct
FROM INSCRIPTION i
JOIN EPREUVE e ON e.id_epreuve = i.id_epreuve
GROUP BY e.nom_epreuve;
