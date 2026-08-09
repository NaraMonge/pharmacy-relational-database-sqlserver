CREATE DATABASE ProyectoBaseDeDatos;
USE ProyectoBaseDeDatos;

CREATE TABLE Sucursal (
IdSucursal VARCHAR(10) NOT NULL,
nombreS VARCHAR(100),
direccionS VARCHAR(100),
telefonoS VARCHAR(20) NOT NULL,
CONSTRAINT Sucursal_PK PRIMARY KEY (IdSucursal)
);

CREATE TABLE Empleado (
IdEmpleado VARCHAR(10) NOT NULL,
nombreE VARCHAR(100),
puestoE VARCHAR(100),
IdSucursal VARCHAR(10) NOT NULL,
CONSTRAINT Empleado_PK PRIMARY KEY (IdEmpleado),
CONSTRAINT Empleado_FK01 FOREIGN KEY (IdSucursal) REFERENCES Sucursal(IdSucursal)
);

CREATE TABLE Cliente (
IdCliente VARCHAR(10) NOT NULL,
nombreC VARCHAR(100),
telefonoC VARCHAR(20) NOT NULL,
CONSTRAINT Cliente_PK PRIMARY KEY (IdCliente)
);

CREATE TABLE CategoriaMedicamento (
IdCategoria VARCHAR(10) NOT NULL,
nombreCategoria VARCHAR(100),
DescripcionCategoria VARCHAR(20) NOT NULL,
CONSTRAINT CategoriaMedicamento_PK PRIMARY KEY (IdCategoria)
);

CREATE TABLE Medicamento (
IdMedicamento VARCHAR(10) NOT NULL,
IdCategoria VARCHAR(10) NOT NULL,
nombreM VARCHAR(100),
precioM VARCHAR(20) NOT NULL,
vencimientoM VARCHAR(20) NOT NULL,
CONSTRAINT Medicamento_PK PRIMARY KEY (IdMedicamento),
CONSTRAINT Medicamento_FK01 FOREIGN KEY (IdCategoria) REFERENCES CategoriaMedicamento(IdCategoria)
);

CREATE TABLE Inventario (
IdSucursal VARCHAR(10) NOT NULL,
IdMedicamento VARCHAR(10) NOT NULL,
CantidadDisponible INT NOT NULL,
CONSTRAINT Invenario_PK PRIMARY KEY (IdSucursal, IdMedicamento),
CONSTRAINT Inventario_FK01 FOREIGN KEY (IdSucursal) REFERENCES Sucursal(IdSucursal),
CONSTRAINT Invenario_FK02 FOREIGN KEY (IdMedicamento) REFERENCES Medicamento(IdMedicamento)
);

CREATE TABLE Medico (
IdMedico VARCHAR(10) NOT NULL,
nombreMedico VARCHAR(100),
Especialidad VARCHAR(100),
CONSTRAINT Medico_PK PRIMARY KEY (IdMedico)
);

CREATE TABLE Receta (
IdReceta VARCHAR(10) NOT NULL,
IdCliente VARCHAR(10) NOT NULL,
IdMedico VARCHAR(10) NOT NULL,
FechaR DATE NOT NULL,
CONSTRAINT Receta_PK PRIMARY KEY (IdReceta),
CONSTRAINT Receta_FK01 FOREIGN KEY (IdCliente) REFERENCES Cliente(IdCliente),
CONSTRAINT Receta_FK02 FOREIGN KEY (IdMedico) REFERENCES Medico(IdMedico)
);

CREATE TABLE Venta (
IdVenta VARCHAR(10) NOT NULL,
IdCliente VARCHAR(10) NOT NULL,
IdSucursal VARCHAR(10) NOT NULL,
IdEmpleado VARCHAR(10) NOT NULL,
Total VARCHAR(20) NOT NULL,
CONSTRAINT Venta_PK PRIMARY KEY (IdVenta),
CONSTRAINT Venta_FK01 FOREIGN KEY (IdCliente) REFERENCES Cliente(IdCliente),
CONSTRAINT Venta_FK02 FOREIGN KEY (IdSucursal) REFERENCES Sucursal(IdSucursal),
CONSTRAINT Receta_FK03 FOREIGN KEY (IdEmpleado) REFERENCES Empleado(IdEmpleado)
);

CREATE TABLE DetalleVenta (
IdVenta VARCHAR(10) NOT NULL,
IdSucursal VARCHAR(10) NOT NULL,
IdMedicamento VARCHAR(10) NOT NULL,
Cantidad VARCHAR(100) NOT NULL,
Subtotal VARCHAR(100) NOT NULL,
CONSTRAINT DetalleVenta_PK PRIMARY KEY (IdVenta,IdSucursal,IdMedicamento),
CONSTRAINT DetalleVenta_FK01 FOREIGN KEY (IdVenta) REFERENCES Venta(IdVenta),
CONSTRAINT DetalleVenta_FK02 FOREIGN KEY (IdSucursal) REFERENCES Sucursal(IdSucursal),
CONSTRAINT DetalleVenta_FK03 FOREIGN KEY (IdMedicamento) REFERENCES Medicamento(IdMedicamento)
);

CREATE TABLE DetalleReceta (
IdReceta VARCHAR(10) NOT NULL,
IdMedicamento VARCHAR(10) NOT NULL,
Dosis VARCHAR(100) NOT NULL,
Indicaciones VARCHAR(100),
CONSTRAINT DetalleReceta_PK PRIMARY KEY (IdReceta,IdMedicamento),
CONSTRAINT DetalleReceta_FK02 FOREIGN KEY (IdReceta) REFERENCES Receta(IdReceta),
CONSTRAINT DetalleReceta_FK03 FOREIGN KEY (IdMedicamento) REFERENCES Medicamento(IdMedicamento)
);

--Insertar Sucursal
INSERT INTO [dbo].[Sucursal]
 (IdSucursal, nombreS, direccionS, telefonoS)

VALUES
('S01','Sucursal San Jose','San Jose Centro','2200-1001'),
('S02','Sucursal Alajuela','Alajuela Centro','2200-1002'),
('S03','Sucursal Cartago','Cartago Centro','2200-1003'),
('S04','Sucursal Heredia','Heredia Centro','2200-1004'),
('S05','Sucursal Liberia','Liberia Centro','2200-1005'),
('S06','Sucursal Puntarenas','Puntarenas Centro','2200-1006'),
('S07','Sucursal Limon','Limon Centro','2200-1007'),
('S08','Sucursal San Carlos','Ciudad Quesada','2200-1008'),
('S09','Sucursal Perez Zeledon','San Isidro','2200-1009'),
('S10','Sucursal Grecia','Grecia Centro','2200-1010'),
('S11','Sucursal Escazu','Escazu Centro','2200-1011'),
('S12','Sucursal Desamparados','Desamparados','2200-1012'),
('S13','Sucursal Tibas','Tibas Centro','2200-1013'),
('S14','Sucursal Moravia','Moravia Centro','2200-1014'),
('S15','Sucursal Coronado','Coronado Centro','2200-1015'),
('S16','Sucursal Guadalupe','Guadalupe','2200-1016'),
('S17','Sucursal Curridabat','Curridabat','2200-1017'),
('S18','Sucursal Tres Rios','Tres Rios','2200-1018'),
('S19','Sucursal Paraiso','Paraiso','2200-1019'),
('S20','Sucursal Turrialba','Turrialba','2200-1020'),
('S21','Sucursal Oreamuno','Oreamuno','2200-1021'),
('S22','Sucursal Belen','Belen','2200-1022'),
('S23','Sucursal Santo Domingo','Santo Domingo','2200-1023'),
('S24','Sucursal Barva','Barva','2200-1024'),
('S25','Sucursal San Ramon','San Ramon','2200-1025'),
('S26','Sucursal Palmares','Palmares','2200-1026'),
('S27','Sucursal Naranjo','Naranjo','2200-1027'),
('S28','Sucursal Atenas','Atenas','2200-1028'),
('S29','Sucursal Orotina','Orotina','2200-1029'),
('S30','Sucursal Jaco','Jaco','2200-1030'),
('S31','Sucursal Quepos','Quepos','2200-1031'),
('S32','Sucursal Golfito','Golfito','2200-1032'),
('S33','Sucursal Neily','Ciudad Neily','2200-1033'),
('S34','Sucursal Palmar','Palmar Norte','2200-1034'),
('S35','Sucursal Guapiles','Guapiles','2200-1035'),
('S36','Sucursal Siquirres','Siquirres','2200-1036'),
('S37','Sucursal Pococi','Pococi','2200-1037'),
('S38','Sucursal Matina','Matina','2200-1038'),
('S39','Sucursal Santa Cruz','Santa Cruz','2200-1039'),
('S40','Sucursal Nicoya','Nicoya','2200-1040'),
('S41','Sucursal Ca�as','Ca�as','2200-1041'),
('S42','Sucursal Bagaces','Bagaces','2200-1042'),
('S43','Sucursal Tilaran','Tilaran','2200-1043'),
('S44','Sucursal Upala','Upala','2200-1044'),
('S45','Sucursal Los Chiles','Los Chiles','2200-1045'),
('S46','Sucursal Sarapiqui','Sarapiqui','2200-1046'),
('S47','Sucursal Monteverde','Monteverde','2200-1047'),
('S48','Sucursal Fortuna','La Fortuna','2200-1048'),
('S49','Sucursal Zarcero','Zarcero','2200-1049'),
('S50','Sucursal Santa Ana','Santa Ana','2200-1050');

-- Insertar en Empleado
INSERT INTO [dbo].[Empleado] 
 (IdEmpleado, nombreE, puestoE, IdSucursal)

VALUES
('E01','Ana Lopez','Cajero','S02'),
('E02','Carlos Mendez','Farmaceutico','S03'),
('E03','Laura Jimenez','Supervisor','S04'),
('E04','Jose Vargas','Cajero','S05'),
('E05','Maria Solis','Farmaceutico','S06'),
('E06','Daniel Rojas','Supervisor','S07'),
('E07','Paola Castro','Cajero','S08'),
('E08','Andres Herrera','Farmaceutico','S09'),
('E09','Sofia Mora','Supervisor','S10'),
('E10','Luis Chaves','Cajero','S11'),
('E11','Valeria Ramirez','Farmaceutico','S12'),
('E12','Jorge Navarro','Supervisor','S13'),
('E13','Daniela Quesada','Cajero','S14'),
('E14','Ricardo Araya','Farmaceutico','S15'),
('E15','Melissa Urena','Supervisor','S16'),
('E16','Fernando Cordero','Cajero','S17'),
('E17','Natalia Pineda','Farmaceutico','S18'),
('E18','Oscar Salazar','Supervisor','S19'),
('E19','Gabriela Brenes','Cajero','S20'),
('E20','Esteban Fonseca','Farmaceutico','S21'),
('E21','Monica Delgado','Supervisor','S22'),
('E22','Victor Acuna','Cajero','S23'),
('E23','Patricia Montero','Farmaceutico','S24'),
('E24','Alejandro Villalobos','Supervisor','S25'),
('E25','Carolina Segura','Cajero','S26'),
('E26','Mario Hidalgo','Farmaceutico','S27'),
('E27','Lucia Arias','Supervisor','S28'),
('E28','Pablo Murillo','Cajero','S29'),
('E29','Tatiana Bonilla','Farmaceutico','S30'),
('E30','Adrian Marin','Supervisor','S31'),
('E31','Karla Espinoza','Cajero','S32'),
('E32','Roberto Calderon','Farmaceutico','S33'),
('E33','Silvia Zuniga','Supervisor','S34'),
('E34','Julio Villalta','Cajero','S35'),
('E35','Rosa Porras','Farmaceutico','S36'),
('E36','Felipe Mena','Supervisor','S37'),
('E37','Jimena Campos','Cajero','S38'),
('E38','Kevin Leiton','Farmaceutico','S39'),
('E39','Irene Fallas','Supervisor','S40'),
('E40','Gerardo Soto','Cajero','S41'),
('E41','Mariana Lizano','Farmaceutico','S42'),
('E42','Hector Cespedes','Supervisor','S43'),
('E43','Veronica Sanabria','Cajero','S44'),
('E44','Cesar Alfaro','Farmaceutico','S45'),
('E45','Elena Ruiz','Supervisor','S46'),
('E46','Mauricio Campos','Cajero','S47'),
('E47','Ramon Coto','Farmaceutico','S48'),
('E48','Andrea Zamora','Supervisor','S49'),
('E49','Francisco Nunez','Cajero','S50'),
('E50','Sandra Molina','Farmaceutico','S01');



---Insertar Cliente
INSERT INTO [dbo].[Cliente]
 (IdCliente, nombreC, telefonoC)

VALUES
('C01','Juan Perez','8888-1001'),
('C02','Maria Gomez','8888-1002'),
('C03','Carlos Rodriguez','8888-1003'),
('C04','Ana Fernandez','8888-1004'),
('C05','Luis Morales','8888-1005'),
('C06','Sofia Jimenez','8888-1006'),
('C07','Jose Vargas','8888-1007'),
('C08','Valeria Castro','8888-1008'),
('C09','Daniel Rojas','8888-1009'),
('C10','Laura Mendez','8888-1010'),
('C11','Fernando Solis','8888-1011'),
('C12','Paola Herrera','8888-1012'),
('C13','Andres Mora','8888-1013'),
('C14','Natalia Chaves','8888-1014'),
('C15','Ricardo Ramirez','8888-1015'),
('C16','Daniela Navarro','8888-1016'),
('C17','Jorge Quesada','8888-1017'),
('C18','Melissa Araya','8888-1018'),
('C19','Esteban Urena','8888-1019'),
('C20','Gabriela Cordero','8888-1020'),
('C21','Oscar Pineda','8888-1021'),
('C22','Monica Salazar','8888-1022'),
('C23','Victor Brenes','8888-1023'),
('C24','Patricia Fonseca','8888-1024'),
('C25','Alejandro Delgado','8888-1025'),
('C26','Carolina Acuna','8888-1026'),
('C27','Mario Montero','8888-1027'),
('C28','Lucia Villalobos','8888-1028'),
('C29','Pablo Segura','8888-1029'),
('C30','Tatiana Hidalgo','8888-1030'),
('C31','Adrian Arias','8888-1031'),
('C32','Karla Murillo','8888-1032'),
('C33','Roberto Bonilla','8888-1033'),
('C34','Silvia Marin','8888-1034'),
('C35','Julio Espinoza','8888-1035'),
('C36','Rosa Calderon','8888-1036'),
('C37','Felipe Zuniga','8888-1037'),
('C38','Jimena Villalta','8888-1038'),
('C39','Kevin Porras','8888-1039'),
('C40','Irene Mena','8888-1040'),
('C41','Gerardo Campos','8888-1041'),
('C42','Mariana Leiton','8888-1042'),
('C43','Hector Fallas','8888-1043'),
('C44','Veronica Lizano','8888-1044'),
('C45','Cesar Cespedes','8888-1045'),
('C46','Elena Sanabria','8888-1046'),
('C47','Mauricio Soto','8888-1047'),
('C48','Ramon Molina','8888-1048'),
('C49','Andrea Ruiz','8888-1049'),
('C50','Sandra Alfaro','8888-1050');

---Insertar Categoria Medicamento
INSERT INTO [dbo].[CategoriaMedicamento]
 (IdCategoria, nombreCategoria, DescripcionCategoria)

VALUES
('CM01','Analg�sicos','Dolor'),
('CM02','Antiinflamatorios','Inflama'),
('CM03','Antibi�ticos','Infeccion'),
('CM04','Antial�rgicos','Alergia'),
('CM05','G�stricos','Estomago'),
('CM06','Vitaminas','Apoyo'),
('CM07','Antigripales','Gripe'),
('CM08','Tos','Tos'),
('CM09','Expectorantes','Flema'),
('CM10','Presi�n','Presion'),
('CM11','Diabetes','Glucosa'),
('CM12','Piel','Piel'),
('CM13','Ojos','Ojos'),
('CM14','O�dos','Oidos'),
('CM15','Nariz','Nariz'),
('CM16','Hongos','Hongos'),
('CM17','Antivirales','Virus'),
('CM18','Par�sitos','Parasito'),
('CM19','Laxantes','Intestino'),
('CM20','Diarrea','Diarrea'),
('CM21','N�useas','Nausea'),
('CM22','Asma','Asma'),
('CM23','Mucol�ticos','Moco'),
('CM24','Hormonal','Hormona'),
('CM25','Anticonceptivos','Control'),
('CM26','Sedantes','Calma'),
('CM27','Ansiol�ticos','Ansiedad'),
('CM28','Antidepresivos','Animo'),
('CM29','Neurol�gicos','Neuro'),
('CM30','Cardio','Corazon'),
('CM31','Renales','Ri�on'),
('CM32','Urol�gicos','Urinario'),
('CM33','Gineco','Mujer'),
('CM34','Pedi�tricos','Ni�os'),
('CM35','Geri�tricos','Mayor'),
('CM36','Oncol�gicos','Cancer'),
('CM37','Inmunol�gicos','Defensa'),
('CM38','Sangre','Sangre'),
('CM39','Reuma','Articula'),
('CM40','Odonto','Boca'),
('CM41','Antis�pticos','Limpieza'),
('CM42','Vacunas','Prevencion'),
('CM43','Sueros','Liquidos'),
('CM44','Minerales','Mineral'),
('CM45','Probi�ticos','Flora'),
('CM46','Espasmos','Espasmo'),
('CM47','Circulaci�n','Flujo'),
('CM48','Coagulaci�n','Coagula'),
('CM49','Descongestivos','Nariz'),
('CM50','Naturales','Natural');

---Insertar Medicamento
INSERT INTO [dbo].[Medicamento]
 (IdMedicamento, IdCategoria, nombreM, precioM, vencimientoM)

VALUES
('ME01','CM02','Paracetamol 500 mg',2501,'2027-01-15'),
('ME02','CM03','Ibuprofeno 400 mg',2502,'2027-01-16'),
('ME03','CM04','Amoxicilina 500 mg',2503,'2027-01-17'),
('ME04','CM05','Loratadina 10 mg',2504,'2027-01-18'),
('ME05','CM06','Omeprazol 20 mg',2505,'2027-01-19'),
('ME06','CM07','Acetaminofen 500 mg',2506,'2027-01-20'),
('ME07','CM08','Diclofenaco 50 mg',2507,'2027-01-21'),
('ME08','CM09','Azitromicina 500 mg',2508,'2027-01-22'),
('ME09','CM10','Cetirizina 10 mg',2509,'2027-01-23'),
('ME10','CM11','Pantoprazol 40 mg',2510,'2027-01-24'),
('ME11','CM12','Naproxeno 550 mg',2511,'2027-01-25'),
('ME12','CM13','Ketorolaco 10 mg',2512,'2027-01-26'),
('ME13','CM14','Cefalexina 500 mg',2513,'2027-01-27'),
('ME14','CM15','Desloratadina 5 mg',2514,'2027-01-28'),
('ME15','CM16','Esomeprazol 20 mg',2515,'2027-01-29'),
('ME16','CM17','Meloxicam 15 mg',2516,'2027-01-30'),
('ME17','CM18','Indometacina 25 mg',2517,'2027-01-31'),
('ME18','CM19','Claritromicina 500 mg',2518,'2027-02-01'),
('ME19','CM20','Fexofenadina 120 mg',2519,'2027-02-02'),
('ME20','CM21','Lansoprazol 30 mg',2520,'2027-02-03'),
('ME21','CM22','Tramadol 50 mg',2521,'2027-02-04'),
('ME22','CM23','Piroxicam 20 mg',2522,'2027-02-05'),
('ME23','CM24','Levofloxacino 500 mg',2523,'2027-02-06'),
('ME24','CM25','Levocetirizina 5 mg',2524,'2027-02-07'),
('ME25','CM26','Rabeprazol 20 mg',2525,'2027-02-08'),
('ME26','CM27','Codeina 30 mg',2526,'2027-02-09'),
('ME27','CM28','Celecoxib 200 mg',2527,'2027-02-10'),
('ME28','CM29','Doxiciclina 100 mg',2528,'2027-02-11'),
('ME29','CM30','Clorfeniramina 4 mg',2529,'2027-02-12'),
('ME30','CM31','Famotidina 40 mg',2530,'2027-02-13'),
('ME31','CM32','Morfina 10 mg',2531,'2027-02-14'),
('ME32','CM33','Etoricoxib 90 mg',2532,'2027-02-15'),
('ME33','CM34','Ciprofloxacino 500 mg',2533,'2027-02-16'),
('ME34','CM35','Bilastina 20 mg',2534,'2027-02-17'),
('ME35','CM36','Sucralfato 1 g',2535,'2027-02-18'),
('ME36','CM37','Metamizol 500 mg',2536,'2027-02-19'),
('ME37','CM38','Nimesulida 100 mg',2537,'2027-02-20'),
('ME38','CM39','Ampicilina 500 mg',2538,'2027-02-21'),
('ME39','CM40','Rupatadina 10 mg',2539,'2027-02-22'),
('ME40','CM41','Almagato 500 mg',2540,'2027-02-23'),
('ME41','CM42','Oxicodona 10 mg',2541,'2027-02-24'),
('ME42','CM43','Tenoxicam 20 mg',2542,'2027-02-25'),
('ME43','CM44','Eritromicina 500 mg',2543,'2027-02-26'),
('ME44','CM45','Hidroxizina 25 mg',2544,'2027-02-27'),
('ME45','CM46','Bismuto 262 mg',2545,'2027-02-28'),
('ME46','CM47','Tapentadol 50 mg',2546,'2027-03-01'),
('ME47','CM48','Sulindaco 150 mg',2547,'2027-03-02'),
('ME48','CM49','Minociclina 100 mg',2548,'2027-03-03'),
('ME49','CM50','Azelastina 1 mg',2549,'2027-03-04'),
('ME50','CM01','Magaldrato 800 mg',2550,'2027-03-05');

---Insertar Inventario
INSERT INTO [dbo].[Inventario]
 (IdSucursal, IdMedicamento, CantidadDisponible)

VALUES
('S01','ME11',101),
('S02','ME12',102),
('S03','ME13',103),
('S04','ME14',104),
('S05','ME15',105),
('S06','ME16',106),
('S07','ME17',107),
('S08','ME18',108),
('S09','ME19',109),
('S10','ME20',110),
('S11','ME21',111),
('S12','ME22',112),
('S13','ME23',113),
('S14','ME24',114),
('S15','ME25',115),
('S16','ME26',116),
('S17','ME27',117),
('S18','ME28',118),
('S19','ME29',119),
('S20','ME30',120),
('S21','ME31',121),
('S22','ME32',122),
('S23','ME33',123),
('S24','ME34',124),
('S25','ME35',125),
('S26','ME36',126),
('S27','ME37',127),
('S28','ME38',128),
('S29','ME39',129),
('S30','ME40',130),
('S31','ME41',131),
('S32','ME42',132),
('S33','ME43',133),
('S34','ME44',134),
('S35','ME45',135),
('S36','ME46',136),
('S37','ME47',137),
('S38','ME48',138),
('S39','ME49',139),
('S40','ME50',140),
('S41','ME01',141),
('S42','ME02',142),
('S43','ME03',143),
('S44','ME04',144),
('S45','ME05',145),
('S46','ME06',146),
('S47','ME07',147),
('S48','ME08',148),
('S49','ME09',149),
('S50','ME10',150);

---- Insertar en Medico
INSERT INTO [dbo].[Medico]
 (IdMedico, nombreMedico, Especialidad)

VALUES 
('M01','Carlos Jimenez','General'),
('M02','Andrea Vargas','Pediatria'),
('M03','Luis Hernandez','Cardiologia'),
('M04','Maria Rodriguez','Dermatologia'),
('M05','Jose Castro','Ginecologia'),
('M06','Daniela Solis','Neurologia'),
('M07','Fernando Mora','Ortopedia'),
('M08','Paula Araya','Oftalmologia'),
('M09','Ricardo Mendez','ORL'),
('M10','Laura Chaves','Endocrino'),
('M11','Jorge Salazar','Urologia'),
('M12','Natalia Rojas','Psiquiatria'),
('M13','Mario Quesada','Reumatologia'),
('M14','Gabriela Fonseca','Alergologia'),
('M15','Esteban Cordero','Nefrologia'),
('M16','Sofia Pineda','Oncologia'),
('M17','Alejandro Brenes','Gastro'),
('M18','Valeria Zamora','Neumologia'),
('M19','Mauricio Ruiz','Hematologia'),
('M20','Elena Campos','Infectologia'),
('M21','Oscar Navarro','Interna'),
('M22','Patricia Alfaro','Radiologia'),
('M23','Victor Montero','Anestesia'),
('M24','Carolina Urena','Cirugia'),
('M25','Francisco Villalobos','Trauma'),
('M26','Melissa Acuna','Patologia'),
('M27','Roberto Cespedes','Geriatria'),
('M28','Karla Segura','Obstetricia'),
('M29','Andres Nunez','Familiar'),
('M30','Tatiana Hidalgo','Nutricion'),
('M31','Adrian Leiton','Fisiatria'),
('M32','Silvia Murillo','Pediatrica'),
('M33','Ramon Delgado','Cardio Ped'),
('M34','Lucia Coto','Derma Ped'),
('M35','Pablo Arias','Deportiva'),
('M36','Monica Sanabria','Toxicologia'),
('M37','Diego Bonilla','Emergencias'),
('M38','Veronica Marin','Paliativos'),
('M39','Gerardo Soto','Vascular'),
('M40','Irene Campos','Neonatologia'),
('M41','Hector Fallas','Maxilofacial'),
('M42','Daniela Cespedes','Audiologia'),
('M43','Julio Espinoza','Epidemio'),
('M44','Mariana Calderon','Genetica'),
('M45','Felipe Zuniga','Inmunologia'),
('M46','Ana Villalta','Farmacologia'),
('M47','Cesar Porras','Coloprocto'),
('M48','Rosa Mena','Dolor'),
('M49','Kevin Ramirez','Toracica'),
('M50','Jimena Lizano','Preventiva');

--- Insertar en Receta
INSERT INTO [dbo].[Receta]
 (IdReceta, IdCliente, IdMedico, FechaR)

VALUES
('R01','C11','M21','2026-01-01'),
('R02','C12','M22','2026-01-02'),
('R03','C13','M23','2026-01-03'),
('R04','C14','M24','2026-01-04'),
('R05','C15','M25','2026-01-05'),
('R06','C16','M26','2026-01-06'),
('R07','C17','M27','2026-01-07'),
('R08','C18','M28','2026-01-08'),
('R09','C19','M29','2026-01-09'),
('R10','C20','M30','2026-01-10'),
('R11','C21','M31','2026-01-11'),
('R12','C22','M32','2026-01-12'),
('R13','C23','M33','2026-01-13'),
('R14','C24','M34','2026-01-14'),
('R15','C25','M35','2026-01-15'),
('R16','C26','M36','2026-01-16'),
('R17','C27','M37','2026-01-17'),
('R18','C28','M38','2026-01-18'),
('R19','C29','M39','2026-01-19'),
('R20','C30','M40','2026-01-20'),
('R21','C31','M41','2026-01-21'),
('R22','C32','M42','2026-01-22'),
('R23','C33','M43','2026-01-23'),
('R24','C34','M44','2026-01-24'),
('R25','C35','M45','2026-01-25'),
('R26','C36','M46','2026-01-26'),
('R27','C37','M47','2026-01-27'),
('R28','C38','M48','2026-01-28'),
('R29','C39','M49','2026-01-29'),
('R30','C40','M50','2026-01-30'),
('R31','C41','M01','2026-01-31'),
('R32','C42','M02','2026-02-01'),
('R33','C43','M03','2026-02-02'),
('R34','C44','M04','2026-02-03'),
('R35','C45','M05','2026-02-04'),
('R36','C46','M06','2026-02-05'),
('R37','C47','M07','2026-02-06'),
('R38','C48','M08','2026-02-07'),
('R39','C49','M09','2026-02-08'),
('R40','C50','M10','2026-02-09'),
('R41','C01','M11','2026-02-10'),
('R42','C02','M12','2026-02-11'),
('R43','C03','M13','2026-02-12'),
('R44','C04','M14','2026-02-13'),
('R45','C05','M15','2026-02-14'),
('R46','C06','M16','2026-02-15'),
('R47','C07','M17','2026-02-16'),
('R48','C08','M18','2026-02-17'),
('R49','C09','M19','2026-02-18'),
('R50','C10','M20','2026-02-19');


---Insertar en Venta
INSERT INTO [dbo].[Venta] 
 (IdVenta, IdCliente, IdSucursal, IdEmpleado, Total) 

VALUES
('V01','C11','S21','E31','20001'),
('V02','C12','S22','E32','20002'),
('V03','C13','S23','E33','20003'),
('V04','C14','S24','E34','20004'),
('V05','C15','S25','E35','20005'),
('V06','C16','S26','E36','20006'),
('V07','C17','S27','E37','20007'),
('V08','C18','S28','E38','20008'),
('V09','C19','S29','E39','20009'),
('V10','C20','S30','E40','20010'),
('V11','C21','S31','E41','20011'),
('V12','C22','S32','E42','20012'),
('V13','C23','S33','E43','20013'),
('V14','C24','S34','E44','20014'),
('V15','C25','S35','E45','20015'),
('V16','C26','S36','E46','20016'),
('V17','C27','S37','E47','20017'),
('V18','C28','S38','E48','20018'),
('V19','C29','S39','E49','20019'),
('V20','C30','S40','E50','20020'),
('V21','C31','S41','E01','20021'),
('V22','C32','S42','E02','20022'),
('V23','C33','S43','E03','20023'),
('V24','C34','S44','E04','20024'),
('V25','C35','S45','E05','20025'),
('V26','C36','S46','E06','20026'),
('V27','C37','S47','E07','20027'),
('V28','C38','S48','E08','20028'),
('V29','C39','S49','E09','20029'),
('V30','C40','S50','E10','20030'),
('V31','C41','S01','E11','20031'),
('V32','C42','S02','E12','20032'),
('V33','C43','S03','E13','20033'),
('V34','C44','S04','E14','20034'),
('V35','C45','S05','E15','20035'),
('V36','C46','S06','E16','20036'),
('V37','C47','S07','E17','20037'),
('V38','C48','S08','E18','20038'),
('V39','C49','S09','E19','20039'),
('V40','C50','S10','E20','20040'),
('V41','C01','S11','E21','20041'),
('V42','C02','S12','E22','20042'),
('V43','C03','S13','E23','20043'),
('V44','C04','S14','E24','20044'),
('V45','C05','S15','E25','20045'),
('V46','C06','S16','E26','20046'),
('V47','C07','S17','E27','20047'),
('V48','C08','S18','E28','20048'),
('V49','C09','S19','E29','20049'),
('V50','C10','S20','E30','20050');

---- Insertar en Detalle Venta
INSERT INTO [dbo].[DetalleVenta] 
 (IdVenta, IdSucursal, IdMedicamento, Cantidad, Subtotal) 

VALUES
('V01','S21','ME41',1,30001),
('V02','S22','ME42',2,30002),
('V03','S23','ME43',3,30003),
('V04','S24','ME44',4,30004),
('V05','S25','ME45',5,30005),
('V06','S26','ME46',1,30006),
('V07','S27','ME47',2,30007),
('V08','S28','ME48',3,30008),
('V09','S29','ME49',4,30009),
('V10','S30','ME50',5,30010),
('V11','S31','ME01',1,30011),
('V12','S32','ME02',2,30012),
('V13','S33','ME03',3,30013),
('V14','S34','ME04',4,30014),
('V15','S35','ME05',5,30015),
('V16','S36','ME06',1,30016),
('V17','S37','ME07',2,30017),
('V18','S38','ME08',3,30018),
('V19','S39','ME09',4,30019),
('V20','S40','ME10',5,30020),
('V21','S41','ME11',1,30021),
('V22','S42','ME12',2,30022),
('V23','S43','ME13',3,30023),
('V24','S44','ME14',4,30024),
('V25','S45','ME15',5,30025),
('V26','S46','ME16',1,30026),
('V27','S47','ME17',2,30027),
('V28','S48','ME18',3,30028),
('V29','S49','ME19',4,30029),
('V30','S50','ME20',5,30030),
('V31','S01','ME21',1,30031),
('V32','S02','ME22',2,30032),
('V33','S03','ME23',3,30033),
('V34','S04','ME24',4,30034),
('V35','S05','ME25',5,30035),
('V36','S06','ME26',1,30036),
('V37','S07','ME27',2,30037),
('V38','S08','ME28',3,30038),
('V39','S09','ME29',4,30039),
('V40','S10','ME30',5,30040),
('V41','S11','ME31',1,30041),
('V42','S12','ME32',2,30042),
('V43','S13','ME33',3,30043),
('V44','S14','ME34',4,30044),
('V45','S15','ME35',5,30045),
('V46','S16','ME36',1,30046),
('V47','S17','ME37',2,30047),
('V48','S18','ME38',3,30048),
('V49','S19','ME39',4,30049),
('V50','S20','ME40',5,30050);




---- Insertar en Detalle Receta
INSERT INTO [dbo].[DetalleReceta] 
 (IdReceta, IdMedicamento, Dosis, Indicaciones) 

VALUES
('R01','ME31','1 tableta cada 8 horas','Despues de comer'),
('R02','ME32','1 tableta cada 12 horas','Tomar con agua'),
('R03','ME33','1 capsula cada 8 horas','Completar tratamiento'),
('R04','ME34','1 tableta diaria','Tomar por 5 dias'),
('R05','ME35','1 capsula antes del desayuno','No acostarse luego'),
('R06','ME36','2 tabletas cada 6 horas','Si hay fiebre'),
('R07','ME37','1 tableta cada 8 horas','Despues de comer'),
('R08','ME38','1 tableta diaria','Por 3 dias'),
('R09','ME39','1 tableta cada noche','Evitar polvo'),
('R10','ME40','1 tableta antes del desayuno','Por 14 dias'),
('R11','ME41','1 tableta cada 12 horas','No en ayunas'),
('R12','ME42','1 tableta cada 8 horas','Solo si hay dolor'),
('R13','ME43','1 capsula cada 6 horas','Completar 7 dias'),
('R14','ME44','1 tableta diaria','Tomar en la ma�ana'),
('R15','ME45','1 capsula cada 24 horas','Antes del desayuno'),
('R16','ME46','1 tableta diaria','Por 10 dias'),
('R17','ME47','1 tableta cada 8 horas','Despues de almuerzo'),
('R18','ME48','1 tableta cada 12 horas','No suspender'),
('R19','ME49','1 tableta diaria','Tomar por alergia'),
('R20','ME50','1 capsula cada 24 horas','Antes del desayuno'),
('R21','ME01','1 tableta cada 8 horas','Solo si hay dolor'),
('R22','ME02','1 tableta diaria','Por 5 dias'),
('R23','ME03','1 tableta cada 24 horas','Tomar con agua'),
('R24','ME04','1 tableta cada noche','No conducir'),
('R25','ME05','1 tableta antes del desayuno','Por 1 semana'),
('R26','ME06','1 tableta cada 12 horas','Solo con receta'),
('R27','ME07','1 capsula diaria','Despues del desayuno'),
('R28','ME08','1 tableta cada 12 horas','Completar tratamiento'),
('R29','ME09','1 tableta cada 8 horas','Evitar alcohol'),
('R30','ME10','2 cucharadas al dia','Despues de comidas'),
('R31','ME11','1 tableta cada 12 horas','Uso controlado'),
('R32','ME12','1 tableta diaria','Por inflamacion'),
('R33','ME13','1 tableta cada 12 horas','Completar 5 dias'),
('R34','ME14','1 tableta diaria','Tomar en la noche'),
('R35','ME15','1 sobre cada 8 horas','Disolver en agua'),
('R36','ME16','1 tableta cada 6 horas','Si hay dolor fuerte'),
('R37','ME17','1 tableta diaria','No exceder dosis'),
('R38','ME18','1 capsula cada 8 horas','Por 7 dias'),
('R39','ME19','1 tableta diaria','Tomar con alimentos'),
('R40','ME20','10 ml cada 8 horas','Agitar antes'),
('R41','ME21','1 tableta cada 12 horas','Uso restringido'),
('R42','ME22','1 tableta diaria','Tomar con agua'),
('R43','ME23','1 tableta cada 6 horas','Por infeccion'),
('R44','ME24','1 tableta en la noche','Puede dar sue�o'),
('R45','ME25','2 tabletas al dia','Despues de comidas'),
('R46','ME26','1 tableta cada 8 horas','No mezclar alcohol'),
('R47','ME27','1 tableta diaria','Control medico'),
('R48','ME28','1 capsula cada 12 horas','Tomar 5 dias'),
('R49','ME29','1 aplicacion diaria','Uso nasal'),
('R50','ME30','1 cucharada cada 8 horas','Despues de comer');


SELECT *
FROM [dbo].[Empleado]

SELECT *
FROM [dbo].[Cliente]

SELECT *
FROM [dbo].[Inventario]

SELECT *
FROM [dbo].[Medicamento]

SELECT *
FROM [dbo].[CategoriaMedicamento]

SELECT *
FROM [dbo].[Sucursal]

SELECT *
FROM [dbo].[Receta]

SELECT *
FROM [dbo].[Medico]

SELECT *
FROM [dbo].[Venta]

SELECT *
FROM [dbo].[DetalleReceta]

SELECT *
FROM [dbo].[DetalleVenta]



/* =========================================
PROCEDIMIENTOS ALMACENADOS
========================================= */

-- 1 Insertar Cliente
CREATE OR ALTER PROCEDURE Pr_Insertar_Cliente
@IdCliente VARCHAR(10),
@Nombre VARCHAR(100),
@Telefono VARCHAR(20)
AS
BEGIN
 INSERT INTO [dbo].[Cliente]
 (IdCliente,nombreC,telefonoC)
 VALUES
 (@IdCliente,@Nombre,@Telefono);
END;



-- 2 Insertar Medico
CREATE OR ALTER PROCEDURE Pr_Insertar_Medico
@IdMedico VARCHAR(10),
@Nombre VARCHAR(100),
@Especialidad VARCHAR(100)
AS
BEGIN
 INSERT INTO [dbo].[Medico]
 (IdMedico,nombreMedico,Especialidad)
 VALUES
 (@IdMedico,@Nombre,@Especialidad);
END;



-- 3 Insertar Medicamento
CREATE OR ALTER PROCEDURE Pr_Insertar_Medicamento
@IdMedicamento VARCHAR(10),
@IdCategoria VARCHAR(10),
@Nombre VARCHAR(100),
@Precio VARCHAR(20),
@Vencimiento VARCHAR(20)
AS
BEGIN
 INSERT INTO [dbo].[Medicamento]
 (IdMedicamento,IdCategoria,nombreM,precioM,vencimientoM)
 VALUES
 (@IdMedicamento,@IdCategoria,@Nombre,@Precio,@Vencimiento);
END;



-- 4 Insertar Receta
CREATE OR ALTER PROCEDURE Pr_Insertar_Receta
@IdReceta VARCHAR(10),
@IdCliente VARCHAR(10),
@IdMedico VARCHAR(10),
@Fecha DATE
AS
BEGIN
 INSERT INTO [dbo].[Receta]
 (IdReceta,IdCliente,IdMedico,FechaR)
 VALUES
 (@IdReceta,@IdCliente,@IdMedico,@Fecha);
END;



-- 5 Insertar Detalle Receta
CREATE OR ALTER PROCEDURE Pr_Insertar_DetalleReceta
@IdReceta VARCHAR(10),
@IdMedicamento VARCHAR(10),
@Dosis VARCHAR(100),
@Indicaciones VARCHAR(100)
AS
BEGIN
 INSERT INTO [dbo].[DetalleReceta]
 (IdReceta,IdMedicamento,Dosis,Indicaciones)
 VALUES
 (@IdReceta,@IdMedicamento,@Dosis,@Indicaciones);
END;



-- 6 Insertar Venta
CREATE OR ALTER PROCEDURE Pr_Insertar_Venta
@IdVenta VARCHAR(10),
@IdCliente VARCHAR(10),
@IdSucursal VARCHAR(10),
@IdEmpleado VARCHAR(10),
@Total VARCHAR(20)
AS
BEGIN
 INSERT INTO [dbo].[Venta]
 (IdVenta,IdCliente,IdSucursal,IdEmpleado,Total)
 VALUES
 (@IdVenta,@IdCliente,@IdSucursal,@IdEmpleado,@Total);
END;



-- 7 Insertar Detalle Venta
CREATE OR ALTER PROCEDURE Pr_Insertar_DetalleVenta
@IdVenta VARCHAR(10),
@IdSucursal VARCHAR(10),
@IdMedicamento VARCHAR(10),
@Cantidad VARCHAR(100),
@Subtotal VARCHAR(100)
AS
BEGIN
 INSERT INTO [dbo].[DetalleVenta]
 (IdVenta,IdSucursal,IdMedicamento,Cantidad,Subtotal)
 VALUES
 (@IdVenta,@IdSucursal,@IdMedicamento,@Cantidad,@Subtotal);
END;



-- 8 Actualizar Inventario
CREATE OR ALTER PROCEDURE Pr_Actualizar_Inventario
@IdSucursal VARCHAR(10),
@IdMedicamento VARCHAR(10),
@Cantidad INT
AS
BEGIN
 UPDATE [dbo].[Inventario]
 SET CantidadDisponible = @Cantidad
 WHERE IdSucursal = @IdSucursal
 AND IdMedicamento = @IdMedicamento;
END;



-- 9 Consultar Medicamentos por Categoria
CREATE OR ALTER PROCEDURE Pr_Consultar_Medicamento_Categoria
@IdCategoria VARCHAR(10)
AS
BEGIN
 SELECT *
 FROM [dbo].[Medicamento]
 WHERE IdCategoria = @IdCategoria;
END;



-- 10 Consultar Ventas por Cliente
CREATE OR ALTER PROCEDURE Pr_Consultar_Ventas_Cliente
@IdCliente VARCHAR(10)
AS
BEGIN
 SELECT *
 FROM [dbo].[Venta]
 WHERE IdCliente = @IdCliente;
END;



/* =============================================
FUNCI�N 1: FN_Stock_Disponible
============================================= */

CREATE or ALTER FUNCTION FN_Stock_Disponible
(@IdSucursal VARCHAR(10), @IdMedicamento VARCHAR(10))
RETURNS INT
AS
BEGIN
 DECLARE @Stock INT
 
 SELECT @Stock = CantidadDisponible
 FROM Inventario
 WHERE IdSucursal = @IdSucursal 
   AND IdMedicamento = @IdMedicamento
 
 IF @Stock IS NULL
 SET @Stock = 0
 
 RETURN @Stock
END


/* =============================================
FUNCI�N 2: FN_Precio_Descuento
============================================= */

CREATE OR ALTER FUNCTION FN_Precio_Descuento
(
 @IdMedicamento VARCHAR(10),
 @Cantidad INT
)
RETURNS DECIMAL(10,2)
AS
BEGIN
 DECLARE @PrecioBase DECIMAL(10,2)
 DECLARE @Resultado DECIMAL(10,2)
 
 SELECT @PrecioBase = TRY_CAST(precioM AS DECIMAL(10,2))
 FROM Medicamento
 WHERE IdMedicamento = @IdMedicamento
 
 IF @PrecioBase IS NULL OR @PrecioBase <= 0
 RETURN 0
 
 IF @Cantidad >= 10
 SET @Resultado = @PrecioBase * @Cantidad * 0.80
 ELSE IF @Cantidad >= 5
 SET @Resultado = @PrecioBase * @Cantidad * 0.90
 ELSE
 SET @Resultado = @PrecioBase * @Cantidad
 
 RETURN @Resultado
END


/* =============================================
FUNCI�N 3: FN_Receta_Activa
============================================= */

CREATE OR ALTER FUNCTION FN_Receta_Activa
(
 @IdCliente VARCHAR(10),
 @IdMedicamento VARCHAR(10)
)
RETURNS BIT
AS
BEGIN
 DECLARE @Activa BIT = 0
 
 IF EXISTS (
    SELECT 1
    FROM Receta r
    INNER JOIN DetalleReceta dr 
        ON r.IdReceta = dr.IdReceta
    WHERE r.IdCliente = @IdCliente
      AND dr.IdMedicamento = @IdMedicamento
 )
 BEGIN
    SET @Activa = 1
 END
 
 RETURN @Activa
END


/* =============================================
FUNCI�N 4: FN_Producto_Mas_Vendido
============================================= */

CREATE OR ALTER FUNCTION FN_Producto_Mas_Vendido
(
 @IdSucursal VARCHAR(10)
)
RETURNS VARCHAR(100)
AS
BEGIN
 DECLARE @NombreMedicamento VARCHAR(100)
 
 SELECT TOP 1 @NombreMedicamento = m.nombreM
 FROM DetalleVenta dv
 INNER JOIN Medicamento m 
     ON dv.IdMedicamento = m.IdMedicamento
 WHERE dv.IdSucursal = @IdSucursal
 GROUP BY m.nombreM
 ORDER BY SUM(TRY_CAST(dv.Cantidad AS INT)) DESC
 
 IF @NombreMedicamento IS NULL
 SET @NombreMedicamento = 'Sin ventas registradas'
 
 RETURN @NombreMedicamento
END


/* =============================================
FUNCI�N 5: FN_Margen_Ganancia
============================================= */

CREATE OR ALTER FUNCTION FN_Margen_Ganancia
(
 @IdMedicamento VARCHAR(10)
)
RETURNS DECIMAL(5,2)
AS
BEGIN
 DECLARE @PrecioVenta DECIMAL(10,2)
 DECLARE @Margen DECIMAL(5,2)
 
 SELECT @PrecioVenta = TRY_CAST(precioM AS DECIMAL(10,2))
 FROM Medicamento
 WHERE IdMedicamento = @IdMedicamento
 
 IF @PrecioVenta IS NULL OR @PrecioVenta <= 0
 RETURN 0
 
 SET @Margen = ((@PrecioVenta - (@PrecioVenta * 0.60)) / @PrecioVenta) * 100
 
 RETURN @Margen
END




---VISTAS---

---Vista de Ventas Completas---
CREATE VIEW VistaVentas 
AS
SELECT V.IdVenta, C.nombreC, E.nombreE, V.total
FROM Venta V
JOIN Cliente C ON V.IdCliente = C.IdCliente
JOIN Empleado E ON V.IdEmpleado = E.IdEmpleado


---Vista de Inventario Detallado---

CREATE VIEW VistaInventario 
AS
SELECT I.IdSucursal, S.nombreS, M.nombreM, I.cantidadDisponible
FROM Inventario I
JOIN Sucursal S ON I.IdSucursal = S.IdSucursal
JOIN Medicamento M ON I.IdMedicamento = M.IdMedicamento

---Vista Medicamentos con Categoria---

CREATE VIEW VistaMedicamentos 
AS
SELECT M.nombreM, C.nombreCategoria, M.precioM
FROM Medicamento M
JOIN dbo.CategoriaMedicamento C
ON M.IdCategoria = C.IdCategoria

---Vistas Recetas Completas---

CREATE VIEW VistaRecetas
AS
SELECT R.IdReceta, C.nombreC, M.nombreMedico, R.fechaR
FROM Receta R
JOIN Cliente C ON R.IdCliente = C.IdCliente
JOIN Medico M ON R.IdMedico = M.IdMedico

---Vista Detalle Venta---

CREATE VIEW VistaDetalleVenta 
AS
SELECT D.IdVenta, M.nombreM, D.cantidad, D.subtotal
FROM dbo.DetalleVenta D
JOIN dbo.Medicamento M 
ON D.IdMedicamento = M.IdMedicamento;




/* 
=============================================
Trigger: TR_ValidarStock
Tabla: DetalleVenta
Tipo: INSTEAD OF INSERT
Descripci�n:
Valida que exista suficiente cantidad disponible en el inventario
antes de permitir registrar una venta. Si no hay stock suficiente,
se cancela la operaci�n.
=============================================
*/

CREATE TRIGGER TR_ValidarStock
ON DetalleVenta
INSTEAD OF INSERT
AS
BEGIN
 IF EXISTS (
 SELECT 1
 FROM inserted i
 JOIN Inventario inv 
 ON i.IdSucursal = inv.IdSucursal 
 AND i.IdMedicamento = inv.IdMedicamento
 WHERE inv.CantidadDisponible < CAST(i.Cantidad AS INT)
 )
 BEGIN
 RAISERROR('No hay suficiente stock para realizar la venta', 16, 1);
 ROLLBACK TRANSACTION;
 RETURN;
 END

 INSERT INTO DetalleVenta (IdVenta, IdSucursal, IdMedicamento, Cantidad, Subtotal)
 SELECT IdVenta, IdSucursal, IdMedicamento, Cantidad, Subtotal
 FROM inserted;
END;


/* 
=============================================
Trigger: TR_ActualizarInventario
Tabla: DetalleVenta
Tipo: AFTER INSERT
Descripci�n:
Actualiza el inventario restando la cantidad vendida
cada vez que se registra un detalle de venta.
=============================================
*/

CREATE TRIGGER TR_ActualizarInventario
ON DetalleVenta
AFTER INSERT
AS
BEGIN
 UPDATE inv
 SET inv.CantidadDisponible = inv.CantidadDisponible - CAST(i.Cantidad AS INT)
 FROM Inventario inv
 JOIN inserted i 
 ON inv.IdSucursal = i.IdSucursal 
 AND inv.IdMedicamento = i.IdMedicamento;
END;

/* 
=============================================
Trigger: TR_CalcularSubtotal
Tabla: DetalleVenta
Tipo: AFTER INSERT
Descripci�n:
Calcula autom�ticamente el subtotal multiplicando
la cantidad por el precio del medicamento.
=============================================
*/

CREATE TRIGGER TR_CalcularSubtotal
ON DetalleVenta
AFTER INSERT
AS
BEGIN
 UPDATE dv
 SET Subtotal = CAST(i.Cantidad AS INT) * CAST(m.precioM AS INT)
 FROM DetalleVenta dv
 JOIN inserted i 
 ON dv.IdVenta = i.IdVenta 
 AND dv.IdSucursal = i.IdSucursal 
 AND dv.IdMedicamento = i.IdMedicamento
 JOIN Medicamento m 
 ON i.IdMedicamento = m.IdMedicamento;
END;

/* 
=============================================
Trigger: TR_ActualizarTotalVenta
Tabla: DetalleVenta
Tipo: AFTER INSERT, UPDATE, DELETE
Descripci�n:
Actualiza el total de la venta sumando todos los
subtotales asociados a una misma venta.
=============================================
*/

CREATE TRIGGER TR_ActualizarTotalVenta
ON DetalleVenta
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
 UPDATE v
 SET Total = (
 SELECT SUM(CAST(Subtotal AS INT))
 FROM DetalleVenta dv
 WHERE dv.IdVenta = v.IdVenta
 )
 FROM Venta v
 WHERE v.IdVenta IN (
 SELECT IdVenta FROM inserted
 UNION
 SELECT IdVenta FROM deleted
 );
END;

/* 
=============================================
Trigger: TR_ValidarVencimiento
Tabla: DetalleVenta
Tipo: AFTER INSERT
Descripci�n:
Verifica que el medicamento no est� vencido antes
de completar la venta. Si est� vencido, se cancela
la transacci�n.
=============================================
*/

CREATE TRIGGER TR_ValidarVencimiento
ON DetalleVenta
AFTER INSERT
AS
BEGIN
 IF EXISTS (
 SELECT 1
 FROM inserted i
 JOIN Medicamento m ON i.IdMedicamento = m.IdMedicamento
 WHERE CAST(m.vencimientoM AS DATE) < GETDATE()
 )
 BEGIN
 RAISERROR('No se puede vender un medicamento vencido', 16, 1);
 ROLLBACK TRANSACTION;
 END
END;



/*
**************************
**************************
**************************
*****PARTE DE PRUEBAS*****
**************************
**************************
**************************
*/


/* =========================================
LIMPIEZA PREVIA DE PRUEBAS DE PROCEDIMIENTOS
========================================= */

DELETE FROM DetalleReceta
WHERE IdReceta = 'R91'
   OR IdMedicamento = 'ME91';

DELETE FROM Receta
WHERE IdReceta = 'R91'
   OR IdCliente = 'C91'
   OR IdMedico = 'M91';

DELETE FROM Inventario
WHERE IdMedicamento = 'ME91';

DELETE FROM Medicamento
WHERE IdMedicamento = 'ME91';

DELETE FROM Cliente
WHERE IdCliente = 'C91';

DELETE FROM Medico
WHERE IdMedico = 'M91';
GO


/* =========================================
PRUEBAS DE PROCEDIMIENTOS ALMACENADOS
========================================= */

--------------------------------------------------
-- 1. Prueba de procedimiento almacenado
-- Insertar Cliente
--------------------------------------------------
EXEC Pr_Insertar_Cliente 'C100', 'Luis Vargas', '8888-2020';

SELECT *
FROM Cliente
WHERE IdCliente = 'C100';
GO


--------------------------------------------------
-- 2. Prueba de procedimiento almacenado
-- Insertar Medico
--------------------------------------------------
EXEC Pr_Insertar_Medico 'M91', 'Andrea Solano', 'Pediatria';

SELECT *
FROM Medico
WHERE IdMedico = 'M91';
GO


--------------------------------------------------
-- 3. Prueba de procedimiento almacenado
-- Insertar Medicamento
--------------------------------------------------
EXEC Pr_Insertar_Medicamento 'ME91', 'CM01', 'Paracetamol 500mg', '2500', '2027-12-15';

SELECT *
FROM Medicamento
WHERE IdMedicamento = 'ME91';
GO


--------------------------------------------------
-- 4. Prueba de procedimiento almacenado
-- Insertar Receta
--------------------------------------------------
EXEC Pr_Insertar_Receta 'R91', 'C91', 'M91', '2026-04-13';

SELECT *
FROM Receta
WHERE IdReceta = 'R91';
GO


--------------------------------------------------
-- 5. Prueba de procedimiento almacenado
-- Insertar DetalleReceta
--------------------------------------------------
EXEC Pr_Insertar_DetalleReceta 'R91', 'ME91', '1 tableta cada 8 horas', 'Tomar con agua';

SELECT *
FROM DetalleReceta
WHERE IdReceta = 'R91'
  AND IdMedicamento = 'ME91';
GO




--Pruebas de funciones
SELECT dbo.FN_Stock_Disponible('S47', 'ME07') AS Stock;
SELECT dbo.FN_Precio_Descuento('ME07', 5) AS PrecioFinal;
SELECT dbo.FN_Receta_Activa('C37', 'ME07') AS TieneReceta;
SELECT dbo.FN_Producto_Mas_Vendido('S21') AS ProductoTop;
SELECT dbo.FN_Margen_Ganancia('ME07') AS MargenPorcentaje;

--Prueba de vista
SELECT * FROM VistaMedicamentos;
SELECT * FROM VistaVentas;
SELECT * FROM VistaInventario;
SELECT * FROM VistaDetalleVenta;
SELECT * FROM VistaRecetas;




/* /////////////
PRUEBAS TRIGGERS
//////////////// */


    --para que no choque por registros repetidos, hacemos un delete
    DELETE FROM DetalleVenta
WHERE (IdVenta = 'V01' AND IdSucursal = 'S21' AND IdMedicamento = 'ME31')
   OR (IdVenta = 'V02' AND IdSucursal = 'S22' AND IdMedicamento = 'ME32')
   OR (IdVenta = 'V03' AND IdSucursal = 'S23' AND IdMedicamento = 'ME33');


   --verificar que quedo limpio
   SELECT *
FROM DetalleVenta
WHERE (IdVenta = 'V01' AND IdSucursal = 'S21' AND IdMedicamento = 'ME31')
   OR (IdVenta = 'V02' AND IdSucursal = 'S22' AND IdMedicamento = 'ME32')
   OR (IdVenta = 'V03' AND IdSucursal = 'S23' AND IdMedicamento = 'ME33');



  -- PRUEBA 1: VALIDAR STOCK INSUFICIENTE
   INSERT INTO DetalleVenta (IdVenta, IdSucursal, IdMedicamento, Cantidad, Subtotal)
VALUES ('V01', 'S21', 'ME31', 200, 0);


SELECT *
FROM DetalleVenta
WHERE IdVenta = 'V01'
  AND IdSucursal = 'S21'
  AND IdMedicamento = 'ME31';

SELECT *
FROM Inventario
WHERE IdSucursal = 'S21'
  AND IdMedicamento = 'ME31';


  -- prueba 2 ACTUALIZAR INVENTARIO
  INSERT INTO DetalleVenta (IdVenta, IdSucursal, IdMedicamento, Cantidad, Subtotal)
VALUES ('V01', 'S21', 'ME31', 2, 0);



SELECT *
FROM DetalleVenta
WHERE IdVenta = 'V01'
  AND IdSucursal = 'S21'
  AND IdMedicamento = 'ME31';

SELECT *
FROM Inventario
WHERE IdSucursal = 'S21'
  AND IdMedicamento = 'ME31';

  --volver un medicamento vencido-prueba 3
  UPDATE Medicamento
SET vencimientoM = '2020-01-01'
WHERE IdMedicamento = 'ME31';

--PRUEBA 3 Validar vencimiento
--intentar venderlo
INSERT INTO DetalleVenta (IdVenta, IdSucursal, IdMedicamento, Cantidad, Subtotal)
VALUES ('V02', 'S21', 'ME31', 1, 0);

--devolverlo como estaba
UPDATE Medicamento
SET vencimientoM = '2027-02-14'
WHERE IdMedicamento = 'ME31';

--prueba 4 ACtualizar total venta
--total actual
SELECT *
FROM Venta
WHERE IdVenta = 'V01';

--agregar otro producto a la misma venta
INSERT INTO DetalleVenta (IdVenta, IdSucursal, IdMedicamento, Cantidad, Subtotal)
VALUES ('V01', 'S21', 'ME32', 1, 0);



--vuelve a consultar la venta
SELECT *
FROM Venta
WHERE IdVenta = 'V01';


--prueba 5 calcular subtotal
--ver el precio del medicamento
SELECT IdMedicamento, nombreM, precioM
FROM Medicamento
WHERE IdMedicamento = 'ME32';

--insertar el detalle con subtotal en 0
INSERT INTO DetalleVenta (IdVenta, IdSucursal, IdMedicamento, Cantidad, Subtotal)
VALUES ('V02', 'S22', 'ME32', 3, 0);

--consultar detalle insertado
SELECT *
FROM DetalleVenta
WHERE IdVenta = 'V02'
  AND IdSucursal = 'S22'
  AND IdMedicamento = 'ME32';