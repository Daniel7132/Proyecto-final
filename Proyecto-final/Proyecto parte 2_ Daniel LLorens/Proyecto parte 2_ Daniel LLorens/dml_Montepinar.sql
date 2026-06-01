INSERT INTO Patrocinador VALUES
(1,'CocaCola','Privado','Bebidas'),
(2,'RedBull','Privado','Bebidas'),
(3,'BBVA','Banco','Finanzas'),
(4,'Santander','Banco','Finanzas'),
(5,'Mapfre','Seguro','Seguros'),
(6,'Repsol','Privado','Energia'),
(7,'Iberdrola','Privado','Energia'),
(8,'Movistar','Privado','Telecom'),
(9,'Orange','Privado','Telecom'),
(10,'Amazon','Privado','Tecnologia');
INSERT INTO Concierto VALUES
(1,'Concierto 1',500,'2024-01-10'),
(2,'Concierto 2',600,'2024-02-10'),
(3,'Concierto 3',700,'2024-03-10'),
(4,'Concierto 4',800,'2024-04-10'),
(5,'Concierto 5',900,'2024-05-10'),
(6,'Concierto 6',400,'2024-06-10'),
(7,'Concierto 7',300,'2024-07-10'),
(8,'Concierto 8',200,'2024-08-10'),
(9,'Concierto 9',100,'2024-09-10'),
(10,'Concierto 10',1000,'2024-10-10');
INSERT INTO Poseer VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);
INSERT INTO Musico VALUES
('12345678A','Juan Pérez','600111111'),
('23456789B','María López','600222222'),
('34567890C','Carlos Gómez','600333333'),
('45678901D','Ana Ruiz','600444444'),
('56789012E','David Martín','600555555'),
('67890123F','Lucía Sánchez','600666666'),
('78901234G','Javier Torres','600777777'),
('89012345H','Elena Navarro','600888888'),
('90123456I','Pablo Romero','600999999'),
('01234567J','Laura Molina','601000000');
INSERT INTO Fabricante VALUES
(1,'Yamaha','Japón'),
(2,'Roland','Japón'),
(3,'Fender','Estados Unidos'),
(4,'Gibson','Estados Unidos'),
(5,'Pearl','Japón'),
(6,'Selmer','Francia'),
(7,'Steinway & Sons','Alemania'),
(8,'Kawai','Japón'),
(9,'Buffet Crampon','Francia'),
(10,'Ibanez','Japón');
INSERT INTO Instrumento VALUES
(1,'Clásica'),
(2,'Eléctrica'),
(3,'Acústica'),
(4,'Metal'),
(5,'Madera'),
(6,'Compacta'),
(7,'Gran cola'),
(8,'Digital'),
(9,'Tradicional'),
(10,'Moderna');
INSERT INTO Tocar VALUES
(1,'12345678A'),
(2,'23456789B'),
(3,'34567890C'),
(4,'45678901D'),
(5,'56789012E'),
(6,'67890123F'),
(7,'78901234G'),
(8,'89012345H'),
(9,'90123456I'),
(10,'01234567J');
INSERT INTO Vender VALUES
(1,1,'12345678A'),
(2,2,'23456789B'),
(3,3,'34567890C'),
(4,4,'45678901D'),
(5,5,'56789012E'),
(6,6,'67890123F'),
(7,7,'78901234G'),
(8,8,'89012345H'),
(9,9,'90123456I'),
(10,10,'01234567J');
INSERT INTO Patrocinador VALUES
(11,'Coca-Cola','Privado','Bebidas'),
(12,'Red Bull','Privado','Bebidas'),
(13,'BBVA','Banco','Finanzas'),
(14,'Banco Santander','Banco','Finanzas'),
(15,'Mapfre','Privado','Seguros'),
(16,'Repsol','Privado','Energía'),
(17,'Iberdrola','Privado','Energía'),
(18,'Telefónica','Privado','Telecomunicaciones'),
(19,'Amazon','Privado','Tecnología'),
(20,'El Corte Inglés','Privado','Retail');
INSERT INTO Concierto VALUES
(11,'Concierto de Año Nuevo',1000,'2024-01-01'),
(12,'Festival de Primavera',1500,'2024-03-21'),
(13,'Semana Cultural',800,'2024-04-10'),
(14,'Gala Sinfónica',1200,'2024-05-15'),
(15,'Concierto Solidario',900,'2024-06-01'),
(16,'Festival de Verano',2000,'2024-07-20'),
(17,'Noches Musicales',700,'2024-08-05'),
(18,'Clásicos al Aire Libre',1100,'2024-09-10'),
(19,'Otoño Musical',950,'2024-10-18'),
(20,'Concierto de Navidad',1800,'2024-12-20');
INSERT INTO Participar VALUES
('12345678A',1,'2024-01-01','20:00'),
('23456789B',2,'2024-03-21','21:00'),
('34567890C',3,'2024-04-10','19:30'),
('45678901D',4,'2024-05-15','20:30'),
('56789012E',5,'2024-06-01','19:00'),
('67890123F',6,'2024-07-20','22:00'),
('78901234G',7,'2024-08-05','21:30'),
('89012345H',8,'2024-09-10','20:00'),
('90123456I',9,'2024-10-18','19:30'),
('01234567J',10,'2024-12-20','21:00');
INSERT INTO Sociedad VALUES
(1,'Sociedad Musical la lira de Alfaz del Pi',85,'12345678A'),
(2,'Ateneo Musical ',60,'23456789B'),
(3,'Banda Municipal La nova',70,'34567890C'),
(4,'Orquesta Sinfónica de Campello',95,'45678901D'),
(5,'Sociedad Musical de Granada',55,'56789012E'),
(6,'Banda de Málaga',50,'67890123F'),
(7,'Orquesta de Cádiz',65,'78901234G'),
(8,'Sociedad Coral de Jaén',40,'89012345H'),
(9,'Banda Provincial de Huelva',45,'90123456I'),
(10,'Filarmónica de Barcelona',100,'01234567J');
INSERT INTO Ensayo VALUES
(1,'2024-01-05',true),
(2,'2024-02-10',false),
(3,'2024-03-15',true),
(4,'2024-04-20',false),
(5,'2024-05-25',true),
(6,'2024-06-10',false),
(7,'2024-07-05',true),
(8,'2024-08-12',false),
(9,'2024-09-18',true),
(10,'2024-10-22',false);
INSERT INTO Agrupacion VALUES
(1,'Banda','Banda Municipal',1),
(2,'Orquesta','Orquesta Joven',2),
(3,'Coro','Coro Polifónico',3),
(4,'Banda','Banda Sinfónica',4),
(5,'Orquesta','Orquesta Clásica',5),
(6,'Coro','Coro Juvenil',6),
(7,'Banda','Banda Provincial',7),
(8,'Orquesta','Orquesta de Cámara',8),
(9,'Coro','Coro Regional',9),
(10,'Banda','Banda Filarmónica',10);
INSERT INTO Compositor VALUES
('11111111K','Ludwig van Beethoven','Clasicismo','Alemana',NULL),
('22222222L','Wolfgang A. Mozart','Clasicismo','Austriaca','11111111K'),
('33333333M','Johann S. Bach','Barroco','Alemana',NULL),
('44444444N','Frédéric Chopin','Romanticismo','Polaca','11111111K'),
('55555555O','Giuseppe Verdi','Romanticismo','Italiana',NULL),
('66666666P','Claude Debussy','Impresionismo','Francesa',NULL),
('77777777Q','Maurice Ravel','Impresionismo','Francesa','66666666P'),
('88888888R','Manuel de Falla','Nacionalismo','Española',NULL),
('99999999S','Isaac Albéniz','Nacionalismo','Española',NULL),
('10101010T','Joaquín Rodrigo','Siglo XX','Española','88888888R');
INSERT INTO Obra VALUES
(1,'—',1808,'11111111K'),
(2,'—',1788,'22222222L'),
(3,'—',1721,'33333333M'),
(4,'—',1832,'44444444N'),
(5,'—',1853,'55555555O'),
(6,'—',1905,'66666666P'),
(7,'—',1928,'77777777Q'),
(8,'—',1915,'88888888R'),
(9,'—',1892,'99999999S'),
(10,'—',1939,'10101010T');

INSERT INTO Certamen VALUES
(1,1,2020,'Nacional','Clásico'),
(2,2,2021,'Nacional','Sinfónico'),
(3,3,2022,'Internacional','Clásico'),
(4,4,2023,'Internacional','Moderno'),
(5,5,2024,'Regional','Bandas'),
(6,6,2019,'Nacional','Coral'),
(7,7,2018,'Internacional','Orquestal'),
(8,8,2020,'Regional','Clásico'),
(9,9,2021,'Nacional','Sinfónico'),
(10,10,2022,'Internacional','Mixto');
INSERT INTO Patrocinador (id, nombre, tipo, sector) VALUES
(21, 'TechCorp', 'Oro', 'Tecnología'),
(22, 'MusicLife', 'Plata', 'Entretenimiento'),
(23, 'Foodies', 'Bronce', 'Alimentación');

