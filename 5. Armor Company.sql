-- 1. Obtenir les départements (numéro, nom) ayant des employés.
SELECT nodepartement, nomdepartement
FROM Departement
WHERE nodepartement in 
(SELECT nodepartement 
FROM Employe);
-- Ou: 
SELECT Distinct d.nodepartement, nomdepartement
FROM Departement d
INNER JOIN Employe e ON (d.nodepartement = e.nodepartement)

-- 2. Donner la liste des employés (numéro, nom) non vendeurs.
SELECT noemploye, nomemploye
FROM Employe
WHERE fonction <> 'VENDEUR';

-- 3. Donner les employés embauchés entre le 01-01-1981 et le 30-06-81.
SELECT noemploye, nomemploye
FROM Employe
WHERE dateembauche between '1981-01-01' AND '1981-06-30';

-- 4. Donner le salaire le plus élevé et le salaire le plus bas par département et fonction. 
SELECT nomdepartement, fonction, max(salaire) as Maximum, min(salaire) as Minimum
FROM Employe e
INNER JOIN Departement d ON (e.nodepartement = d.nodepartement)
GROUP BY nomdepartement, fonction;

-- 5. Donner pour chaque département : son nom, le nombre d’employés et la moyenne des salaires.
SELECT nomdepartement, COUNT(*), AVG(salaire)
FROM Employe e
INNER JOIN Departement d ON (e.nodepartement = d.nodepartement)
GROUP BY nomdepartement;

-- 6. Donner le montant total des commissions des vendeurs. 
SELECT sum(commission) as "Total_Commissions"
FROM Employe
WHERE fonction = 'VENDEUR';

-- 7. Donner La liste des employés (son nom, sa fonction et le nom de son département) par ordre alphabétique.
SELECT nomemploye, fonction, nomdepartement
FROM Employe e
INNER JOIN Departement d ON (e.nodepartement = d.nodepartement)
ORDER BY nomemploye;	
 
-- 8. Donner le nom et la fonction de la dernière personne embauchée dans le département ‘COMPTABILITE’.
SELECT nomemploye, fonction
FROM Employe e
INNER JOIN Departement d ON (e.nodepartement = d.nodepartement)
WHERE nomdepartement='COMPTABILITE' AND dateembauche =
    (SELECT max(dateembauche)
    FROM Employe e
    INNER JOIN Departement d ON (e.nodepartement = d.nodepartement)
    WHERE nomdepartement='COMPTABILITE');

-- 9. Lister les employés (no, nom) dont le salaire est supérieur à la moyenne des salaires.
SELECT noemploye, nomemploye
FROM Employe
WHERE salaire > 
    (SELECT AVG(salaire)
    FROM Employe);

-- 10. Donner le nombre d’employés n’ayant pas de responsable.
SELECT COUNT(*)
FROM Employe
WHERE noresponsable is null;

-- 11. Donner la liste des employés (numéro, nom et fonction) avec le nom de leur responsable.
SELECT e.noemploye, e.nomemploye, e.fonction, r.nomemploye
FROM Employe e
INNER JOIN Employe r ON (e.noresponsable = r.noemploye)
-- Autojointure ( !), jointure entre Employe et Employe, obligation de passer par des alias !

-- 12. On peut constater que le chef ne figure pas dans la liste de la question précédente (c'est logique car il n'a pas de responsable), il est demandé de l'ajouter dans cette liste (jointure externe à gauche … ou UNION).
-- Jointure externe à gauche : 
SELECT e.noemploye, e.nomemploye, e.fonction, r.nomemploye
FROM Employe e
LEFT OUTER JOIN Employe r ON (e.noresponsable = r.noemploye)
 
-- Union : 
SELECT e.noemploye, e.nomemploye, e.fonction, r.nomemploye
FROM Employe e, Employe r
WHERE e.noresponsable = r.noemploye
  UNION
SELECT noemploye, nomemploye, fonction, NULL
FROM Employe
WHERE noresponsable is NULL;

-- 13. Donner la liste des employés dont le nom commence par A.
SELECT noemploye, nomemploye
FROM Employe
WHERE nomemploye LIKE 'A%';

-- 14. Donner la liste des employés (numéro, nom) avec leur salaire total ordonnée sur le nom de l'employé ; attention si on ajoute NULL à un nombre, le résultat vaut NULL.
SELECT nomemploye, salaire+COALESCE(commission, 0)
FROM employe
-- Ou  
SELECT noemploye, nomemploye, salaire
FROM Employe
WHERE fonction <> 'VENDEUR'
  UNION
SELECT noemploye, nomemploye, salaire + commission
FROM Employe
WHERE fonction = 'VENDEUR'
ORDER BY nomemploye;

-- 15. Augmenter les salaires des vendeurs de 1%.
UPDATE Employe
SET salaire = salaire *1.01
WHERE fonction = 'VENDEUR';

-- 16. Insérer un département (la seule contrainte est que le numéro doit être égal au dernier + 10).
Insert into Departement VALUES (
(SELECT max(nodepartement)+10 FROM Departement), 'INFORMATIQUE', 'NEW-YORK');

