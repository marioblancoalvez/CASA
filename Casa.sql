CREATE DATABASE casa;
Use casa;

CREATE TABLE personas (
	id_personas TINYINT PRIMARY KEY,
	nombre_usuario VARCHAR(70) NOT NULL
);


CREATE TABLE tareas (
	id_tareas TINYINT PRIMARY KEY,
	nombre_tareas VARCHAR(80) NOT NULL
);



CREATE TABLE lista_compra (
	cantidad TINYINT PRIMARY KEY,
	producto VARCHAR(60) NOT NULL
	
);



CREATE TABLE reparto (
	fecha DATE NOT NULL,
	id_tareas TINYINT NOT NULL,
	id_personas TINYINT NOT NULL,
	PRIMARY KEY (fecha, id_personas),
	CONSTRAINT uq_fecha_tarea (fecha, id_tareas),
	CONSTRAINT fk_reparto_tarea FOREIGN KEY (id_tarea) REFERENCES tareas (id_tarea),
	CONSTRAINT fk_reparto_persona FOREIGN KEY (id_persona) REFERENCES personas (id_persona)
);



INSERT INTO tareas (id_tareas, nombre_tareas) VALUES
(1, 'Fregar los platos'),
(2, 'Sacar la basura'),
(3, 'Barrer y fregar el suelo'),
(4, 'Limpiar el baño'),
(5, 'Aspirar el salón'),
(6, 'Limpiar la nevera');


INSERT INTO personas (id_personas, nombre_usuario) VALUES
(1, 'Vicente'),
(2, 'Marcos'),
(3, 'Paula'),
(4, 'Mario');

INSERT INTO lista_compra (producto, cantidad) VALUES
('Leche entera (bricks)', 6),
('Papel higiénico (rollos)', 12),
('Bolsas de basura', 1),
('Lavavajillas', 2),
('Pan de molde', 2),
('Detergente ropa', 1);

INSERT INTO reparto (fecha, id_tareas, id_personas) VALUES
('2026-11-23', 1, 1), -- Vicente: Fregar los platos
('2026-11-23', 2, 2), -- Marcos: Sacar la basura
('2026-11-23', 3, 3), -- Paula: Barrer y fregar el suelo

('2026-11-24', 1, 2), -- Marcos: Fregar los platos
('2026-11-24', 2, 3), -- Paula: Sacar la basura
('2026-11-24', 3, 4), -- Mario: Barrer y fregar el suelo

('2026-11-25', 1, 3), -- Paula: Fregar los platos
('2026-11-25', 2, 4), -- Mario: Sacar la basura
('2026-11-25', 3, 1), -- Vicente: Barrer y fregar el suelo

('2026-11-26', 1, 4), -- Mario: Fregar los platos
('2026-11-26', 2, 1), -- Vicente: Sacar la basura
('2026-11-26', 3, 2); -- Marcos: Barrer y fregar el suelo


-- Reparto de tareas del día actual, añadimos la columna ‘nombre de tarea’ a la consulta anterior
SELECT reparto.id_personas, nombre_usuario, id_personas
FROM reparto INNER JOIN tareas 
            ON reparto.id_tareas=tareas.id_tareas
WHERE fecha=CURRENT_DATE(); 

