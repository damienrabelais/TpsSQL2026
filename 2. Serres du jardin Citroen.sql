-- 1. Lister toutes les plantes, avec affichage de tous les champs.
SELECT *
FROM PLANTE

-- 2. Lister les plantes (n°, nom) dont le nom commence par R
SELECT nomplante
FROM PLANTE
WHERE nomplante LIKE 'R%'

-- 3. Lister les plantes (noms), sans doublon
SELECT DISTINCT nomplante
FROM PLANTE

-- 4. Lister les plantes (noms) de la région n°6
SELECT nomplante
FROM PLANTE
WHERE noregion = 6;

-- 5. Lister les régions (noms) par ordre alphabétique descendant
SELECT nomregion
FROM REGION
ORDER BY nomregion DESC;

-- 6. Afficher le nombre de serres dans le jardin (= la base) (avec colonne 'renommée')
SELECT count(*) as "Nombre de serres"
FROM SERRE

-- 7. Afficher le nombre de bananier dans le jardin (avec colonne 'renommée')
SELECT count(*) as "Nombre de bananier"
FROM PLANTE
WHERE nomplante='Bananier'

-- 8. Afficher le nombre de plantes pour chaque région (n° région), dans la base
SELECT noregion, count(*) as "Nombre de plantes"
FROM PLANTE
GROUP BY noregion;

-- 9. Lister les régions (n°) représentées par plus de 2 plantes dans le jardin (HAVING)
SELECT noregion, count(*) as "Nombre de plantes"
FROM PLANTE
GROUP BY noregion
HAVING count(*) > 2;

-- 10. Lister les plantes (noms) avec, à côté, leur région d'origine (nom) (jointure simple)
SELECT nomplante,nomregion
FROM PLANTE
INNER JOIN REGION on (PLANTE.noregion=REGION.noregion)

-- 11. Lister les régions d'origine (noms), et plantes (noms) (jointure simple). Les résultats seront triés sur le nom de la région, puis le nom des plantes.
SELECT nomregion, nomplante
FROM PLANTE
INNER JOIN REGION ON (PLANTE.noregion=REGION.noregion)
ORDER BY nomregion, nomplante

-- 12. Lister les plantes (noms) de la serre n°3 (jointure simple). Les résultats seront triés sur le nom des plantes (alphabétique descendant).
SELECT nomplante
FROM PLANTE
INNER JOIN EMPLACEMENT ON (PLANTE.noplante = EMPLACEMENT.noplante)
WHERE noserre = 3
ORDER BY nomplante DESC;

-- 13. Lister les plantes (noms) d'Afrique (équatoriale et tropicale). La restriction sera obligatoirement faite sur le champ 'nomregion' : jointure simple). Les résultats seront triés sur le nom des plantes (tri alphabétique ascendant). Vous afficherez également le nom de la région d'origine de la plante 'à côté' du nom de la plante.
SELECT nomplante,nomregion
FROM PLANTE
INNER JOIN REGION ON (PLANTE.noregion = REGION.noregion)
WHERE nomregion LIKE 'Afrique%'
ORDER BY nomplante ASC;

-- 14. Afficher le nom des plantes de la serre Exoticus (recherche sur nom de la serre !) (Double jointure)
SELECT PLANTE.noplante, nomplante
FROM PLANTE
INNER JOIN EMPLACEMENT ON (PLANTE.noplante = EMPLACEMENT.noplante)
INNER JOIN SERRE ON (EMPLACEMENT.noserre = SERRE.noserre)
WHERE nomserre = 'Exoticus'

-- 15. Afficher le nombre de plantes originaires d'Europe (recherche sur nom de la région !) (Simple jointure)
SELECT COUNT(*) as "Nombre de plantes Européennes"
FROM PLANTE
INNER JOIN REGION ON (PLANTE.noregion=REGION.noregion)
WHERE  nomregion = 'Europe'

-- 16. Afficher les noregion, nom de région, nombre de plantes pour les régions ayant au minimum 2 plantes représentées dans le jardin (simple jointure, GROUP BY, HAVING)
SELECT PLANTE.noregion, nomregion, COUNT(*) as "Nombre de plantes"
FROM PLANTE
INNER JOIN REGION ON (PLANTE.noregion=REGION.noregion)
GROUP BY PLANTE.noregion,nomregion
Having COUNT(*) >=2

-- L’exécution de la requête peu être décomposée de la façon suivante : 
  -- a. Jointure « seule » : 
    SELECT *
    FROM PLANTE
    INNER JOIN REGION ON (PLANTE.noregion=REGION.noregion)
    -- Pour chaque plantes, les champs issus de REGION correspondants (à la plante) sont accolés à  aux champs de la plante. 
    -- b. Group by 
    SELECT PLANTE.noregion, nomregion, COUNT(*) as "Nombre de plantes"
    FROM PLANTE
    INNER JOIN REGION ON (PLANTE.noregion=REGION.noregion)
    GROUP BY PLANTE.noregion,nomregion
    -- Les lignes du résultat précédent sont groupées, par n° de Région, et comptées (le COUNT est fait pour chaque groupe ! Voir plus haut pour « lister » les lignes)
    -- c. Having
    SELECT PLANTE.noregion, nomregion, COUNT(*) as "Nombre de plantes"
    FROM PLANTE
    INNER JOIN REGION ON (PLANTE.noregion=REGION.noregion)
    GROUP BY PLANTE.noregion,nomregion
    Having COUNT(*) >=2

-- Seules les lignes pour lesquelles le « COUNT » est >=2 sont affichées…

-- 17. Afficher la fréquence de vaporisation moyenne pour la serre Georges Bouvet (nom de colonne à l'affichage : Fréquence Moyenne) (fonction AVG, double jointure)
SELECT AVG(frequence) as "Fréquence Moyenne"
FROM SERRE
INNER JOIN VAPORISATION ON (VAPORISATION.noserre=SERRE.noserre)
WHERE nomserre='Georges Bouvet'

-- 18. Afficher la fréquence de vaporisation moyenne pour chaque serre (noserre, nomserre) (nom de colonne à l'affichage : Fréquence Moyenne)
SELECT SERRE.noserre, nomserre, AVG(frequence) as "Fréquence Moyenne"
FROM VAPORISATION
INNER JOIN SERRE ON (VAPORISATION.noserre=SERRE.noserre)
GROUP BY SERRE.noserre, nomserre

-- 19. Afficher le nom des serres pour lesquelles la fréquence de vaporisation moyenne est supérieure à 13 (nom de colonne à l'affichage : Nom Serre, Fréquence Moyenne)
SELECT nomserre as "Nom Serre", AVG(frequence) as "Fréquence Moyenne"
FROM SERRE
INNER JOIN VAPORISATION ON (SERRE.noserre = VAPORISATION.noserre)
GROUP BY nomserre
Having AVG(frequence) > 13

-- 20. Afficher les noms des plantes qui ne sont pas dans la serre 'Exoticus' (NOT IN)
SELECT nomplante
FROM PLANTE
WHERE noplante not in (
    SELECT noplante
    FROM SERRE
    INNER JOIN EMPLACEMENT ON (SERRE.noserre=EMPLACEMENT.noserre)
    WHERE nomserre='Exoticus'
    )

-- 21. Afficher le nombre de plantes pour chaque région d'origine (n°, nom région) ( GROUP BY, JOINTURE A GAUCHE ou UNION)
-- Nota Bene : Pole Nord doit apparaître…  en SQL on peut écrire ce qui suit « SELECT nomregion, 10 FROM REGION », on aura à l’affichage toutes les régions, avec en colonne 1 : le nom de région, et en colonne 2 : 10 … pour toutes les lignes… le 10 est ‘forcé’)
-- Solution ‘approchée’
SELECT PLANTE.noregion, nomregion, COUNT(*)
FROM PLANTE
INNER JOIN REGION ON (PLANTE.noregion=REGION.noregion)
GROUP BY PLANTE.noregion, nomregion
-- … la région ‘Pole Nord’ n’apparaît pas… 
-- Solution complète : 
    SELECT PLANTE.noregion, nomregion, COUNT(*)
    FROM PLANTE
    INNER JOIN REGION ON (PLANTE.noregion=REGION.noregion)
    GROUP BY PLANTE.noregion, nomregion
    UNION
    SELECT noregion, nomregion, 0
    FROM REGION
    WHERE noregion not in (
        SELECT noregion
        FROM PLANTE
        )

-- La solution avec jointure externe à gauche est  plus judicieuse, on aura alors : 
SELECT r.noregion, nomregion, count(*)
FROM REGION r LEFT OUTER JOIN PLANTE p ON (r.noregion = p.noregion)
GROUP BY r.noregion
-- Mais on n’obtient pas le tout à fait le bon résultat. 
-- Le pôle nord apparait bien, avec  une plante à « null », mais est compté (nombre de plante = 1)
-- (Nota Bene : Toute la partie gauche de notre jointure, table REGION, est conservée. Jointure à gauche…)
-- Pour obtenir le bon résultat avec une jointure externe à gauche on comptera sur une colonne ayant ‘null’ pour valeur : 
SELECT r.noregion, nomregion, count(noplante)
FROM region r LEFT OUTER JOIN plante p ON (r.noregion = p.noregion)
GROUP BY r.noregion

-- 22. Afficher le nombre de plante par serre, devront apparaître pour les entêtes de colonne les noms suivants : n°Serre, Nom Serre, Nombre
-- A. Solution via avec Jointure Externe à gauche : 
    -- 1. Jointure externe à gauche
    SELECT *
    FROM SERRE 
    LEFT JOIN EMPLACEMENT ON (SERRE.noserre = EMPLACEMENT.noserre)
    -- 2. On groupe par serre et on compte sur noplante, ou noserre (à null pour les lignes 11 et 12)
    SELECT SERRE.noserre as "n°Serre", nomserre as "Nom Serre", COUNT(noplante) as Nombre
    FROM SERRE 
    LEFT JOIN EMPLACEMENT ON (SERRE.noserre = EMPLACEMENT.noserre)
    GROUP BY SERRE.noserre, nomserre


-- B. Solution via avec Union : 
    -- Solution ‘approchée’
    SELECT SERRE.noserre as "n°Serre", nomserre as "Nom Serre", COUNT(*) as Nombre
    FROM SERRE 
    INNER JOIN EMPLACEMENT ON (SERRE.noserre = EMPLACEMENT.noserre)
    GROUP BY SERRE.noserre, nomserre

    -- Les serres 4 et 5 ne sont pas présentes… 
    -- Solution complète: 
    SELECT SERRE.noserre as "n°Serre", nomserre as "Nom Serre", COUNT(*) as Nombre
    FROM SERRE 
    INNER JOIN EMPLACEMENT ON (SERRE.noserre = EMPLACEMENT.noserre)
    GROUP BY SERRE.noserre, nomserre
    UNION
    SELECT noserre as "n°Serre", nomserre as "Nom Serre", 0 as Nombre
    FROM SERRE
    WHERE noserre not in
        (SELECT noserre
        FROM EMPLACEMENT)
