--AJOUTER 5 UTILISATEURS 
INSERT INTO users(nom,email,phone,password)
VALUES
    ('Ahmed','ahmeduser@gmail.com','0601234567','Ahmed@123'),
    ('Amina','aminauser@gmail.com','0601020304','Amina@123'),
    ('Adam','adamuser@gmail.com','0614410101','Adam@123'),
    ('Marouan','marouanuser@gmail.com','0601010103','Marouan@123'),
    ('Mohammed','mohammeduser@gmail.com','0605000201','Mohammed@123');

--AJOUTER 6 TRAJETS
INSERT INTO trips
(ville_depart,ville_arrive,date_depart,heure,prix,nombre_places,conducteur_id)
VALUES
   ('Safi','Casablanca','2027-01-05','08:00:00',250.00,4,1),
   ('Agadir','Essaouira','2027-01-06','09:30:00',100.00,3,2),
   ('Nador','Al Hoceima','2027-01-07','10:00:00',200.00,5,3),
   ('Marrakech','Safi','2027-01-08','07:30:00',50.00,4,4),
   ('Oujda','Berkane','2027-01-09','11:00:00',100.00,3,5),
   ('Rabat','Agadir','2027-01-10','06:00:00',300.00,4,1);

--AJOUTER 8 RESERVATIONS
INSERT INTO reservations (status, nombre_places, user_id, trip_id)
VALUES 
    ('en_attente',1,2,5),
    ('confirmee',2,3,6),
    ('annulee',1,2,4),
    ('confirmee',2,5,1),
    ('en_attente',1,4,2),
    ('confirmee',1,5,3),
    ('confirmee',1,3,2),
    ('en_attente',2,2,4);

--AJOUTER 3 LES COMMENTAIRES
INSERT INTO reviews(commentaire,reservation_id)
VALUES 
    ('Très bon trajet, chauffeur ponctuel et sympathique',2),
    ('Service pratique, rapide et économique. Je recommande',4),
    ('Voyage confortable et bien organisé. Très satisfaite',6);

--AFFICHER LES TRAJETS AVEC LE NOM DU CONDUCTEUR
SELECT trips.id,trips.ville_depart,trips.ville_arrive,trips.prix,users.nom AS conducteur
FROM trips
INNER JOIN users ON trips.conducteur_id=users.id;

--COMPTER LES TRAJETS DE CHAQUE CONDUCTEUR
SELECT users.nom,COUNT(trips.id) AS trajets
FROM users LEFT JOIN trips ON users.id=trips.conducteur_id
GROUP BY users.id,users.nom;

--ADDITIONNER LES PLACES RESERVEES PAR TRAJET
SELECT trips.id,trips.ville_depart,trips.ville_arrive,SUM(reservations.nombre_places) AS places_reservees
FROM trips 
INNER JOIN reservations ON trips.id = reservations.trip_id WHERE reservations.status='confirmee'
GROUP BY trips.id,trips.ville_depart,trips.ville_arrive;

--MODIFIER UN PRIX 
UPDATE trips 
SET prix = 280 WHERE id =1;

--SUPPRIMER UN COMMENTAIRE
DELETE FROM reviews WHERE id=3;