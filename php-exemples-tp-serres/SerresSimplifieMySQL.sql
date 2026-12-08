
CREATE TABLE REGION (
	noregion integer NOT NULL,
	nomregion varchar(60) NOT NULL,
	PRIMARY KEY (noregion)
);



CREATE TABLE PLANTE (
	noplante serial NOT NULL,
	nomplante varchar(60) NOT NULL,
	noregion integer NOT NULL,
	PRIMARY KEY (noplante),
	FOREIGN KEY(noregion) REFERENCES REGION(noregion)
);


INSERT INTO region VALUES (1, 'Amazonie');
INSERT INTO region VALUES (2, 'Afrique equatoriale');
INSERT INTO region VALUES (3, 'Antilles');
INSERT INTO region VALUES (5, 'Pole Nord');
INSERT INTO region VALUES (4, 'Europe');
INSERT INTO region VALUES (6, 'Australie');
INSERT INTO region VALUES (7, 'Afrique tropicale');


INSERT INTO plante VALUES (1543, 'Tabilga', 2);
INSERT INTO plante VALUES (2541, 'Locidus', 6);
INSERT INTO plante VALUES (1458, 'Bananier', 3);
INSERT INTO plante VALUES (1462, 'Bananier', 6);
INSERT INTO plante VALUES (1489, 'Cacaotier', 7);
INSERT INTO plante VALUES (3549, 'Lissurelle', 1);
INSERT INTO plante VALUES (3681, 'Coranil', 1);
INSERT INTO plante VALUES (2124, 'Rubra', 4);
INSERT INTO plante VALUES (2125, 'Caricina', 4);
INSERT INTO plante VALUES (2145, 'Carex', 4);