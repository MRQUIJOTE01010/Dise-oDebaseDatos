-- Creación de tablas
-- En este ejercicio se utilizan entidades, atributos, claves primarias y claves foráneas.

-- Tabla CLASE
CREATE TABLE IF NOT EXISTS CLASE (
    clase_id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_clase TEXT NOT NULL,
    dia_semana TEXT NOT NULL,
    horario TEXT NOT NULL
);

-- Tabla MIEMBRO
CREATE TABLE IF NOT EXISTS MIEMBRO (
    cedula TEXT PRIMARY KEY,
    nombre_completo TEXT NOT NULL,
    telefono TEXT NOT NULL
);

-- Tabla INSCRIPCION (Relaciona miembros con clases)
CREATE TABLE IF NOT EXISTS INSCRIPCION (
    inscripcion_id INTEGER PRIMARY KEY AUTOINCREMENT,
    cedula TEXT NOT NULL,
    clase_id INTEGER NOT NULL,
    
    FOREIGN KEY (cedula) REFERENCES MIEMBRO(cedula),
    FOREIGN KEY (clase_id) REFERENCES CLASE(clase_id)
);

-- Insertar datos en CLASE
INSERT INTO CLASE (nombre_clase, dia_semana, horario) VALUES
('Yoga', 'Miercoles', '5pm-7pm'),
('Spinning', 'Jueves', '4pm-6pm'),
('Zumba', 'Viernes', '8am-10am'),
('Boxeo', 'Viernes', '6pm-7pm'),
('Clases de Fuerza y Tonificación', 'Sabado', '8am-12pm');

-- Insertar datos en MIEMBRO
INSERT INTO MIEMBRO (cedula, nombre_completo, telefono) VALUES
('0234520069','Michael Valdemar','8093250099'),
('0234850082','Bladimir Aquino','8094563215'),
('4062568052','Elizabeth Vasquez','8298462653'),
('4060235045','Maria Pimentel','8492568575'),
('0234582011','Ana Esther Peralta','8095629686');

-- Insertar datos en INSCRIPCION
INSERT INTO INSCRIPCION (cedula, clase_id) VALUES
('0234520069',1),
('0234850082',2),
('4062568052',3),
('4060235045',4),
('0234582011',5);

-- Consulta de tablas relacionadas
SELECT 
    MIEMBRO.nombre_completo,
    CLASE.nombre_clase,
    CLASE.dia_semana,
    CLASE.horario
FROM MIEMBRO
INNER JOIN INSCRIPCION 
    ON MIEMBRO.cedula = INSCRIPCION.cedula
INNER JOIN CLASE 
    ON INSCRIPCION.clase_id = CLASE.clase_id;

