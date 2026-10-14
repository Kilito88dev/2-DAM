USE ProyectoPeluqueria;

-- =========================
-- ROLES
-- =========================
INSERT INTO Rol (Descripcion) VALUES
('Administrador'),
('Usuario'),
('Trabajador'),
('Jefe de Salon'),
('Recepcion'),
('Estilista'),
('Colorista'),
('Barbero'),
('Aprendiz'),
('Invitado'),
('Supervisor'),
('Contable'),
('Marketing'),
('RRHH'),
('Tecnico'),
('Gerente'),
('Proveedor'),
('Auditor'),
('Cliente Premium'),
('Cliente Normal');

-- =========================
-- PERMISOS
-- =========================
INSERT INTO Permisos (Descripcion) VALUES
('Acceso total'),
('Gestion usuarios'),
('Gestion clientes'),
('Gestion citas'),
('Gestion servicios'),
('Ver facturas'),
('Crear facturas'),
('Modificar facturas'),
('Eliminar citas'),
('Acceso parcial'),
('Ver agenda'),
('Modificar agenda'),
('Gestion empleados'),
('Ver estadisticas'),
('Exportar datos'),
('Importar datos'),
('Configurar sistema'),
('Acceso contable'),
('Acceso marketing'),
('Solo lectura');

-- =========================
-- CLIENTES
-- =========================
INSERT INTO Cliente VALUES
(1,'Jose','Saez','Garcia',600111222,'Corte clásico, siempre por la mañana','ES11-1111'),
(2,'Maria','Lopez','Saez',600111223,'Mechas rubias cada 2 meses','ES11-2222'),
(3,'Juan','Garcia','Perez',600111224,'Rapado lateral, barba','ES11-3333'),
(4,'Laura','Perez','Lopez',600111225,'Corte bob, tardes','ES11-4444'),
(5,'Carlos','Martinez','Ruiz',600111226,'Degradado alto','ES11-5555'),
(6,'Ana','Ruiz','Saez',600111227,'Color cobrizo','ES11-6666'),
(7,'David','Moreno','Gil',600111228,'Corte clásico','ES11-7777'),
(8,'Sara','Gil','Moreno',600111229,'Mechas balayage','ES11-8888'),
(9,'Miguel','Torres','Lopez',600111230,'Corte rápido','ES11-9999'),
(10,'Paula','Hernandez','Diaz',600111231,'Prefiere sábados','ES11-1010'),
(11,'Adrian','Sanchez','Ruiz',600111232,'Barba larga','ES11-1112'),
(12,'Cristina','Diaz','Lopez',600111233,'Corte recto','ES11-1113'),
(13,'Raul','Navarro','Perez',600111234,'Fade medio','ES11-1114'),
(14,'Elena','Vidal','Saez',600111235,'Mechas suaves','ES11-1115'),
(15,'Javi','Romero','Torres',600111236,'Corte juvenil','ES11-1116'),
(16,'Noelia','Castro','Martinez',600111237,'Color fantasía','ES11-1117'),
(17,'Pablo','Ortega','Gil',600111238,'Corte militar','ES11-1118'),
(18,'Isabel','Molina','Perez',600111239,'Recogidos','ES11-1119'),
(19,'Alfonso','Cano','Ruiz',600111240,'Siempre lunes','ES11-1120'),
(20,'Lucia','Benitez','Saez',600111241,'Flequillo','ES11-1121');

-- =========================
-- USUARIOS
-- =========================
INSERT INTO Usuario (Nombre_usuario,Password,eMail,`Tipo _ Usuario`,Rol_Id_rol,Cliente_idCliente) VALUES
('admin','admin123','admin@pelu.com',1,1,1),
('jose','1234','jose@mail.com',2,2,1),
('maria','1234','maria@mail.com',2,2,2),
('juan','1234','juan@mail.com',2,2,3),
('laura','1234','laura@mail.com',2,2,4),
('carlos','1234','carlos@mail.com',2,2,5),
('ana','1234','ana@mail.com',2,2,6),
('david','1234','david@mail.com',2,2,7),
('sara','1234','sara@mail.com',2,2,8),
('miguel','1234','miguel@mail.com',2,2,9),
('paula','1234','paula@mail.com',2,2,10),
('adrian','1234','adrian@mail.com',2,3,11),
('cristina','1234','cris@mail.com',2,3,12),
('raul','1234','raul@mail.com',2,3,13),
('elena','1234','elena@mail.com',2,3,14),
('javi','1234','javi@mail.com',2,3,15),
('noelia','1234','noelia@mail.com',2,3,16),
('pablo','1234','pablo@mail.com',2,3,17),
('isabel','1234','isa@mail.com',2,3,18),
('alfonso','1234','alfonso@mail.com',2,4,19);

-- =========================
-- PROFESIONALES
-- =========================
INSERT INTO Profesional VALUES
(1,'CortePlus',12345678,'Calle Mayor 1',600900001,NOW(),'Especialistas en corte',1),
(2,'BarberPro',22345678,'Calle Sol 3',600900002,NOW(),'Barbería moderna',12),
(3,'ColorArt',32345678,'Av. Moda 5',600900003,NOW(),'Color y mechas',13),
(4,'HairStyle',42345678,'Plaza Centro 2',600900004,NOW(),'Peinados eventos',14),
(5,'UrbanCut',52345678,'Calle Joven 9',600900005,NOW(),'Estilo urbano',15),
(6,'ClassicLook',62345678,'Calle Antigua 7',600900006,NOW(),'Clásico',16),
(7,'TrendHair',72345678,'Av. Trendy 4',600900007,NOW(),'Tendencias',17),
(8,'FadeZone',82345678,'Calle Fade 6',600900008,NOW(),'Especial fades',18),
(9,'EliteSalon',92345678,'Av. Elite 10',600900009,NOW(),'Alta gama',19),
(10,'QuickCut',102345678,'Calle Rápida 12',600900010,NOW(),'Express',20),
(11,'StyleBox',112345678,'Calle Box 2',600900011,NOW(),'Creativo',2),
(12,'BeautyHair',122345678,'Av. Beauty 1',600900012,NOW(),'Belleza',3),
(13,'ProHair',132345678,'Calle Pro 8',600900013,NOW(),'Profesional',4),
(14,'NewLook',142345678,'Av. New 5',600900014,NOW(),'Cambio imagen',5),
(15,'SalonVIP',152345678,'Calle VIP 1',600900015,NOW(),'VIP',6),
(16,'HairLab',162345678,'Calle Lab 3',600900016,NOW(),'Laboratorio capilar',7),
(17,'ModernBarber',172345678,'Calle Barber 9',600900017,NOW(),'Barba',8),
(18,'StyleHome',182345678,'Av. Home 6',600900018,NOW(),'A domicilio',9),
(19,'CityHair',192345678,'Calle City 11',600900019,NOW(),'Urbano',10),
(20,'TotalLook',202345678,'Av. Total 7',600900020,NOW(),'Integral',11);

-- =========================
-- SERVICIOS
-- =========================
INSERT INTO Servicio VALUES
(1,'Corte Hombre',15.00,'00:30:00'),
(2,'Corte Mujer',20.00,'00:45:00'),
(3,'Mechas',45.00,'01:30:00'),
(4,'Color Completo',40.00,'01:15:00'),
(5,'Barba',10.00,'00:20:00'),
(6,'Lavado',5.00,'00:10:00'),
(7,'Peinado',18.00,'00:40:00'),
(8,'Recogido',35.00,'01:00:00'),
(9,'Tratamiento',25.00,'00:50:00'),
(10,'Alisado',60.00,'02:00:00'),
(11,'Permanente',55.00,'01:45:00'),
(12,'Corte Infantil',12.00,'00:25:00'),
(13,'Fade',17.00,'00:35:00'),
(14,'Balayage',70.00,'02:30:00'),
(15,'Color Fantasia',80.00,'03:00:00'),
(16,'Rapado',8.00,'00:15:00'),
(17,'Diseño Barba',14.00,'00:25:00'),
(18,'Secado',10.00,'00:20:00'),
(19,'Mascarilla',12.00,'00:20:00'),
(20,'Pack Boda',120.00,'03:30:00');

-- =========================
-- FACTURAS
-- =========================
INSERT INTO Factura VALUES
('F001','2026-02-01',30.00,'A'),
('F002','2026-02-02',20.00,'A'),
('F003','2026-02-03',45.00,'A'),
('F004','2026-02-04',15.00,'A'),
('F005','2026-02-05',60.00,'A'),
('F006','2026-02-06',25.00,'A'),
('F007','2026-02-07',18.00,'A'),
('F008','2026-02-08',35.00,'A'),
('F009','2026-02-09',12.00,'A'),
('F010','2026-02-10',80.00,'A'),
('F011','2026-02-11',40.00,'A'),
('F012','2026-02-12',55.00,'A'),
('F013','2026-02-13',10.00,'A'),
('F014','2026-02-14',70.00,'A'),
('F015','2026-02-15',120.00,'A'),
('F016','2026-02-16',17.00,'A'),
('F017','2026-02-17',14.00,'A'),
('F018','2026-02-18',10.00,'A'),
('F019','2026-02-19',12.00,'A'),
('F020','2026-02-20',25.00,'A');

-- =========================
-- CITAS
-- =========================
INSERT INTO Citas VALUES
(1,NOW(),'Tarjeta','C','F001',1),
(2,NOW(),'Efectivo','C','F002',2),
(3,NOW(),'Bizum','C','F003',3),
(4,NOW(),'Tarjeta','C','F004',4),
(5,NOW(),'Tarjeta','C','F005',5),
(6,NOW(),'Efectivo','C','F006',6),
(7,NOW(),'Bizum','C','F007',7),
(8,NOW(),'Tarjeta','C','F008',8),
(9,NOW(),'Efectivo','C','F009',9),
(10,NOW(),'Tarjeta','C','F010',10),
(11,NOW(),'Tarjeta','C','F011',11),
(12,NOW(),'Bizum','C','F012',12),
(13,NOW(),'Efectivo','C','F013',13),
(14,NOW(),'Tarjeta','C','F014',14),
(15,NOW(),'Tarjeta','C','F015',15),
(16,NOW(),'Bizum','C','F016',16),
(17,NOW(),'Efectivo','C','F017',17),
(18,NOW(),'Tarjeta','C','F018',18),
(19,NOW(),'Efectivo','C','F019',19),
(20,NOW(),'Tarjeta','C','F020',20);
