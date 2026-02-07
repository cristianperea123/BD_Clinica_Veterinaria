Create database Clinica_Veterinaria

USE Clinica_Veterinaria;
--DROP DATABASE Clinica_Veterinaria;

CREATE TABLE persona (
id_persona int not null ,
nombre nvarchar (50) not null,
apellido nvarchar (50) not null,
cedula nvarchar (15) not null,
direccion nvarchar (50),
telefono nvarchar (15) not null
constraint PK_persona primary key (id_persona)
);


CREATE TABLE clinica (
id_clinica int not null,
nombre_clinica nvarchar (40) not null,
telefono_clinica nvarchar (15) not null,
direccion_clinica nvarchar (50),
nit nvarchar (20) not null
constraint PK_clinica primary key (id_clinica)
);


CREATE TABLE empleado (
id_empleado int not null,
cargo nvarchar (40) not null,
profesion nvarchar (40) not null,
id_persona int,
id_clinica int
constraint PK_empleado primary key (id_empleado),
constraint FK_persona_empleado foreign key (id_persona) references persona(id_persona),
constraint FK_clinica_empleado foreign key (id_clinica) references clinica(id_clinica)
);


CREATE TABLE propietario (
id_propietario int not null,
tipo_cliente nvarchar (20) not null CHECK (tipo_cliente IN ('Preferente', 'Ocasional', 'Única vez')),
id_persona int not null,
id_clinica int
constraint PK_propietario primary key (id_propietario)
constraint FK_persona_propietario foreign key (id_persona) references persona(id_persona),
constraint FK_clinica_propietario foreign key (id_clinica) references clinica(id_clinica)
);


CREATE TABLE mascota (
id_mascota int not null,
nombre nvarchar (20),
edad int CHECK (edad >= 0),
tipo_mascota nvarchar (10) CHECK (tipo_mascota IN ('Domestico', 'Silvestre')),
especie nvarchar (20),
id_propietario int
constraint PK_mascota primary key (id_mascota)
constraint FK_propietario_mascota foreign key references propietario(id_propietario)
);


CREATE TABLE proveedor (
id_proveedor int not null,
nombre_proveedor nvarchar (20) not null,
telefono_proveedor nvarchar (10) not null,
direccion_proveedor nvarchar (50),
nit nvarchar (20) not null  ,
tipo_productos nvarchar (40)CHECK (tipo_productos IN 
('Insumo medico', 'Alimentación mascota', 'Aseo mascota', 'Aseo local', 'Accesorios mascota', 'Papeleria administrativa')),
id_clinica int
constraint PK_proveedor primary key (id_proveedor)
constraint FK_clinica_proveedor foreign key (id_clinica) references clinica(id_clinica)
);


CREATE TABLE servicio (
id_servicio int not null,
fecha_servicio date not null,
hora_servicio time not null CHECK (hora_servicio >= '07:00:00' AND hora_servicio <= '19:00:00'),
id_clinica int
constraint PK_servicio primary key (id_servicio)
constraint FK_clinica_servicio foreign key (id_clinica) references clinica(id_clinica)
);


CREATE TABLE ficha_atencion (
id_ficha int not null,
servicio_solicitado nvarchar (20)CHECK (servicio_solicitado IN ('Médico', 'Estético', 'Recreativo', 'Tienda', 'Guardería')),
servicio_prestado nvarchar(20)CHECK (servicio_prestado IN ('Médico', 'Estético', 'Recreativo', 'Tienda', 'Guardería')),
fecha_atencion date not null,
hora_atencion time not null CHECK (hora_atencion >= '07:00:00' AND hora_atencion <= '19:00:00'),
id_servicio int
constraint PK_ficha_atencion primary key (id_ficha)
constraint FK_servicio_ficha_atencion foreign key (id_servicio) references servicio(id_servicio)
);


CREATE TABLE insumos (
id_insumos int not null,
tipo_insumos nvarchar (50),
fecha_vencimiento date,
tiempos_rotacion nvarchar (30) CHECK (tiempos_rotacion IN ('Diario', 'Semanal', 'Mensual', 'Trimestral', 'Semestral', 'Anual')),
temperatura_almacenada nvarchar (10),
cantidad int CHECK (cantidad > 0),
id_servicio int
constraint PK_insumos primary key (id_insumos)
constraint FK_servicio_insumos foreign key (id_servicio) references servicio(id_servicio)
);



CREATE TABLE medicos (
id_medicos int not null,
motivo_consulta nvarchar (255),
antecedentes nvarchar (255),
id_empleado int,
id_servicio int
constraint PK_medicos primary key (id_medicos)
constraint FK_servicio_medicos foreign key (id_servicio) references servicio(id_servicio),
constraint FK_empleado_medicos foreign key (id_empleado) references empleado(id_empleado)
);


CREATE TABLE general(
id_general int not null,
tipo_general NVARCHAR(50)  CHECK (tipo_general IN 
('Consulta', 'Vacunación', 'Imagenología', 'Urgencias', 'Odontología')),
id_medicos int,
constraint PK_general primary key (id_general),
constraint FK_medico_general foreign key (id_medicos) references medicos(id_medicos)
);



CREATE TABLE especializado(
id_especializado int not null,
tipo_especializados NVARCHAR(50)  CHECK (tipo_especializados IN 
('Interconsulta', 'Cirugía', 'Fisioterapia', 'Cuidados intensivos', 'Oftalmología', 'Neurología', 
'Tratamientos especiales', 'Comportamiento animal', 'Tratamientos alternativos', 'Manejo reproductivo')),
id_medicos int,
constraint PK_especializado primary key (id_especializado),
constraint FK_medico_especilizado foreign key (id_medicos) references medicos(id_medicos)
);



CREATE TABLE formula(
id_formula int not null,
tipo nvarchar (20) CHECK(tipo IN ('general', 'especializado')),
fecha date not null,
recomendaciones nvarchar(255),
id_general int,
id_especializado int null,
tratamiento int null
constraint PK_id_formula primary key (id_formula),
constraint FK_general_formula foreign key (id_general) references general(id_general),
constraint FK_especializado_formula foreign key (id_especializado) references especializado(id_especializado),
constraint FK_einsumos_formula foreign key (tratamiento) references insumos(id_insumos)
);



CREATE TABLE procedimiento_quirurgico(
id_procedimiento int not null,
resumen nvarchar (255),
lugar_procedimiento NVARCHAR(255),
recomendaciones_antes NVARCHAR(255),
recomendaciones_despues NVARCHAR(255),
fecha_procedimiento date not null,
hora_procedimiento time not null CHECK (hora_procedimiento >= '08:00:00' AND hora_procedimiento <= '18:00:00'),
diagnostico_inicial nvarchar (255),
diagnostico_final nvarchar (255),
observaciones nvarchar(255),
id_especializado int
constraint PK_procedimiento_quirurjico primary key (id_procedimiento)
constraint FK_especializado_procedimiento_quirurjico foreign key (id_especializado) references especializado(id_especializado)
);



CREATE TABLE laboratorio(
id_laboratorio int not null,
fecha_muestra date not null,
resultados nvarchar (255),
id_medicos int,
constraint PK_laboratorio primary key (id_laboratorio),
constraint FK_medico_laboratorio foreign key (id_medicos) references medicos(id_medicos)
);



CREATE TABLE estetico (
id_estetico int not null,
tipo_estetico nvarchar(50) CHECK (tipo_estetico IN ('Peluqueria', 'Baño basico', 'Baño medicado', 'Drenaje de glandulas perianales', 
'Corte de uñas','Limpieza de oidos', 'Limpieza de dientes')),
id_servicio int
constraint PK_id_estetico primary key (id_estetico)
constraint FK_servicio_estetico foreign key (id_servicio) references servicio(id_servicio)
);



CREATE TABLE cita(
id_cita int not null,
lugar_cita nvarchar (50) CHECK (lugar_cita IN ('salón 1', 'salón 2', 'salón 3')),
estado_cita nvarchar (50) CHECK (estado_cita IN ('Asignada', 'Cancelada')),
id_estetico int
constraint PK_id_cita primary key (id_cita),
constraint FK_estetico_cita foreign key (id_estetico) references estetico(id_estetico)
);



CREATE TABLE recreativos (
id_recreativos int not null,
tipo_recreativo nvarchar (30) CHECK(tipo_recreativo IN 
('Caminata diurna', 'Hidroterapia', 'Caminata ecologica', 'Desafios con obstaculos', 'Juegos con pelota')),
id_servicio int
constraint PK_recreativos primary key (id_recreativos)
constraint FK_servicio_recreativos foreign key (id_servicio) references servicio(id_servicio)
);



CREATE TABLE tienda (
id_tienda int not null,
productos_tipo nvarchar (70) not null CHECK(productos_tipo IN 
('Medicamento', 'Concentrado', 'Jabón baño mascota', 'Cama', 'Ropa mascota', 'Cepillo para el cabello', 
'Cepillo de dientes para mascota', 'Juguete', 'Comedero', 'Correa', 'Gimnasio', 'Cobija')),
stock_inventario int not null CHECK (stock_inventario >= 0),
pedidos nvarchar (100)CHECK(pedidos IN 
('Pendiente', 'Realizado')),
ventas int CHECK (ventas >= 0),
id_servicio int
constraint PK_tienda primary key (id_tienda)
constraint FK_servicio_tienda foreign key (id_servicio) references servicio(id_servicio)
);



CREATE TABLE factura(
id_factura int not null,
nombre_producto nvarchar (50),
total_factura int  CHECK (total_factura >=  0),
id_tienda int,
constraint PK_factura primary key (id_factura),
constraint FK_tienda_factura foreign key (id_tienda) references tienda(id_tienda)
);



CREATE TABLE detalle(
id_producto int not null,
cantidad int  CHECK (cantidad > 0),
precio_unitario int not null,
id_factura int,
constraint PK_detalle primary key (id_producto),
constraint FK_factura_detalle foreign key (id_factura) references factura(id_factura)
);



CREATE TABLE guarderia(
id_guarderia int not null,
instalacion_asignada NVARCHAR(50),
alojamiento NVARCHAR(30) not null CHECK(alojamiento IN ('Diario', 'Semanal', 'Mensual')), 
descripcion NVARCHAR(50) CHECK(descripcion IN ('campestre', 'urbano')),
duracion NVARCHAR (20),
empleado_cuidador int,
id_servicio int,
constraint PK_guarderia primary key (id_guarderia),
constraint FK_servicio_guarderia foreign key (id_servicio) references servicio(id_servicio),
constraint FK_empleado_guarderia foreign key (empleado_cuidador) references empleado(id_empleado)
);



CREATE TABLE registro_ingreso(
id_registro int not null,
fecha_salida date not null,
hora_salida time not null,
id_guarderia int,
constraint PK_registro_ingreso primary key (id_registro),
constraint FK_guarderia_registro_ingreso foreign key (id_guarderia) references guarderia(id_guarderia)
);



CREATE TABLE historia_clinica(
id_historia_clinica int not null,
id_general int not null,
id_procedimiento int not null,
id_laboratorio int not null,
constraint PK_historia_clinica primary key (id_historia_clinica),
constraint FK_general_historia_clinica foreign key (id_general) references general(id_general),
constraint FK_procedimiento_historia_clinica foreign key (id_procedimiento) references procedimiento_quirurgico (id_procedimiento),
constraint FK_laboratorio_historia_clinica foreign key (id_laboratorio) references laboratorio(id_laboratorio)
);

insert into persona (id_persona, nombre, apellido, cedula, direccion, telefono)
values 
    (1, 'Juan', 'Pérez', 129878989, 'Calle 123', 3102265555),
    (2, 'María', 'López', 987654321, 'Avenida 456', 3212226666),
    (3, 'Carlos', 'González', 553456555, 'Bulevar 789', 3242267777),
    (4, 'Ana', 'Rodríguez', 121476889, 'Avenida Principal', 3002228587),
    (5, 'Luis', 'Martínez', 434935222, 'Calle Secundaria', 3029999999),
    (6, 'Laura', 'Gómez', 321246733, 'Avenida Central', 3021234567),
    (7, 'Miguel', 'Fernández', 445676679, 'Calle de Ejemplo', 3217654321),
    (8, 'Sofía', 'Torres', 55670990, 'Calle Principal', 3159876543),
    (9, 'Diego', 'Ramírez', 65267616, 'Avenida de Prueba', 3162345678),
    (10, 'Elena', 'Hernández', 7865677, 'Calle de Muestra', 3223456789),
    (11, 'Andrés', 'Luna', 8210293843, 'Bulevar Principal', 3244567890),
    (12, 'Isabel', 'Díaz', 92039203, 'Avenida 123', 3105678901),
    (13, 'Pedro', 'García', 10133401, 'Calle 456', 3156789012),
    (14, 'Camila', 'Soto', 134744342, 'Avenida 789', 3157890123),
    (15, 'Roberto', 'Vargas', 121212121, 'Calle de Ejemplo', 3138901234),
    (16, 'Lorena', 'Silva', 131313131, 'Avenida de Prueba', 3129012345),
    (17, 'Pablo', 'Ortega', 141414141, 'Bulevar de Muestra', 3131234567),
    (18, 'Valeria', 'Ríos', 151515151, 'Calle Secundaria', 3112345678),
    (19, 'Hugo', 'Chávez', 161616161, 'Avenida Principal', 3233456789),
    (20, 'Carmen', 'Villa', 171717171, 'Calle 123', 3124567890),
    (21, 'Juan', 'Góngora', 181818181, 'Avenida 456', 3215678901),
    (22, 'Susana', 'Mendoza', 191919191, 'Bulevar Principal', 3236789012),
    (23, 'Daniel', 'Peralta', 202020202, 'Calle 789', 3237890123),
    (24, 'Carolina', 'Salas', 212121212, 'Avenida de Ejemplo', 3168901234),
    (25, 'Javier', 'Rojas', 222222222, 'Calle de Prueba', 3189012345),
    (26, 'Mónica', 'Morales', 232323232, 'Avenida de Muestra', 3001234567),
    (27, 'José', 'Paredes', 242424242, 'Calle Secundaria', 3102345678),
    (28, 'Patricia', 'Marti', 254323323, 'Bulevar de Ejemplo', 3113456789),
    (29, 'Ricardo', 'Figueroa', 264434680, 'Avenida de Prueba', 3124567890),
    (30, 'Laura', 'González', 274345678, 'Calle 123', 3135678901),
    (31, 'Luis', 'Navarro', 285647767, 'Avenida 456', 3156789012),
    (32, 'María', 'Sánchez', 294563421, 'Bulevar Principal', 3147890123),
    (33, 'Fernando', 'Mendoza', 302321105, 'Calle de Ejemplo', 3128901234),
    (34, 'Lucía', 'Rojas', 313639093, 'Avenida de Prueba', 3139012345),
    (35, 'Andrés', 'Silva', 322839023, 'Bulevar de Muestra', 3181234567),
    (36, 'Isabel', 'Chávez', 333278776, 'Calle Secundaria', 3232345678),
    (37, 'Alejandro', 'Pérez', 34909893, 'Avenida Principal', 3243456789),
    (38, 'Camila', 'López', 354322373, 'Calle 123', 3124567890),
    (39, 'Gustavo', 'Gómez', 363421163, 'Avenida 456', 3025678901),
    (40, 'Natalia', 'Villa', 433739073, 'Bulevar Principal', 3016789012);
insert into persona (id_persona, nombre, apellido, cedula, direccion, telefono)
values
    (41, 'John', 'Smith', '123450089', 'Calle 123 Main St', '555-123-4567'),
    (42, 'Mary', 'Johnson', '980054321', 'Transversal 456 Elm St', '555-234-5678'),
    (43, 'James', 'Brown', '456789123', 'Diagonal 789 Oak St', '555-345-6789'),
    (44, 'Jennifer', 'Davis', '321654987', 'Calle 101 Pine St', '555-456-7890'),
    (45, 'Michael', 'Wilson', '987123456', 'Carrera 202 Cedar St', '555-567-8901'),
    (46, 'Susan', 'Martin', '654321789', 'Transversal 303 Birch St', '555-678-9012'),
    (47, 'David', 'Anderson', '789456123', 'Carrera 404 Maple St', '555-789-0123'),
    (48, 'Linda', 'Lee', '234567890', 'Calle 505 Spruce St', '555-890-1234'),
    (49, 'Robert', 'Harris', '567890123', 'Transversal 606 Pine St', '555-901-2345'),
    (50, 'Patricia', 'White', '345678901', 'Calle 707 Oak St', '555-012-3456'),
    (51, 'William', 'Thomas', '234567890', 'Diagonal 808 Elm St', '555-123-4567'),
    (52, 'Elizabeth', 'Clark', '890123456', 'Calle 909 Birch St', '555-234-5678'),
    (53, 'Richard', 'Young', '123456789', 'Carrera 1010 Cedar St', '555-345-6789'),
    (54, 'Karen', 'Turner', '456789123', 'Transversal 11 Maple St', '555-456-7890'),
    (55, 'Joseph', 'Rodriguez', '987654321', 'Diagonal 1212 Spruce St', '555-567-8901'),
    (56, 'Nancy', 'Hall', '321654987', 'Carrera 1313 Pine St', '555-678-9012'),
    (57, 'Daniel', 'Carter', '987123456', 'Transversal 1414 Oak St', '555-789-0123'),
    (58, 'Deborah', 'Morgan', '654321789', 'Carrera 1515 Elm St', '555-890-1234'),
    (59, 'Charles', 'Gonzalez', '789456123', 'Diagonal 1616 Birch St', '555-901-2345'),
    (60, 'Betty', 'Perez', '234567890', 'Carrera 1717 Cedar St', '555-012-3456'),
    (61, 'Dorothy', 'Moore', '345678901', 'Diagonal 1818 Maple St', '555-123-4567'),
    (62, 'Thomas', 'Hernandez', '890123456', 'Transversal 1919 Spruce St', '555-234-5678'),
    (63, 'Sandra', 'Sanchez', '123456789', 'Carrera 2020 Pine St', '555-345-6789'),
    (64, 'Mark', 'Williams', '456789123', 'Calle 2121 Oak St', '555-456-7890'),
    (65, 'Sarah', 'Martinez', '987654321', 'Diagonal 2222 Elm St', '555-567-8901'),
    (66, 'Paul', 'Roberts', '321654987', 'Carrera 2323 Birch St', '555-678-9012'),
    (67, 'Kenneth', 'Lee', '987123456', 'Calle 2424 Cedar St', '555-789-0123'),
    (68, 'Lisa', 'Taylor', '654321789', 'Diagonal 2525 Maple St', '555-890-1234'),
    (69, 'George', 'Lopez', '789456123', 'Carrera 2626 Spruce St', '555-901-2345'),
    (70, 'Donna', 'King', '234567890', 'Diagonal 2727 Pine St', '555-012-3456'),
    (71, 'Edward', 'Garcia', '345678901', 'Transversal 2828 Oak St', '555-123-4567'),
    (72, 'Ruth', 'Jackson', '890123456', 'Transversal 2929 Elm St', '555-234-5678'),
    (73, 'Brian', 'Adams', '123456789', 'Calle 3030 Birch St', '555-345-6789'),
    (74, 'Pamela', 'Wright', '456789123', 'Carrera 3131 Cedar St', '555-456-7890'),
    (75, 'Gary', 'Wilson', '987654321', 'Calle 3232 Maple St', '555-567-8901'),
    (76, 'Jerry', 'Hill', '321654987', 'Diagonal 3333 Spruce St', '555-678-9012'),
    (77, 'Irene', 'Parker', '987123456', 'Transversal 3434 Pine St', '555-789-0123'),
    (78, 'Brenda', 'Torres', '654321789', 'Diagonal 3535 Oak St', '555-890-1234'),
    (79, 'Ralph', 'Ramirez', '789456123', 'Carrera 3636 Elm St', '555-901-2345'),
    (80, 'Denise', 'Wood', '234567890', 'Calle 3737 Birch St', '555-012-3456');
	

insert into clinica (id_clinica, nombre_clinica, telefono_clinica, direccion_clinica, nit)
values 
    (1, 'Clinica veterinaria FELIX sede 1', 3108485068, 'Carrera 25 BB 55-28', '899.999.025-3'),
	(2, 'Clinica veterinaria FELIX sede 2', 3108485068, 'Carrera 26 BB 56-26', '899.999.025-3');

insert into empleado (id_empleado, cargo, profesion, id_persona, id_clinica)
values 
    (1, 'Secretario', 'Secretariado', 1, 1),
    (2, 'Auxiliar Veterinaria', 'Auxiliar Veterinaria', 2, 1),
    (3, 'Veterinario', 'Veterinario', 3, 1),
    (4, 'Estilista', 'Estilista', 4, 1),
    (5, 'Microbiólogo', 'Técnico en Laboratorio', 5, 1),
    (6, 'Secretaria', 'Secretariado', 6, 1),
    (7, 'Auxiliar Veterinario', 'Auxiliar Veterinario', 7, 1),
    (8, 'Estilista', 'Estilista', 8, 1),
    (9, 'Secretario', 'Secretariado', 9, 1),
    (10, 'Veterinaria', 'Veterinaria', 10, 1),
    (11, 'Microbiólogo', 'Técnico en Laboratorio', 11, 1),
    (12, 'Secretaria', 'Secretariado', 12, 1),
    (13, 'Estilista', 'Estilista', 13, 1),
    (14, 'Vendedora', 'Vendedora', 14, 1),
    (15, 'Auxiliar Veterinario', 'Auxiliar Veterinario', 15, 1),
    (16, 'Asistente', 'Asistente', 16, 1),
    (17, 'Contador', 'Contador', 17, 1),
    (18, 'Gerente', 'Gerente', 18, 1),
    (19, 'Administrador', 'Administrador', 19, 1),
    (20, 'Asistente Administrativa', 'Asistencia Administrativa', 20, 1),
    (21, 'Auxiliar Veterinario', 'Auxiliar Veterinario', 21, 1),
    (22, 'Estilista', 'Estilista', 22, 1),
    (23, 'Técnico en Laboratorio', 'Técnico en Laboratorio', 23, 1),
    (24, 'Secretaria', 'Secretariado', 24, 1),
    (25, 'Veterinario', 'Veterinario', 25, 1),
    (26, 'Auxiliar Veterinaria', 'Auxiliar Veterinaria', 26, 1),
    (27, 'Microbiólogo', 'Microbiólogo', 27, 1),
    (28, 'Secretaria', 'Secretariado', 28, 1),
    (29, 'Vendedor', 'Vendedor', 29, 1),
    (30, 'Asistente', 'Asistente', 30, 1),
    (31, 'Estilista', 'Estilista', 31, 1),
    (32, 'Veterinaria', 'Veterinaria', 32, 1),
    (33, 'Técnico en Laboratorio', 'Técnico en Laboratorio', 33, 1),
    (34, 'Veterinaria', 'Veterinaria', 34, 1),
    (35, 'Secretario', 'Secretario', 35, 1),
    (36, 'Auxiliar Veterinaria', 'Auxiliar Veterinaria', 36, 1),
    (37, 'Estilista', 'Estilista', 37, 1),
    (38, 'Veterinaria', 'Veterinaria', 38, 1),
    (39, 'Veterinaria', 'Veterinaria', 39, 1),
    (40, 'Estilista', 'Estilista', 40, 1);

insert into propietario (id_propietario, tipo_cliente, id_persona, id_clinica)
values 
    (1, 'Preferente', 41, 1),
    (2, 'Ocasional', 42, 1),
    (3, 'Única Vez', 43, 1),
    (4, 'Preferente', 44, 1),
    (5, 'Ocasional', 45, 1),
    (6, 'Preferente', 46, 1),
    (7, 'Única Vez', 47, 1),
    (8, 'Ocasional', 48, 1),
    (9, 'Preferente', 49, 1),
    (10, 'Única Vez', 50, 1),
    (11, 'Preferente', 51, 1),
    (12, 'Ocasional', 52, 1),
    (13, 'Preferente', 53, 1),
    (14, 'Única Vez', 54, 1),
    (15, 'Preferente', 55, 1),
    (16, 'Ocasional', 56, 1),
    (17, 'Preferente', 57, 1),
    (18, 'Única Vez', 58, 1),
    (19, 'Ocasional', 59, 1),
    (20, 'Preferente', 60, 1),
    (21, 'Preferente', 61, 1),
    (22, 'Única Vez', 62, 1),
    (23, 'Ocasional', 63, 1),
    (24, 'Preferente', 64, 1),
    (25, 'Única Vez', 65, 1),
    (26, 'Preferente', 66, 1),
    (27, 'Ocasional', 67, 1),
    (28, 'Preferente', 68, 1),
    (29, 'Única Vez', 69, 1),
    (30, 'Preferente', 70, 1),
    (31, 'Ocasional', 71, 1),
    (32, 'Preferente', 72, 1),
    (33, 'Única Vez', 73, 1),
    (34, 'Ocasional', 74, 1),
    (35, 'Preferente', 75, 1),
    (36, 'Única Vez', 76, 1),
    (37, 'Preferente', 77, 1),
    (38, 'Ocasional', 78, 1),
    (39, 'Preferente', 79, 1),
    (40, 'Única Vez', 80, 1);

insert into mascota (id_mascota, nombre, edad, tipo_mascota, especie, id_propietario) VALUES
    (1, 'Luna', 3, 'Domestico', 'Gato', 1),
    (2, 'Max', 2, 'Domestico', 'Perro', 2),
    (3, 'Tiger', 5, 'Domestico', 'Gato', 3),
    (4, 'Buddy', 4, 'Domestico', 'Perro', 4),
    (5, 'Simba', 2, 'Domestico', 'Gato', 5),
    (6, 'Rocky', 6, 'Domestico', 'Perro', 6),
    (7, 'Nala', 3, 'Domestico', 'Gato', 7),
    (8, 'Charlie', 1, 'Domestico', 'Perro', 8),
    (9, 'Oliver', 3, 'Domestico', 'Gato', 9),
    (10, 'Lucy', 12, 'Domestico', 'Perro', 10),
    (11, 'Daisy', 1, 'Domestico', 'Perro', 11),
    (12, 'Milo', 2, 'Domestico', 'Gato', 12),
    (13, 'Lola', 4, 'Domestico', 'Perro', 13),
    (14, 'Chloe', 1, 'Domestico', 'Gato', 14),
    (15, 'Lily', 10, 'Domestico', 'Perro', 15),
    (16, 'Sophie', 3, 'Domestico', 'Gato', 16),
    (17, 'Sadie', 4, 'Domestico', 'Perro', 17),
    (18, 'Kitty', 2, 'Domestico', 'Gato', 18),
    (19, 'Zoe', 3, 'Domestico', 'Perro', 19),
    (20, 'Mia', 1, 'Domestico', 'Gato', 20),
    (21, 'Bella', 2, 'Domestico', 'Perro', 21),
    (22, 'Ruby', 5, 'Domestico', 'Gato', 22),
    (23, 'Molly', 6, 'Domestico', 'Perro', 23),
    (24, 'Lulu', 3, 'Domestico', 'Gato', 24),
    (25, 'Sasha', 4, 'Domestico', 'Perro', 25),
    (26, 'Bear', 2, 'Domestico', 'Perro', 26),
    (27, 'Leo', 3, 'Domestico', 'Gato', 27),
    (28, 'Coco', 1, 'Domestico', 'Perro', 28),
    (29, 'Oscar', 3, 'Domestico', 'Gato', 29),
    (30, 'Rosie', 2, 'Domestico', 'Perro', 30),
    (31, 'Sunny', 1, 'Silvestre', 'León', 31),
    (32, 'Mango', 2, 'Silvestre', 'Tigre', 32),
    (33, 'Rocky', 3, 'Silvestre', 'Leopardo', 33),
    (34, 'Toby', 4, 'Silvestre', 'Pantera', 34),
    (35, 'Buddy', 5, 'Silvestre', 'Elefante', 35),
    (36, 'Luna', 6, 'Silvestre', 'Mono tití', 36),
    (37, 'Misty', 1, 'Silvestre', 'Oso Pardo', 37),
    (38, 'Simba', 2, 'Silvestre', 'León', 38),
    (39, 'Charlie', 3, 'Silvestre', 'Tigre', 39),
    (40, 'Nala', 4, 'Silvestre', 'Pantera Negra', 40);


INSERT INTO proveedor (id_proveedor, nombre_proveedor, telefono_proveedor, direccion_proveedor, nit, tipo_productos, id_clinica)
VALUES
(1, 'Proveedor A', '1234567890', 'Calle 1, Ciudad A', 'NIT-001', 'Insumo medico', 1),
(2, 'Proveedor B', '2345678901', 'Calle 2, Ciudad B', 'NIT-002', 'Alimentación mascota', 1),
(3, 'Proveedor C', '3456789012', 'Calle 3, Ciudad C', 'NIT-003', 'Aseo mascota', 1),
(4, 'Proveedor D', '4567890123', 'Calle 4, Ciudad D', 'NIT-004', 'Aseo local', 1),
(5, 'Proveedor E', '5678901234', 'Calle 5, Ciudad E', 'NIT-005', 'Accesorios mascota', 1),
(6, 'Proveedor F', '6789012345', 'Calle 6, Ciudad F', 'NIT-006', 'Papeleria administrativa', 1),
(7, 'Proveedor G', '7890123456', 'Calle 7, Ciudad G', 'NIT-007', 'Insumo medico', 1),
(8, 'Proveedor H', '8901234567', 'Calle 8, Ciudad H', 'NIT-008', 'Alimentación mascota', 1),
(9, 'Proveedor I', '9012345678', 'Calle 9, Ciudad I', 'NIT-009', 'Aseo mascota', 1),
(10, 'Proveedor J', '1234567890', 'Calle 10, Ciudad J', 'NIT-010', 'Aseo local', 1),
(11, 'Proveedor K', '2345678901', 'Calle 11, Ciudad K', 'NIT-011', 'Accesorios mascota', 1),
(12, 'Proveedor L', '3456789012', 'Calle 12, Ciudad L', 'NIT-012', 'Papeleria administrativa', 1),
(13, 'Proveedor M', '4567890123', 'Calle 13, Ciudad M', 'NIT-013', 'Insumo medico', 1),
(14, 'Proveedor N', '5678901234', 'Calle 14, Ciudad N', 'NIT-014', 'Alimentación mascota', 1),
(15, 'Proveedor O', '6789012345', 'Calle 15, Ciudad O', 'NIT-015', 'Aseo mascota', 1),
(16, 'Proveedor P', '7890123456', 'Calle 16, Ciudad P', 'NIT-016', 'Aseo local', 1),
(17, 'Proveedor Q', '8901234567', 'Calle 17, Ciudad Q', 'NIT-017', 'Accesorios mascota', 1),
(18, 'Proveedor R', '9012345678', 'Calle 18, Ciudad R', 'NIT-018', 'Papeleria administrativa', 1),
(19, 'Proveedor S', '1234567890', 'Calle 19, Ciudad S', 'NIT-019', 'Insumo medico', 1),
(20, 'Proveedor T', '2345678901', 'Calle 20, Ciudad T', 'NIT-020', 'Alimentación mascota', 1),
(21, 'Proveedor U', '3456789012', 'Calle 21, Ciudad U', 'NIT-021', 'Aseo mascota', 1),
(22, 'Proveedor V', '4567890123', 'Calle 22, Ciudad V', 'NIT-022', 'Aseo local', 1),
(23, 'Proveedor W', '5678901234', 'Calle 23, Ciudad W', 'NIT-023', 'Accesorios mascota', 1),
(24, 'Proveedor X', '6789012345', 'Calle 24, Ciudad X', 'NIT-024', 'Papeleria administrativa', 1),
(25, 'Proveedor Y', '7890123456', 'Calle 25, Ciudad Y', 'NIT-025', 'Insumo medico', 1),
(26, 'Proveedor Z', '8901234567', 'Calle 26, Ciudad Z', 'NIT-026', 'Alimentación mascota', 1),
(27, 'Proveedor AA', '9012345678', 'Calle 27, Ciudad AA', 'NIT-027', 'Aseo mascota', 1),
(28, 'Proveedor BB', '1234567890', 'Calle 28, Ciudad BB', 'NIT-028', 'Aseo local', 1),
(29, 'Proveedor CC', '2345678901', 'Calle 29, Ciudad CC', 'NIT-029', 'Accesorios mascota', 1),
(30, 'Proveedor DD', '3456789012', 'Calle 30, Ciudad DD', 'NIT-030', 'Papeleria administrativa', 1),
(31, 'Proveedor EE', '4567890123', 'Calle 31, Ciudad EE', 'NIT-031', 'Insumo medico', 1),
(32, 'Proveedor FF', '5678901234', 'Calle 32, Ciudad FF', 'NIT-032', 'Alimentación mascota', 1),
(33, 'Proveedor GG', '6789012345', 'Calle 33, Ciudad GG', 'NIT-033', 'Aseo mascota', 1),
(34, 'Proveedor HH', '7890123456', 'Calle 34, Ciudad HH', 'NIT-034', 'Aseo local', 1),
(35, 'Proveedor II', '8901234567', 'Calle 35, Ciudad II', 'NIT-035', 'Accesorios mascota', 1),
(36, 'Proveedor JJ', '9012345678', 'Calle 36, Ciudad JJ', 'NIT-036', 'Papeleria administrativa', 1),
(37, 'Proveedor KK', '1234567890', 'Calle 37, Ciudad KK', 'NIT-037', 'Insumo medico', 1),
(38, 'Proveedor LL', '2345678901', 'Calle 38, Ciudad LL', 'NIT-038', 'Alimentación mascota', 1),
(39, 'Proveedor MM', '3456789012', 'Calle 39, Ciudad MM', 'NIT-039', 'Aseo mascota', 1),
(40, 'Proveedor NN', '4567890123', 'Calle 40, Ciudad NN', 'NIT-040', 'Aseo local', 1);


insert into servicio (id_servicio, fecha_servicio, hora_servicio, id_clinica) 
VALUES
    (1, '2023-11-10', '09:00:00', 1),
    (2, '2023-11-13', '10:30:00', 1),
    (3, '2023-11-23', '11:15:00', 1),
    (4, '2023-11-08', '14:45:00', 1),
    (5, '2023-11-10', '16:30:00', 1),
    (6, '2023-11-08', '18:00:00', 1),
    (7, '2023-11-09', '07:30:00', 1),
    (8, '2023-11-09', '09:45:00', 1),
    (9, '2023-11-09', '12:15:00', 1),
    (10, '2023-11-08', '14:00:00', 1),
    (11, '2023-11-12', '15:45:00', 1),
    (12, '2023-11-16', '17:30:00', 1),
    (13, '2023-11-17', '07:15:00', 1),
    (14, '2023-11-17', '09:30:00', 1),
    (15, '2023-11-11', '10:00:00', 1),
    (16, '2023-11-11', '12:30:00', 1),
    (17, '2023-11-12', '15:15:00', 1),
    (18, '2023-11-12', '16:45:00', 1),
    (19, '2023-11-13', '07:30:00', 1),
    (20, '2023-11-13', '09:00:00', 1),
    (21, '2023-11-14', '11:45:00', 1),
    (22, '2023-11-14', '13:00:00', 1),
    (23, '2023-11-15', '14:30:00', 1),
    (24, '2023-11-15', '16:15:00', 1),
    (25, '2023-11-16', '08:45:00', 1),
    (26, '2023-11-16', '10:30:00', 1),
    (27, '2023-11-17', '12:00:00', 1),
    (28, '2023-11-17', '13:30:00', 1),
    (29, '2023-11-11', '16:15:00', 1),
    (30, '2023-11-11', '17:45:00', 1),
    (31, '2023-11-12', '07:30:00', 1),
    (32, '2023-11-12', '08:45:00', 1),
    (33, '2023-11-13', '10:00:00', 1),
    (34, '2023-11-13', '11:30:00', 1),
    (35, '2023-11-14', '13:15:00', 1),
    (36, '2023-11-14', '14:45:00', 1),
    (37, '2023-11-15', '16:30:00', 1),
    (38, '2023-11-15', '17:45:00', 1),
    (39, '2023-11-16', '07:30:00', 1),
    (40, '2023-11-16', '09:00:00', 1),
    (41, '2023-11-08', '08:30:00', 1),
    (42, '2023-11-08', '10:15:00', 1),
    (43, '2023-11-09', '11:45:00', 1),
    (44, '2023-11-09', '14:30:00', 1),
    (45, '2023-11-10', '16:00:00', 1),
    (46, '2023-11-10', '18:00:00', 1),
    (47, '2023-11-11', '07:30:00', 1),
    (48, '2023-11-11', '09:45:00', 1),
    (49, '2023-11-12', '12:15:00', 1),
    (50, '2023-11-12', '14:00:00', 1),
    (51, '2023-11-13', '15:45:00', 1),
    (52, '2023-11-13', '17:30:00', 1),
    (53, '2023-11-14', '07:15:00', 1),
    (54, '2023-11-14', '09:30:00', 1),
    (55, '2023-11-15', '11:00:00', 1),
    (56, '2023-11-15', '12:45:00', 1),
    (57, '2023-11-16', '14:30:00', 1),
    (58, '2023-11-16', '16:15:00', 1),
    (59, '2023-11-17', '08:45:00', 1),
    (60, '2023-11-17', '10:30:00', 1),
    (61, '2023-11-18', '12:00:00', 1),
    (62, '2023-11-18', '13:30:00', 1),
    (63, '2023-11-19', '15:00:00', 1),
    (64, '2023-11-19', '16:45:00', 1),
    (65, '2023-11-20', '07:45:00', 1),
    (66, '2023-11-20', '09:00:00', 1),
    (67, '2023-11-21', '11:30:00', 1),
    (68, '2023-11-21', '13:00:00', 1),
    (69, '2023-11-22', '14:45:00', 1),
    (70, '2023-11-22', '16:30:00', 1),
    (71, '2023-11-23', '08:00:00', 1),
    (72, '2023-11-23', '09:45:00', 1),
    (73, '2023-11-24', '11:15:00', 1),
    (74, '2023-11-24', '12:45:00', 1),
    (75, '2023-11-25', '14:30:00', 1),
    (76, '2023-11-25', '16:00:00', 1),
    (77, '2023-11-26', '07:30:00', 1),
    (78, '2023-11-26', '09:15:00', 1),
    (79, '2023-11-27', '10:45:00', 1),
    (80, '2023-11-27', '12:30:00', 1),
    (81, '2023-11-28', '14:15:00', 1),
    (82, '2023-11-28', '16:30:00', 1),
    (83, '2023-11-29', '08:30:00', 1),
    (84, '2023-11-29', '10:00:00', 1),
    (85, '2023-11-30', '11:45:00', 1),
    (86, '2023-11-30', '13:15:00', 1),
    (87, '2023-12-01', '14:30:00', 1),
    (88, '2023-12-01', '16:15:00', 1),
    (89, '2023-12-02', '08:45:00', 1),
    (90, '2023-12-02', '10:30:00', 1),
    (91, '2023-12-03', '12:00:00', 1),
    (92, '2023-12-03', '13:30:00', 1),
    (93, '2023-12-04', '15:00:00', 1),
    (94, '2023-12-04', '16:45:00', 1),
    (95, '2023-12-05', '07:45:00', 1),
    (96, '2023-12-05', '09:00:00', 1),
    (97, '2023-12-06', '11:30:00', 1),
    (98, '2023-12-06', '13:00:00', 1),
    (99, '2023-12-07', '14:45:00', 1),
    (100, '2023-12-07', '16:30:00', 1);


insert into ficha_atencion (id_ficha, servicio_solicitado, servicio_prestado, fecha_atencion, hora_atencion, id_servicio) 
VALUES
    (1, 'Médico', 'Médico', '2023-11-07', '08:30:00', 1),
    (2, 'Recreativo', 'Recreativo', '2023-11-07', '10:15:00', 63),
    (3, 'Estético', 'Estético', '2023-11-07', '11:45:00', 41),
    (4, 'Tienda', 'Tienda', '2023-11-07', '14:30:00', 83),
    (5, 'Guardería', 'Guardería', '2023-11-07', '16:00:00', 21),
    (6, 'Médico', 'Médico', '2023-11-07', '08:00:00', 2),
    (7, 'Recreativo', 'Recreativo', '2023-11-07', '10:30:00', 64),
    (8, 'Estético', 'Estético', '2023-11-07', '12:15:00', 42),
    (9, 'Tienda', 'Tienda', '2023-11-07', '13:45:00', 84),
    (10, 'Guardería', 'Guardería', '2023-11-07', '15:30:00', 22),
    (11, 'Médico', 'Médico', '2023-11-07', '17:00:00', 3),
    (12, 'Recreativo', 'Recreativo', '2023-11-07', '07:30:00', 65),
    (13, 'Estético', 'Estético', '2023-11-07', '09:45:00', 43),
    (14, 'Tienda', 'Tienda', '2023-11-07', '11:15:00', 85),
    (15, 'Guardería', 'Guardería', '2023-11-07', '14:00:00', 23),
    (16, 'Médico', 'Médico', '2023-11-07', '15:45:00', 4),
    (17, 'Recreativo', 'Recreativo', '2023-11-07', '17:30:00', 66),
    (18, 'Estético', 'Estético', '2023-11-07', '07:15:00', 44),
    (19, 'Tienda', 'Tienda', '2023-11-07', '09:30:00', 86),
    (20, 'Guardería', 'Guardería', '2023-11-07', '11:00:00', 24),
    (21, 'Médico', 'Médico', '2023-11-07', '12:45:00', 5),
    (22, 'Recreativo', 'Recreativo', '2023-11-07', '14:15:00', 67),
    (23, 'Estético', 'Estético', '2023-11-07', '16:00:00', 45),
    (24, 'Tienda', 'Tienda', '2023-11-07', '17:45:00', 87),
    (25, 'Médico', 'Médico', '2023-11-07', '08:30:00', 6),
    (26, 'Recreativo', 'Recreativo', '2023-11-07', '10:15:00', 68),
    (27, 'Estético', 'Estético', '2023-11-07', '11:45:00', 46),
    (28, 'Tienda', 'Tienda', '2023-11-07', '14:30:00', 88),
    (29, 'Guardería', 'Guardería', '2023-11-07', '16:00:00', 25),
    (30, 'Médico', 'Médico', '2023-11-07', '08:00:00', 7),
    (31, 'Recreativo', 'Recreativo', '2023-11-07', '10:30:00', 69),
    (32, 'Estético', 'Estético', '2023-11-07', '12:15:00', 47),
    (33, 'Tienda', 'Tienda', '2023-11-07', '13:45:00', 89),
    (34, 'Guardería', 'Guardería', '2023-11-07', '15:30:00', 26),
    (35, 'Médico', 'Médico', '2023-11-07', '17:00:00', 8),
    (36, 'Recreativo', 'Recreativo', '2023-11-07', '07:30:00', 70),
    (37, 'Estético', 'Estético', '2023-11-07', '09:45:00', 48),
    (38, 'Tienda', 'Tienda', '2023-11-07', '11:15:00', 90),
    (39, 'Guardería', 'Guardería', '2023-11-07', '14:00:00', 27),
    (40, 'Médico', 'Médico', '2023-11-07', '15:45:00', 9);


insert into insumos (id_insumos, tipo_insumos, fecha_vencimiento, tiempos_rotacion, temperatura_almacenada, cantidad, id_servicio)
values
	(1, 'Medicamento', '2024-02-15', 'Semanal', '16°C', 70, 1),
    (2, 'Vacuna parvovirus', '2024-07-31', 'Anual', '26°C', 200, 2),
    (3, 'Sulfato de calcio (yeso)', '2024-03-10', 'Trimestral', '20°C', 80, 3),
    (4, 'Medicamentos', '2024-04-01', 'Mensual', '24°C', 45, 4),
    (5, 'Fluor', '2023-12-25', 'Diario', '18°C', 15, 5),
    (6, 'Gotas medicamento', '2024-01-15', 'Trimestral', '19°C', 70, 6),
    (7, 'Vacuna moquillo', '2024-02-28', 'Semanal', '21°C', 35, 7),
    (8, 'Anestesia', '2024-08-15', 'Anual', '27°C', 300, 8),
	(9, 'Sulfato de calcio (yeso)', '2023-01-01', 'Diario', '20°C', 10, 9),
	(10, 'Fluor', '2023-02-01', 'Semanal', '25°C', 15, 10),
	(11, 'Purgante', '2023-12-31', 'Mensual', '25°C', 100, 11),
	(12, 'Guantes', '2024-05-15', 'Semanal', '18°C', 50, 12),
	(13, 'Purgante', '2024-04-20', 'Mensual', '22°C', 30, 13),
    (14, 'Guantes', '2024-03-10', 'Trimestral', '20°C', 75, 14),
    (15, 'Gotas para los ojos', '2023-12-01', 'Anual', '23°C', 40, 15),
    (16, 'Suero', '2024-06-30', 'Anual', '24°C', 500, 16),
    (17, 'Crema antihongos', '2024-04-15', 'Semanal', '21°C', 150, 17),
    (18, 'Guantes', '2024-05-31', 'Mensual', '19°C', 60, 18),
    (19, 'Guantes', '2023-11-30', 'Diario', '17°C', 20, 19),
    (20, 'Purgante', '2024-01-20', 'Trimestral', '15°C', 90, 20),
	(21, 'Alimentación mascota', '2024-01-15', 'Semanal', '23°C', 130, 21),
    (22, 'Alimentación mascota', '2024-03-10', 'Mensual', '25°C', 55, 22),
    (23, 'Alimentación mascota', '2023-11-20', 'Diario', '20°C', 25, 23),
    (24, 'Alimentación mascota', '2024-01-10', 'Trimestral', '28°C', 70, 24),
    (25, 'Alimentación mascota', '2024-03-15', 'Semanal', '22°C', 80, 25),
    (26, 'Alimentación mascota', '2024-11-30', 'Anual', '30°C', 350, 26),
	(27, 'Alimentación mascota', '2023-03-01', 'Diario', '30°C', 5, 27),
	(28, 'Alimentación mascota', '2023-04-01', 'Diario', '15°C', 20, 28),
    (29, 'Alimentación mascota', '2024-02-05', 'Semanal', '20°C', 120, 29),
    (30, 'Alimentación mascota', '2024-03-20', 'Mensual', '22°C', 55, 30),
    (31, 'Alimentación mascota', '2023-11-15', 'Diario', '17°C', 10, 31),
    (32, 'Alimentación mascota', '2024-01-01', 'Trimestral', '19°C', 80, 32),
    (33, 'Alimentación mascota', '2024-02-10', 'Semanal', '23°C', 65, 33),
    (34, 'Alimentación mascota', '2024-09-30', 'Anual', '28°C', 250, 34),
    (35, 'Alimentación mascota', '2024-01-20', 'Trimestral', '20°C', 85, 35),
    (36, 'Alimentación mascota', '2024-02-28', 'Mensual', '24°C', 50, 36),
    (37, 'Alimentación mascota', '2023-11-10', 'Diario', '17°C', 25, 37),
    (38, 'Alimentación mascota', '2024-01-05', 'Trimestral', '21°C', 60, 38),
    (39, 'Alimentación mascota', '2024-03-01', 'Semanal', '22°C', 75, 39),
    (40, 'Alimentación mascota', '2024-10-31', 'Anual', '29°C', 400, 40),
	(41, 'Aseo mascota', '2024-03-10', 'Trimestral', '20°C', 80, 41),
    (42, 'Aseo mascota', '2024-04-01', 'Mensual', '24°C', 45, 42),
	(43, 'Aseo mascota', '2023-05-01', 'Semanal', '18°C', 8, 43),
	(44, 'Aseo mascota', '2023-06-01', 'Semanal', '22°C', 12, 44),
	(45, 'Aseo mascota', '2023-05-01', 'Semanal', '18°C', 8, 45),
	(46, 'Aseo mascota', '2023-06-01', 'Semanal', '22°C', 12, 46),
    (47, 'Aseo mascota', '2023-12-31', 'Mensual', '27°C', 80, 47),
    (48, 'Aseo mascota', '2024-04-15', 'Semanal', '24°C', 45, 48),
    (49, 'Aseo mascota', '2024-04-20', 'Mensual', '26°C', 15, 49),
    (50, 'Aseo mascota', '2024-06-30', 'Anual', '29°C', 200, 50),
    (51, 'Aseo mascota', '2023-12-31', 'Mensual', '25°C', 100, 51),
    (52, 'Aseo mascota', '2024-05-15', 'Semanal', '18°C', 50, 52),
    (53, 'Aseo mascota', '2024-04-20', 'Mensual', '22°C', 30, 53),
    (54, 'Aseo mascota', '2024-03-10', 'Trimestral', '20°C', 75, 54),
    (55, 'Aseo mascota', '2023-12-01', 'Anual', '23°C', 40, 55),
    (56, 'Aseo mascota', '2024-06-30', 'Anual', '24°C', 500, 56),
    (57, 'Aseo mascota', '2024-04-15', 'Semanal', '21°C', 150, 57),
    (58, 'Aseo mascota', '2024-05-31', 'Mensual', '19°C', 60, 58),
    (59, 'Aseo mascota', '2023-11-30', 'Diario', '17°C', 20, 59),
    (60, 'Aseo mascota', '2024-01-20', 'Trimestral', '15°C', 90, 60),
	(61, 'Accesorios mascota', '2023-05-01', 'Semanal', '18°C', 8, 81),
	(62, 'Accesorios mascota', '2023-06-01', 'Semanal', '22°C', 12, 82),
	(63, 'Accesorios mascota', '2023-03-01', 'Diario', '30°C', 5, 83),
	(64, 'Accesorios mascota', '2023-04-01', 'Diario', '15°C', 20, 84),
	(65, 'Accesorios mascota', '2023-05-01', 'Semanal', '18°C', 8, 85),
	(66, 'Accesorios mascota', '2023-06-01', 'Semanal', '22°C', 12, 86),
	(67, 'Accesorios mascota', '2023-07-01', 'Diario', '27°C', 10, 87),
	(68, 'Accesorios mascota', '2023-08-01', 'Diario', '21°C', 15, 88),
	(69, 'Accesorios mascota', '2023-09-01', 'Diario', '23°C', 10, 89),
	(70, 'Accesorios mascota', '2023-10-01', 'Diario', '19°C', 8, 90),
	(71, 'Accesorios mascota', '2023-11-15', 'Diario', '17°C', 10, 91),
    (72, 'Accesorios mascota', '2024-01-01', 'Trimestral', '19°C', 80, 92),
    (73, 'Accesorios mascota', '2024-02-10', 'Semanal', '23°C', 65, 93),
    (74, 'Accesorios mascota', '2024-09-30', 'Anual', '28°C', 250, 94),
    (75, 'Accesorios mascota', '2024-01-20', 'Trimestral', '20°C', 85, 95),
    (76, 'Accesorios mascota', '2024-02-28', 'Mensual', '24°C', 50, 96),
    (77, 'Accesorios mascota', '2023-11-10', 'Diario', '17°C', 25, 97),
    (78, 'Accesorios mascota', '2024-01-05', 'Trimestral', '21°C', 60, 98),
    (79, 'Accesorios mascota', '2024-03-01', 'Semanal', '22°C', 75, 99),
    (80, 'Accesorios mascota', '2024-10-31', 'Anual', '29°C', 400, 100);

insert into medicos (id_medicos, motivo_consulta, antecedentes, id_empleado, id_servicio)
VALUES
    (1, 'Dolor abdominal y vomito', 'Sin antecedentes', 3, 1),
    (2, 'Completar el esquema de vacunación', 'Antecedentes de alergias', 10, 2),
    (3, 'Cojera, no puede mover la pata delantera', 'Sin antecedentes', 25, 3),
    (4, 'Vómitos con sangre', 'Antecedentes de problemas gastrointestinales', 32, 4),
    (5, 'Problemas dentales', 'Sin antecedentes', 34, 5),
    (6, 'Infección en oído con dolor y materia', 'Antecedentes de infecciones recurrentes', 38, 6),
    (7, 'Completar el esquema de vacunación y vacuna contra la rabia', 'Sin antecedentes', 39, 7),
    (8, 'Perdida de la movilidad en las patas delanteras', 'Antecedentes de problemas nutricionales', 3, 8),
    (9, 'Fractura en pata', 'Antecedentes de traumatismo previo', 10, 9),
    (10, 'Problemas dentales', 'Sin antecedentes', 25, 10),
    (11, 'Dolor abdominal por con intestinos inflamados', 'Antecedentes de cálculos renales', 32, 11),
    (12, 'Necesidad de cirugia de esterilización', 'Sin antecedentes', 34, 12),
    (13, 'Vomito y heces con sangre', 'Antecedentes de sensibilidad alimentaria', 38, 13),
    (14, 'inflamación y quiste en el abdomen', 'Sin antecedentes', 39, 14),
    (15, 'Perdida de la vista', 'Antecedentes de problemas cardíacos', 3, 15),
    (16, 'Debilidad y perdida del apetito', 'Sin antecedentes', 10, 16),
    (17, 'Problemas en la piel con perdida del pelo en la cabeza y el lomo', 'Antecedentes de insuficiencia renal', 25, 17),
    (18, 'Examenes de rutina', 'Antecedentes de epilepsia', 32, 18),
    (19, 'Sobre peso y exceso de grasa', 'Sin antecedentes', 34, 19),
    (20, 'Problemas digestivos y circulatorios', 'Antecedentes de problemas intestinales', 38, 20);

INSERT INTO general (id_general, tipo_general, id_medicos)
VALUES
(1, 'Consulta', 1),
(2, 'Vacunación', 2),
(3, 'Imagenología', 3),
(4, 'Urgencias', 4),
(5, 'Odontología', 5),
(6, 'Consulta', 6),
(7, 'Vacunación', 7),
(8, 'Imagenología', 8),
(9, 'Urgencias', 9),
(10, 'Odontología', 10);


insert into especializado (id_especializado, tipo_especializados, id_medicos)
VALUES
(1, 'Cirugía', 11),
(2, 'Manejo reproductivo', 12),
(3, 'Cuidados intensivos', 13),
(4, 'Cuidados intensivos', 14),
(5, 'Oftalmología', 15);


insert into formula (id_formula, tipo, fecha, recomendaciones, id_general, id_especializado, tratamiento)
values
    (1,	'general', '2023-11-10', 'Tomar cada ocho horas', 1,	 null,1),
    (2, 'general', '2023-11-13', 'aplicar dos dosis', 2,	 null,2),
    (3, 'general', '2023-11-23', 'No mojar el yeso', 3,	 null,3),
    (4, 'general', '2023-11-08', 'Tomar cada 8 horas', 4,	 null,4),
    (5, 'general', '2023-11-10','No comer en las próximas 3 horas',  5,	 null,5),
    (6, 'general', '2023-11-08','Aplicar cada 4 horas',  6,	 null,6),
    (7, 'general', '2023-11-09','Aplicar 3 dosis',  7,	 null,7),
    (8, 'general', '2023-11-09', 'Evitar dormir por almenos 4 horas', 8,	 null,8),
    (9, 'general', '2023-11-09', 'No mojar el yeso', 9,	 null,9),
    (10,'general', '2023-11-08', 'No comer en las próximas 3 horas', 10, null,10);


insert into formula (id_formula, tipo, fecha, recomendaciones, id_general, id_especializado, tratamiento)
values
    (11,'especializado','2023-12-04','No comer en las próximas 3 horas', null,	 1, 11),
    (12,'especializado','2023-12-04','Sin recomendaciones', null,	 2,12),
    (13,'especializado','2023-12-04','No comer en las próximas 3 horas', null,	 3,13),
    (14,'especializado','2023-12-04','Sin recomendaciones', null,	 4,14),
    (15,'especializado','2023-12-04','Aplicar cada 4 horas', null,	 5,15);


Insert into  procedimiento_quirurgico (id_procedimiento, resumen, lugar_procedimiento, recomendaciones_antes, recomendaciones_despues, fecha_procedimiento, hora_procedimiento, diagnostico_inicial, diagnostico_final, observaciones, id_especializado)
VALUES
    (1, 'Extracción de apéndice', 'Quirofano 1', 'No consumir alimentos 8 horas antes de la cirugía', 'Realizar curaciones', '2024-01-10', '10:30:00', 'Dolor abdominal agudo', 'Procedimiento exitoso', 'El paciente se recupera favorablemente', 1),
    
    (2, 'Cirugía de castración', 'Quirofano 2', 'Evitar alimentos 6 horas antes de la cirugía', 'Descanso después del procedimiento', '2024-01-11', '14:15:00', 'Capacidad de reproducción no deseada', 'Sin hallazgos anormales', 'Proceso de recuperación normal', 2),

    (3, 'Extracción de obstrucción intestinal', 'Quirofano 3', 'Ayuno de 12 horas', 'Dieta liquida por 5 días', '2024-01-12', '09:00:00', 'Síntomas gastrointestinales', 'Extracción exitosa', 'Se recomienda seguir las indicaciones postoperatorias', 3),

    (4, 'Hernia', 'Quirofano 1', 'Dieta líquida un día antes', 'Dieta liquida por 5 días', '2024-01-13', '16:30:00', 'Dolor y limitación en la movilidad', 'Mejora en la movilidad', 'Se sugiere curación de la herida dos vez al día por 2 semanas', 4),

    (5, 'Cirugía de cataratas', 'Quirofano 2', 'Evitar alimentos 12 horas antes de la cirugía', 'Aplicar gotas medicadas', '2024-01-14', '12:00:00', 'Visión borrosa', 'Mejora significativa en la visión', 'El paciente está en buen estado', 5);


insert into laboratorio (id_laboratorio, fecha_muestra, resultados, id_medicos)
VALUES
(1, '2023-10-10', 'Análisis de sangre completo favorable', 16),
(2, '2023-10-15', 'Cultivo de bacterias positivo para hongos', 17),
(3, '2023-10-20', 'Prueba de orina con presencia de potacio', 18),
(4, '2023-10-25', 'Panel de lípidos positivo', 19),
(5, '2023-10-30', 'Hemograma con resultado no concluyente', 20);


insert into estetico(id_estetico, tipo_estetico, id_servicio)
values
(1, 'Peluqueria', 21),
(2, 'Baño basico', 22),
(3, 'Baño medicado', 23),
(4, 'Drenaje de glandulas perianales', 24),
(5, 'Corte de uñas', 25),
(6, 'Limpieza de oidos', 26),
(7, 'Limpieza de dientes', 27),
(8, 'Peluqueria', 28),
(9, 'Baño basico', 29),
(10, 'Baño medicado', 30),
(11, 'Drenaje de glandulas perianales', 31),
(12, 'Corte de uñas', 32),
(13, 'Limpieza de oidos', 33),
(14, 'Limpieza de dientes', 34),
(15, 'Peluqueria', 35),
(16, 'Baño basico', 36),
(17, 'Baño medicado', 37),
(18, 'Drenaje de glandulas perianales', 38),
(19, 'Corte de uñas', 39),
(20, 'Limpieza de oidos', 40);


insert into cita (id_cita, lugar_cita, estado_cita, id_estetico)
values
    (1, 'salón 1', 'Asignada', 1),
    (2, 'salón 2', 'Asignada', 2),
    (3, 'salón 3', 'Cancelada', 3),
    (4, 'salón 1', 'Asignada', 4),
    (5, 'salón 2', 'Asignada', 5),
    (6, 'salón 3', 'Cancelada', 6),
    (7, 'salón 1', 'Asignada', 7),
    (8, 'salón 2', 'Asignada', 8),
    (9, 'salón 3', 'Cancelada', 9),
    (10, 'salón 1', 'Asignada', 10),
    (11, 'salón 2', 'Asignada', 11),
    (12, 'salón 3', 'Cancelada', 12),
    (13, 'salón 1', 'Asignada', 13),
    (14, 'salón 2', 'Asignada', 14),
    (15, 'salón 3', 'Cancelada', 15),
    (16, 'salón 1', 'Asignada', 16),
    (17, 'salón 2', 'Asignada', 17),
    (18, 'salón 3', 'Cancelada', 18),
    (19, 'salón 1', 'Asignada', 19),
    (20, 'salón 2', 'Asignada', 20);


insert into recreativos (id_recreativos, tipo_recreativo, id_servicio)
VALUES
(1, 'Caminata diurna', 61),
(2, 'Hidroterapia', 62),
(3, 'Caminata ecologica', 63),
(4, 'Desafios con obstaculos', 64),
(5, 'Juegos con pelota', 65),
(6, 'Caminata diurna', 66),
(7, 'Hidroterapia', 67),
(8, 'Caminata ecologica', 68),
(9, 'Desafios con obstaculos', 69),
(10, 'Juegos con pelota', 70),
(11, 'Caminata diurna', 71),
(12, 'Hidroterapia', 72),
(13, 'Caminata ecologica', 73),
(14, 'Desafios con obstaculos', 74),
(15, 'Juegos con pelota', 75),
(16, 'Caminata diurna', 76),
(17, 'Hidroterapia', 77),
(18, 'Caminata ecologica', 78),
(19, 'Desafios con obstaculos', 79),
(20, 'Juegos con pelota', 80);


insert into tienda (id_tienda, productos_tipo, stock_inventario, pedidos, ventas, id_servicio)
VALUES
(1, 'Medicamento', 50, 'Pendiente', 100, 81),
(2, 'Concentrado', 75, 'Realizado', 250, 82),
(3, 'Jabón baño mascota', 30, 'Pendiente', 60, 83),
(4, 'Cama', 20, 'Realizado', 120, 84),
(5, 'Ropa mascota', 45, 'Pendiente', 80, 85),
(6, 'Cepillo para el cabello', 60, 'Pendiente', 40, 86),
(7, 'Cepillo de dientes para mascota', 55, 'Realizado', 75, 87),
(8, 'Juguete', 70, 'Pendiente', 110, 88),
(9, 'Comedero', 90, 'Pendiente', 140, 89),
(10, 'Correa', 25, 'Realizado', 70, 90),
(11, 'Gimnasio', 10, 'Realizado', 35, 91),
(12, 'Cobija', 15, 'Pendiente', 50, 92),
(13, 'Medicamento', 40, 'Pendiente', 90, 93),
(14, 'Concentrado', 80, 'Pendiente', 180, 94),
(15, 'Jabón baño mascota', 35, 'Realizado', 55, 95),
(16, 'Cama', 70, 'Pendiente', 130, 96),
(17, 'Ropa mascota', 20, 'Realizado', 65, 97),
(18, 'Cepillo para el cabello', 55, 'Realizado', 75, 98),
(19, 'Cepillo de dientes para mascota', 30, 'Pendiente', 45, 99),
(20, 'Juguete', 25, 'Pendiente', 60, 100);


insert into factura (id_factura, nombre_producto, total_factura, id_tienda)
values
	(1, 'Concentrado', '120000', 2),
	(2, 'Medicamento', '120000', 1),
	(3, 'Jabon baño mascota', '75000', 3),
	(4, 'Concentrado', '420000', 2),
	(5, 'Medicamento', '270000', 1),
	(6, 'Cama', '600000', 4),
	(7, 'Medicamento', '60000', 1),
	(8, 'Jabon baño mascota', '60000', 3),
	(9, 'Cama', '30000', 4),
	(10, 'Comedero', '490000', 9),
	(11, 'Ropa mascota', '450000', 5),
	(12, 'Medicamento', '180000', 1),
	(13, 'Cepillo para el cabello', '45000', 6),
	(14, 'Correa', '160000', 10),
	(15, 'Concentrado', '60000', 2),
	(16, 'Juguete', '45000', 8),
	(17, 'Medicamento', '150000', 1),
    (18, 'Concentrado', '360000', 2),
	(19, 'Cepillo para el cabello', '30000', 6),
	(20, 'Concentrado', '180000', 2);

insert into detalle (id_producto, cantidad, precio_unitario, id_factura)
values
	(1, '2', '60000', 1),
	(2, '4', '30000', 2),
	(3, '5', '15000', 3),
	(4, '7', '60000', 4),
	(5, '9', '30000', 5),
	(6, '10', '60000', 6),
	(7, '2', '30000', 7),
	(8, '4', '15000', 8),
	(9, '5', '60000', 9),
	(10, '7', '70000', 10),
	(11, '5', '90000', 11),
	(12, '6', '30000', 12),
	(13, '3', '15000', 13),
	(14, '4', '40000', 14),
	(15, '1', '60000', 15),
	(16, '3', '15000', 16),
	(17, '5', '30000', 17),
    (18, '6', '60000', 18),
	(19, '2', '15000', 19),
	(20, '3', '60000', 20);

INSERT INTO guarderia (id_guarderia, instalacion_asignada, alojamiento, descripcion, duracion, empleado_cuidador, id_servicio)
VALUES
(1, 'Habitación 1', 'Diario', 'campestre', '4 días', 2, 61),
(2, 'Habitación 2', 'Semanal', 'urbano', '3 semanas', 7, 62),
(3, 'Habitación 3', 'Mensual', 'campestre', '1 mes', 15, 63),
(4, 'Habitación 4', 'Diario', 'urbano', '3 días', 21, 64),
(5, 'Habitación 5', 'Semanal', 'campestre', '1 semanas', 26, 65),
(6, 'Habitación 6', 'Mensual', 'urbano', '1 mes', 36, 66),
(7, 'Habitación 7', 'Diario', 'campestre', '6 días', 2, 67),
(8, 'Habitación 8', 'Semanal', 'urbano', '3 semanas', 7, 68),
(9, 'Habitación 9', 'Mensual', 'campestre', '2 meses', 15, 69),
(10, 'Habitación 10', 'Diario', 'urbano', '6 días', 21, 70),
(11, 'Habitación 11', 'Semanal', 'campestre', '3 semanas', 26, 71),
(12, 'Habitación 12', 'Mensual', 'urbano', '2 meses', 36, 72),
(13, 'Habitación 13', 'Diario', 'campestre', '4 días', 2, 73),
(14, 'Habitación 14', 'Semanal', 'urbano', '2 semanas', 7, 74),
(15, 'Habitación 15', 'Mensual', 'campestre', '1 mes', 15, 75),
(16, 'Habitación 16', 'Diario', 'urbano', '6 días', 21, 76),
(17, 'Habitación 17', 'Semanal', 'campestre', '1 semana', 26, 77),
(18, 'Habitación 18', 'Mensual', 'urbano', '3 meses', 36, 78),
(19, 'Habitación 19', 'Diario', 'campestre', '3 días', 2, 79),
(20, 'Habitación 20', 'Semanal', 'urbano', '1 semana', 7, 80);

insert into registro_ingreso (id_registro, fecha_salida, hora_salida, id_guarderia)
VALUES
(1,'2023-11-22','12:00:00',1),
(2,'2023-12-09','13:30:00',2),
(3,'2023-12-19','15:00:00',3),
(4,'2023-11-22','16:45:00',4),
(5,'2023-11-27','07:45:00',5),
(6,'2023-12-20','09:00:00',6),
(7,'2023-11-27','11:30:00',7),
(8,'2023-12-12','13:00:00',8),
(9,'2023-01-22','14:45:00',9),
(10,'2023-11-28','16:30:00',10),
(11,'2023-12-14','08:00:00',11),
(12,'2024-01-23','09:45:00',12),
(13,'2023-11-28','11:15:00',13),
(14,'2023-12-08','12:45:00',14),
(15,'2023-12-25','14:30:00',15),
(16,'2023-12-01','16:00:00',16),
(17,'2023-12-03','07:30:00',17),
(18,'2023-02-26','09:15:00',18),
(19,'2023-11-30','10:45:00',19),
(20,'2023-12-04','12:30:00',20)

insert into historia_clinica (id_historia_clinica, id_general, id_procedimiento, id_laboratorio)
values
    (1,	 1,    1, 5),
    (2,  2,    2, 4),
    (3,  3,    3,  3),
    (4,  4,    4,  2),
    (5,  5,    5,  1),
    (6,  6,    5,  1),
    (7,  7,    4,  2),
    (8,  8,    3,  3),
    (9,  9,    2,  4),
    (10, 10,   1,  5),
    (11, 10, 1,  5),
    (12, 9, 2,  4),
    (13, 8, 3,  3),
    (14, 7, 4,  2),
    (15, 6, 5,  1),
    (16, 5, 5, 1),
    (17, 4, 4, 2),
    (18, 3, 3, 3),
    (19, 2, 2, 4),
    (20, 1, 1, 5);


/*SELECT *FROM persona
SELECT *FROM clinica
SELECT *FROM empleado
SELECT *FROM propietario
SELECT *FROM proveedor
SELECT *FROM servicio
SELECT *FROM ficha_atencion
SELECT *FROM insumos
SELECT *FROM medicos
SELECT *FROM especializado
SELECT *FROM formula
SELECT *FROM procedimiento_quirurgico
SELECT *FROM laboratorio
SELECT *FROM estetico
SELECT *FROM cita
SELECT *FROM recreativos
SELECT *FROM tienda
SELECT *FROM factura
SELECT *FROM detalle
SELECT *FROM guarderia
SELECT *FROM registro_ingreso
SELECT *FROM historia_clinica*/

/*D. CONSULTAS CON JOIN*/

/*CONSULTAR LOS SERVICIOS PRESTADOS A LOS PROPIETARIOS ORDENADOS POR TIPO DE SERVICIO*/
SELECT	dbo.persona.nombre+' '+ dbo.persona.apellido AS PROPIETARIO, dbo.persona.telefono, dbo.mascota.nombre AS NOMBRE_MASCOTA, 
		dbo.mascota.edad, dbo.mascota.tipo_mascota, dbo.mascota.especie, dbo.clinica.nombre_clinica, dbo.clinica.direccion_clinica, 
        dbo.ficha_atencion.servicio_solicitado, dbo.ficha_atencion.servicio_prestado, dbo.ficha_atencion.fecha_atencion
FROM	dbo.clinica 
	INNER JOIN dbo.propietario ON dbo.clinica.id_clinica = dbo.propietario.id_clinica 
	INNER JOIN dbo.mascota ON dbo.propietario.id_propietario = dbo.mascota.id_propietario 
	INNER JOIN dbo.persona ON dbo.propietario.id_persona = dbo.persona.id_persona 
	INNER JOIN dbo.servicio ON dbo.clinica.id_clinica = dbo.servicio.id_clinica 
	INNER JOIN dbo.ficha_atencion ON dbo.servicio.id_servicio = dbo.ficha_atencion.id_servicio
ORDER BY dbo.ficha_atencion.servicio_prestado


/* CONSULTAR LOS PRODUCTOS QUE SE HAN COMPRADO EN LA TIENDA EN FORMA DESCENDIENTE DE PRECIOS*/
SELECT	dbo.mascota.nombre AS NOMBRE_MASCOTA, dbo.mascota.edad, dbo.mascota.tipo_mascota, dbo.mascota.especie, 
		dbo.persona.nombre+ ' '+ dbo.persona.apellido AS PROPIETARIO, dbo.persona.telefono, 
		dbo.clinica.nombre_clinica, dbo.clinica.direccion_clinica, dbo.tienda.productos_tipo, dbo.factura.nombre_producto, 
		dbo.factura.total_factura
FROM	dbo.mascota 
		INNER JOIN dbo.propietario ON dbo.mascota.id_propietario = dbo.propietario.id_propietario 
		INNER JOIN dbo.persona ON dbo.propietario.id_persona = dbo.persona.id_persona 
		INNER JOIN dbo.clinica ON dbo.propietario.id_clinica = dbo.clinica.id_clinica 
		INNER JOIN dbo.servicio ON dbo.clinica.id_clinica = dbo.servicio.id_clinica 
		INNER JOIN dbo.tienda ON dbo.servicio.id_servicio = dbo.tienda.id_servicio 
		INNER JOIN dbo.factura ON dbo.tienda.id_tienda = dbo.factura.id_tienda
ORDER BY dbo.factura.total_factura DESC


/* CONSULTAR CIRUGIAS QUE HAN HECHO LOS PROFESIONALES*/
SELECT	dbo.procedimiento_quirurgico.resumen AS PROCEDIMIENTO, dbo.procedimiento_quirurgico.lugar_procedimiento, 
		dbo.procedimiento_quirurgico.fecha_procedimiento, dbo.procedimiento_quirurgico.observaciones, dbo.clinica.nombre_clinica, 
        dbo.clinica.direccion_clinica, dbo.empleado.cargo, dbo.empleado.profesion, 
		dbo.persona.nombre+' '+ dbo.persona.apellido AS NOMBRE_DEL_PROFESIONAL
FROM	dbo.procedimiento_quirurgico 
		INNER JOIN dbo.especializado ON dbo.procedimiento_quirurgico.id_especializado = dbo.especializado.id_especializado 
		INNER JOIN dbo.medicos ON dbo.especializado.id_medicos = dbo.medicos.id_medicos 
		INNER JOIN dbo.servicio ON dbo.medicos.id_servicio = dbo.servicio.id_servicio 
		INNER JOIN dbo.clinica ON dbo.servicio.id_clinica = dbo.clinica.id_clinica 
		INNER JOIN dbo.empleado ON dbo.medicos.id_empleado = dbo.empleado.id_empleado AND dbo.clinica.id_clinica = dbo.empleado.id_clinica 
		INNER JOIN dbo.persona ON dbo.empleado.id_persona = dbo.persona.id_persona


/* CONSULTAR LOS EMPLEADOS QUE TRABAJAN EN LA CLINICA Y SUS CARGOS */
SELECT persona.nombre+' '+ persona.apellido AS EMPLEADO, persona.cedula, persona.direccion,
persona.telefono, empleado.cargo, empleado.profesion, clinica.nombre_clinica, clinica.direccion_clinica
FROM persona
		INNER JOIN empleado ON persona.id_persona =empleado.id_empleado
		LEFT JOIN clinica ON empleado.id_clinica = clinica.id_clinica
ORDER BY empleado.profesion;


-- E. FUNCIONES DE TABLA Y ESCALAR


-- ==========================================================================================
-- FUNCION DE TABLA
-- Author:	<Cristian Perea - Jorge Cadavid >
-- Create date: <27-05-2024>
-- Description:	<  FUNCION PARA LISTAR A LOS 50 MEJORES CLIENTES CON EL ARTICULO COMPRADO Y EL VALOR DE LA COMPRA ORDENADOS EN FORMA
-- DESCENDENTE DE PRECIO >
-- ==========================================================================================


--DROP FUNCTION MEJORES_CLIENTES
--ALTER FUNCTION MEJORES_CLIENTES () 
CREATE FUNCTION MEJORES_CLIENTES () 
RETURNS TABLE 
AS
RETURN 
(
SELECT	TOP 50 dbo.mascota.nombre AS NOMBRE_MASCOTA, dbo.mascota.tipo_mascota, dbo.mascota.especie, 
		dbo.persona.nombre+ ' '+ dbo.persona.apellido AS PROPIETARIO, dbo.persona.telefono, 
		dbo.clinica.nombre_clinica, dbo.clinica.direccion_clinica, dbo.factura.nombre_producto AS PRODUCTO, 
		dbo.factura.total_factura
FROM	dbo.mascota 
		INNER JOIN dbo.propietario ON dbo.mascota.id_propietario = dbo.propietario.id_propietario 
		INNER JOIN dbo.persona ON dbo.propietario.id_persona = dbo.persona.id_persona 
		INNER JOIN dbo.clinica ON dbo.propietario.id_clinica = dbo.clinica.id_clinica 
		INNER JOIN dbo.servicio ON dbo.clinica.id_clinica = dbo.servicio.id_clinica 
		INNER JOIN dbo.tienda ON dbo.servicio.id_servicio = dbo.tienda.id_servicio 
		INNER JOIN dbo.factura ON dbo.tienda.id_tienda = dbo.factura.id_tienda
ORDER BY dbo.factura.total_factura DESC
)
GO

SELECT *FROM MEJORES_CLIENTES()


-- ==========================================================================================
-- FUNCION DE TABLA
-- Author:	<Cristian Perea - Jorge Cadavid >
-- Create date: <27-05-2024>
-- Description:	< FUNCION PARA LISTAR EL TOTAL DE CADA PRODUCTO VENDIDO>
-- ==========================================================================================


--DROP FUNCTION TOTAL_VENTAS
--ALTER FUNCTION TOTAL_VENTAS()
CREATE FUNCTION TOTAL_VENTAS()
RETURNS TABLE
AS
RETURN
( SELECT tienda.productos_tipo, SUM (detalle.cantidad) AS cantidad_total_vendida
    FROM tienda
    JOIN factura ON tienda.id_tienda = factura.id_tienda
    JOIN detalle ON factura.id_factura = detalle.id_factura
    GROUP BY tienda.productos_tipo
);
GO

SELECT * FROM TOTAL_VENTAS();

--==========================================================================================--
-- FUNCION ESCALAR
-- Author:	<Cristian Perea - Jorge Cadavid >
-- Create date: <27-05-2024>
 --Description:< CATEGORIZAR LOS PRODUCTOS POR PRECIO: 
 --SI SU PRECIO ES >= 150000 SERA PRODUCTO PREMIUM
 --SI SU PRECIO ESTA ENTRE >= 70000 AND <149999 SERA PRODUCTO NORMAL
 --SI SU PRECIO ES DIFERENTE SERA PRODUCTO DE BAJA CALIDAD
 --==========================================================================================


--DROP FUNCTION  CATEGORIA_PRODUCTO
--ALTER FUNCTION CATEGORIA_PRODUCTO
CREATE FUNCTION CATEGORIA_PRODUCTO (@PRODUCT INT)
RETURNS VARCHAR (25)
AS
BEGIN
	-- Declare the return variable here
	DECLARE @TOTAL_VENTAS FLOAT
	DECLARE @CATEGORIA_@PRODUCT VARCHAR (25)

SELECT	@TOTAL_VENTAS  = dbo.factura.total_factura
FROM	dbo.factura
WHERE dbo.factura.total_factura  = @PRODUCT
	IF @TOTAL_VENTAS >= 150000
	SET @CATEGORIA_@PRODUCT = 'PRODUCTO PREMIUM'
	ELSE
	IF @TOTAL_VENTAS >= 70000 AND @TOTAL_VENTAS <149999
	SET @CATEGORIA_@PRODUCT = 'PRODUCTO NORMAL'
	ELSE
	SET @CATEGORIA_@PRODUCT = 'PRODUCTO DE BAJA CALIDAD'


	-- Return the result of the function
	RETURN @CATEGORIA_@PRODUCT

END
GO


SELECT dbo.factura.total_factura AS PRECIO, dbo.factura.nombre_producto, dbo.CATEGORIA_PRODUCTO (dbo.factura.total_factura) AS CATEGORIA_PRODUCTO
FROM dbo.factura


--==========================================================================================--
--FUNCION ESCALAR
 --Author:<Cristian Perea - Jorge Cadavid >
 --Create date: <27-05-2024>
 --Description:<Calcular el total de ventas por tipo de producto en la tienda: 
--Esta función tomaría como argumento el tipo de producto y devolvería la suma total de las ventas para ese producto en la tienda.>
 --==========================================================================================*/

--DROP FUNCTION CalcularVentasPorProducto
--ALTER FUNCTION CalcularVentasPorProducto
CREATE FUNCTION CalcularVentasPorProducto (@tipo_producto NVARCHAR(70))
RETURNS INT
AS
BEGIN
    DECLARE @total_ventas FLOAT;

	SELECT @total_ventas = SUM(ventas)
    FROM tienda
    WHERE productos_tipo = @tipo_producto;
	RETURN ISNULL(@total_ventas, 0); 
	END;

--ISNULL Es la expresión que se va a comprobar si es NULL. check_expression puede ser de cualquier tipo.

    
SELECT dbo.CalcularVentasPorProducto('Concentrado') AS NUMERO_DE_ARTICULOS_VENDIDOS;
SELECT dbo.CalcularVentasPorProducto('Medicamento') AS NUMERO_DE_ARTICULOS_VENDIDOS;
SELECT dbo.CalcularVentasPorProducto('Jabón baño mascota') AS NUMERO_DE_ARTICULOS_VENDIDOS;
SELECT dbo.CalcularVentasPorProducto('Cama') AS NUMERO_DE_ARTICULOS_VENDIDOS;
SELECT dbo.CalcularVentasPorProducto('Ropa mascota') AS NUMERO_DE_ARTICULOS_VENDIDOS;
SELECT dbo.CalcularVentasPorProducto('Cepillo para el cabello') AS NUMERO_DE_ARTICULOS_VENDIDOS;
SELECT dbo.CalcularVentasPorProducto('Cepillo de dientes para mascota') AS NUMERO_DE_ARTICULOS_VENDIDOS;
SELECT dbo.CalcularVentasPorProducto('Comedero') AS NUMERO_DE_ARTICULOS_VENDIDOSo;
SELECT dbo.CalcularVentasPorProducto('Correa') AS NUMERO_DE_ARTICULOS_VENDIDOS;
SELECT dbo.CalcularVentasPorProducto('Gimnasio') AS NUMERO_DE_ARTICULOS_VENDIDOS;
SELECT dbo.CalcularVentasPorProducto('Cobija') AS NUMERO_DE_ARTICULOS_VENDIDOS;


--F. CONSULTAS CON TEORIA DE CONSJUNTOS


/* Reporte de los datos personales de los clientes que tienen mascotas de tipo silvestre*/
select persona.nombre, persona.apellido, persona.cedula, persona.direccion, persona.telefono, 
propietario.tipo_cliente, mascota.nombre, mascota.edad, mascota.tipo_mascota, mascota.especie
from persona
inner join propietario on persona.id_persona =propietario.id_persona
right join mascota on mascota.id_propietario = propietario.id_propietario
where mascota.tipo_mascota = 'Silvestre'
ORDER BY persona.nombre;


/* Consultar que tipo de insumos se utilizaron en una consulta medica, las información de la atención en orden cronológico y el profesional a cargo*/
select insumos.tipo_insumos, insumos.fecha_vencimiento, servicio.fecha_servicio, 
servicio.hora_servicio, medicos.motivo_consulta, persona.nombre, persona.apellido, empleado.cargo, empleado.profesion
from insumos 
left join servicio on insumos.id_servicio=servicio.id_servicio
inner join medicos on medicos.id_servicio=servicio.id_servicio
inner join empleado on empleado.id_empleado=medicos.id_empleado
right join persona on empleado.id_persona=persona.id_persona
where empleado.id_persona=persona.id_persona
order by servicio.fecha_servicio;

--G. VISTAS PARA EL NEGOCIO

/* VISTA PARA CONSULTAR LOS PROPIETARIOS Y EL TIPO DE SERVICIO QUE SOLICITA*/
CREATE VIEW LISTADO_CLIENTES_SERVICIOS
AS
SELECT	dbo.persona.nombre+' '+ dbo.persona.apellido AS PROPIETARIO, dbo.mascota.especie, dbo.mascota.nombre AS NOMBRE_MASCOTA, 
		dbo.mascota.tipo_mascota, dbo.ficha_atencion.servicio_solicitado
FROM            dbo.clinica INNER JOIN
                         dbo.propietario ON dbo.clinica.id_clinica = dbo.propietario.id_clinica INNER JOIN
                         dbo.mascota ON dbo.propietario.id_propietario = dbo.mascota.id_propietario INNER JOIN
                         dbo.persona ON dbo.propietario.id_persona = dbo.persona.id_persona INNER JOIN
                         dbo.servicio ON dbo.clinica.id_clinica = dbo.servicio.id_clinica INNER JOIN
                         dbo.ficha_atencion ON dbo.servicio.id_servicio = dbo.ficha_atencion.id_servicio

SELECT * FROM LISTADO_CLIENTES_SERVICIOS




/* VISTA PARA CONSULTAR LOS EXAMENES QUE ORDENAN LOS VETERINARIOS*/
--DROP VIEW LISTADO_PROFESIONAL_LAB
--ALTER VIEW LISTADO_PROFESIONAL_LAB

CREATE VIEW LISTADO_PROFESIONAL_LAB
AS
SELECT	dbo.persona.nombre+' '+dbo.persona.apellido AS NOMBRE_EMPLEADO, dbo.empleado.cargo, dbo.empleado.profesion, 
		dbo.laboratorio.resultados AS EXAMEN_LAB
FROM            dbo.empleado INNER JOIN
                         dbo.persona ON dbo.empleado.id_persona = dbo.persona.id_persona INNER JOIN
                         dbo.medicos ON dbo.empleado.id_empleado = dbo.medicos.id_empleado INNER JOIN
                         dbo.laboratorio ON dbo.medicos.id_medicos = dbo.laboratorio.id_medicos

SELECT * FROM LISTADO_PROFESIONAL_LAB


/* VISTA PARA MOSTRAR EL PROVEEDOR Y EL TIPO DE PRODUCTO QUE VENDE*/
CREATE VIEW LISTADO_PROVEEDORES
AS
SELECT nombre_proveedor, nit, tipo_productos
FROM proveedor;

SELECT * FROM LISTADO_PROVEEDORES

-- H. PROCEDIMIENTO DE ALMACENADO PARA EL CRUD



/*Procedimiento almacenado para crear un nuevo mantenimiento*/

CREATE PROCEDURE pa_CrearPersona
(
    @IdPersona INT,
    @Nombre NVARCHAR(50),
    @Apellido NVARCHAR(50),
    @Cedula NVARCHAR(15),
    @Telefono NVARCHAR(15),
    @Direccion NVARCHAR(50) = NULL
)
AS 
INSERT INTO Persona(id_persona, nombre, apellido, cedula, direccion, telefono)
VALUES(@IdPersona, @Nombre, @Apellido, @Cedula, @Direccion, @Telefono)
GO

EXEC pa_CrearPersona 82, 'Juan', 'Jaramillo', '123123123','3103001030'

SELECT *FROM PERSONA;


/*Procedimiento almacenado para actualizar*/

CREATE PROCEDURE pa_ActualizarPersona
(
    @IdPersona INT,
    @Nombre NVARCHAR(50),
    @Apellido NVARCHAR(50),
    @Cedula NVARCHAR(15),
    @Telefono NVARCHAR(15),
    @Direccion NVARCHAR(50) = NULL
)
AS 
UPDATE Persona SET nombre = @Nombre, apellido = @Apellido, cedula = @Cedula, direccion = @Direccion, telefono = @Telefono
WHERE id_persona = @IdPersona
GO

EXEC pa_ActualizarPersona 82, 'Sebastian', 'Jaramillo', '123123123', '3103001030', 'CARRERA 25BB';

SELECT *FROM PERSONA;


/*Procedimiento almacenado para eliminar*/

CREATE PROCEDURE pa_EliminarPersona
(
    @IdPersona INT
)
AS 
DELETE FROM Persona
WHERE id_persona = @IdPersona
GO

EXEC pa_EliminarPersona 82;

SELECT *FROM PERSONA;

/*Procedimiento almacenado para seleccionar a una persona por ID */

CREATE PROCEDURE pa_SeleccionarPersonaPorID
(
    @IdPersona INT
)
AS 
SELECT * FROM Persona
WHERE id_persona = @IdPersona
GO

EXEC pa_SeleccionarPersonaPorID 50; -- AQUI CAMBIAMOS EL NUMERO DEL ID PARA SELECCIONAR A UNA PERSONA, EN ESTE CASO ESTANMOS SELECCIONANDO A LA PERSONA CON ID 50


--I. TRIGGER


/*TRIGGER PARA ELIMINAR*/

--DROP TRIGGER ELIMINAR_EMPLEADO
CREATE TRIGGER ELIMINAR_EMPLEADO
ON empleado FOR DELETE AS 
BEGIN
    DECLARE @IdPersona AS INT

    SET @IdPersona = (SELECT id_persona FROM DELETED)

    DELETE FROM Persona WHERE id_persona = @Idpersona
END

SELECT *FROM sys.triggers
SELECT *FROM empleado

DELETE FROM empleado WHERE id_empleado = 1


--DROP TRIGGER MODIFICARPERSONA
--ALTER TRIGGER MODIFICARPERSONA
CREATE TRIGGER MODIFICARPERSONA
ON persona AFTER UPDATE
AS
BEGIN
DECLARE @IDCLIENTE INT
SELECT @IDCLIENTE = persona.id_persona
FROM persona
INNER JOIN inserted -- inserted  para crear una tabla de tipo temporal
ON persona.id_persona = inserted.id_persona;
UPDATE persona SET DIRECCION = 'NULL'
WHERE id_persona = @IDCLIENTE
END
GO

UPDATE Persona SET apellido = 'SUAREZ'
WHERE id_persona = 1

SELECT *FROM sys.triggers
SELECT *FROM persona

DISABLE TRIGGER MODIFICARPERSONA ON Persona; -- PARA DESHABILITAR UN TRIGGER
ENABLE TRIGGER MODIFICARPERSONA ON Persona; -- PARA ACTIVAR UN TRIGGER













 
 




