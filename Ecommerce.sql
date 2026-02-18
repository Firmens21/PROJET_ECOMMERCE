--Création de la base de données ecommerce_mal

CREATE DATABASE ecommerce_mal;

--Création de la table clients

CREATE TABLE clients(
    id_clients SERIAL PRIMARY KEY,
    nom VARCHAR(50),
    email VARCHAR(100),
    ville VARCHAR(50)
);

--Suppression de la table vendeurs

DROP TABLE IF EXISTS vendeurs;

--Création de la table vendeurs

CREATE TABLE vendeurs (
    id_vendeurs SERIAL PRIMARY KEY,
    nom VARCHAR(50),
    ville VARCHAR(50),
    commission NUMERIC(5,2)
);

--Création de la table produits

CREATE TABLE produit(
    id_produi SERIAL PRIMARY KEY,
    nom_produit VARCHAR(100),
    categorie VARCHAR(50),
    prix NUMERIC(10,2),
    stock INT,
    id_vendeurs INT REFERENCES vendeurs(id_vendeurs)
);

--Création de la table commandes

CREATE TABLE commandes (
    id_commande SERIAL PRIMARY KEY,
    id_clients INT REFERENCES clients(id_clients),
    date_commande DATE,
    statut VARCHAR(30)
);

--Création de la table details_commande

CREATE TABLE details_commande (
    id_details SERIAL PRIMARY KEY,
    id_commande INT REFERENCES commandes(id_commande),
    id_produit INT REFERENCES produit(id_produit),
    quantite INT,
    prix_unitaire NUMERIC(10,2)
);
--Modification de la colonne id

ALTER TABLE produit
RENAME COLUMN id_produi TO id_produit;

--Insertion données dans la table clients

INSERT INTO clients (nom, email, ville) VALUES
('Client1','client1@gmail.com','Kinshasa'),
('Client2','client2@gmail.com','Lubumbashi'),
('Client3','client3@gmail.com','Goma'),
('Client4','client4@gmail.com','Matadi'),
('Client5','client5@gmail.com','Kinshasa'),
('Client6','client6@gmail.com','Lubumbashi'),
('Client7','client7@gmail.com','Goma'),
('Client8','client8@gmail.com','Matadi'),
('Client9','client9@gmail.com','Kinshasa'),
('Client10','client10@gmail.com','Lubumbashi'),
('Client11','client11@gmail.com','Goma'),
('Client12','client12@gmail.com','Matadi'),
('Client13','client13@gmail.com','Kinshasa'),
('Client14','client14@gmail.com','Lubumbashi'),
('Client15','client15@gmail.com','Goma'),
('Client16','client16@gmail.com','Matadi'),
('Client17','client17@gmail.com','Kinshasa'),
('Client18','client18@gmail.com','Lubumbashi'),
('Client19','client19@gmail.com','Goma'),
('Client20','client20@gmail.com','Matadi'),
('Client21','client21@gmail.com','Kinshasa'),
('Client22','client22@gmail.com','Lubumbashi'),
('Client23','client23@gmail.com','Goma'),
('Client24','client24@gmail.com','Matadi'),
('Client25','client25@gmail.com','Kinshasa'),
('Client26','client26@gmail.com','Lubumbashi'),
('Client27','client27@gmail.com','Goma'),
('Client28','client28@gmail.com','Matadi'),
('Client29','client29@gmail.com','Kinshasa'),
('Client30','client30@gmail.com','Lubumbashi');

--Insertion de données dans la table vendeurs

INSERT INTO vendeurs (nom, ville, commission) VALUES
('Vendeur1','Kinshasa',5),
('Vendeur2','Lubumbashi',6),
('Vendeur3','Goma',4),
('Vendeur4','Matadi',5),
('Vendeur5','Kinshasa',7),
('Vendeur6','Lubumbashi',5),
('Vendeur7','Goma',6),
('Vendeur8','Matadi',4),
('Vendeur9','Kinshasa',5),
('Vendeur10','Lubumbashi',6),
('Vendeur11','Goma',4),
('Vendeur12','Matadi',5),
('Vendeur13','Kinshasa',7),
('Vendeur14','Lubumbashi',5),
('Vendeur15','Goma',6),
('Vendeur16','Matadi',4),
('Vendeur17','Kinshasa',5),
('Vendeur18','Lubumbashi',6),
('Vendeur19','Goma',4),
('Vendeur20','Matadi',5),
('Vendeur21','Kinshasa',7),
('Vendeur22','Lubumbashi',5),
('Vendeur23','Goma',6),
('Vendeur24','Matadi',4),
('Vendeur25','Kinshasa',5),
('Vendeur26','Lubumbashi',6),
('Vendeur27','Goma',4),
('Vendeur28','Matadi',5),
('Vendeur29','Kinshasa',7),
('Vendeur30','Lubumbashi',5);

--Insertion de données dans la table produit

INSERT INTO produit (nom_produit, categorie, prix, stock, id_vendeurs) VALUES
('Laptop HP','Electronique',900,15,1),
('iPhone 13','Electronique',1100,10,2),
('T-shirt Nike','Vetement',40,50,3),
('Chaussures Adidas','Vetement',120,30,4),
('TV Samsung','Electronique',800,8,5),
('Montre Casio','Accessoire',70,40,6),
('Sac à dos','Accessoire',60,25,7),
('Tablette Lenovo','Electronique',500,12,8),
('Jeans Levis','Vetement',90,20,9),
('Ecouteurs JBL','Electronique',150,35,10),
('Clavier Logitech','Electronique',85,18,11),
('Souris HP','Electronique',45,22,12),
('Robe Zara','Vetement',75,14,13),
('Veste Puma','Vetement',130,16,14),
('Power Bank','Accessoire',50,28,15),
('Imprimante Canon','Electronique',300,9,16),
('Casque Sony','Electronique',200,13,17),
('Chemise','Vetement',55,40,18),
('Sandales','Vetement',35,60,19),
('Chargeur','Accessoire',25,70,20),
('Smart Watch','Electronique',250,11,21),
('Camera','Electronique',600,7,22),
('Pull','Vetement',65,19,23),
('Ceinture','Accessoire',30,45,24),
('PC Gamer','Electronique',1500,5,25),
('Jupe','Vetement',50,23,26),
('Baskets','Vetement',140,17,27),
('Disque Dur','Electronique',180,21,28),
('Bracelet','Accessoire',20,55,29),
('Router WiFi','Electronique',120,26,30);

--Insertion de données dans la table commande

INSERT INTO commandes (id_clients, date_commande, statut) VALUES
(1,'2025-01-01','Livre'),
(2,'2025-01-02','En cours'),
(3,'2025-01-03','Livre'),
(4,'2025-01-04','Annule'),
(5,'2025-01-05','Livre'),
(6,'2025-01-06','En cours'),
(7,'2025-01-07','Livre'),
(8,'2025-01-08','Livre'),
(9,'2025-01-09','Annule'),
(10,'2025-01-10','Livre'),
(11,'2025-01-11','Livre'),
(12,'2025-01-12','En cours'),
(13,'2025-01-13','Livre'),
(14,'2025-01-14','Livre'),
(15,'2025-01-15','Livre'),
(16,'2025-01-16','Annule'),
(17,'2025-01-17','Livre'),
(18,'2025-01-18','En cours'),
(19,'2025-01-19','Livre'),
(20,'2025-01-20','Livre'),
(21,'2025-01-21','Livre'),
(22,'2025-01-22','En cours'),
(23,'2025-01-23','Livre'),
(24,'2025-01-24','Livre'),
(25,'2025-01-25','Annule'),
(26,'2025-01-26','Livre'),
(27,'2025-01-27','Livre'),
(28,'2025-01-28','En cours'),
(29,'2025-01-29','Livre'),
(30,'2025-01-30','Livre');

--Insertion de données dans la table details_commande

INSERT INTO details_commande (id_commande, id_produit, quantite, prix_unitaire) VALUES
(1,1,1,900),
(2,2,1,1100),
(3,3,2,40),
(4,4,1,120),
(5,5,1,800),
(6,6,3,70),
(7,7,2,60),
(8,8,1,500),
(9,9,1,90),
(10,10,2,150),
(11,11,1,85),
(12,12,2,45),
(13,13,1,75),
(14,14,1,130),
(15,15,2,50),
(16,16,1,300),
(17,17,1,200),
(18,18,2,55),
(19,19,1,35),
(20,20,3,25),
(21,21,1,250),
(22,22,1,600),
(23,23,2,65),
(24,24,1,30),
(25,25,1,1500),
(26,26,2,50),
(27,27,1,140),
(28,28,1,180),
(29,29,3,20),
(30,30,1,120);

--QUESTIONS

-- Q1/ Top 5 des produits les plus chères

SELECT nom_produit, categorie, prix
FROM produit
ORDER BY prix DESC
LIMIT 5;

--Q2/ Clients de Kinshasa

SELECT *
FROM clients
WHERE ville = 'Kinshasa';

--Q3/Produits avec stock < 10

SELECT nom_produit, stock
FROM produit
WHERE stock < 10;

--Q4/Commandes en statut “Livré”

SELECT *
FROM commandes
WHERE statut = 'Livre';

--Q5/Nombre de commandes par client

SELECT c.id_clients, c.nom, COUNT(co.id_commande) AS nombre_commandes
FROM clients c
INNER JOIN commandes co
ON c.id_clients = co.id_clients
GROUP BY c.id_clients, c.nom
ORDER BY nombre_commandes DESC;

--Q6/ Revenu total généré

SELECT SUM(quantite*prix_unitaire) AS total_généré
FROM details_commande;

--Q7/ Revenu par ville

SELECT c.ville, SUM(quantite*prix_unitaire) AS revenue_ville
FROM details_commande d
INNER JOIN commandes co
ON d.id_commande = co.id_commande
INNER JOIN clients c
ON co.id_clients=c.id_clients
GROUP BY c.ville
ORDER BY revenue_ville DESC;

--Q8/ Prix moyen par catégorie

SELECT categorie, AVG(Prix) AS prix_moyen_cat
FROM produit
GROUP BY categorie
ORDER BY prix_moyen_cat DESC;

--Q9/ Vendeur générant le plus de chiffre d’affaires

SELECT v.nom, v.id_vendeurs, SUM(quantite*prix_unitaire) AS CA_vendeurs
FROM vendeurs v
FULL OUTER JOIN produit p
ON v.id_vendeurs=p.id_vendeurs
FULL OUTER JOIN details_commande d
ON p.id_produit=d.id_produit
GROUP BY v.nom, v.id_vendeurs
ORDER BY CA_vendeurs DESC
LIMIT 1;

--Q10/ Catégorie la plus vendue

SELECT p.categorie,SUM(d.quantite*d.prix_unitaire) AS top_cat
FROM produit p
FULL OUTER JOIN details_commande d
ON p.id_produit=d.id_produit
GROUP BY p.categorie
ORDER BY top_cat DESC
LIMIT 1;

--Q11/ Clients ayant commandé plus de 3 fois

SELECT c.id_clients, c.nom, COUNT(co.id_commande) AS plus_commande
FROM clients c
FULL OUTER JOIN commandes co
ON c.id_clients=co.id_clients
GROUP BY c.id_clients, c.nom
HAVING COUNT(co.id_commande)>3
ORDER BY plus_commande DESC
LIMIT 5;

--Q12/ Produits jamais vendus

SELECT p.nom_produit, p.categorie, co.statut, COUNT(co.id_commande) AS produit_jamais_vendu
FROM produit p
LEFT JOIN details_commande d
ON p.id_produit = d.id_produit
LEFT JOIN commandes co
ON co.id_commande = d.id_commande
AND co.statut ='Livre'
GROUP BY p.nom_produit, p.categorie, co.statut
HAVING COUNT(co.id_commande)=0;
