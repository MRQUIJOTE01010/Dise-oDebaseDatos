-- Aqui creamos los que son las diferentes tablas, desarrollamos las entidades y atributos, mediante este ejercicio tambien 
-- Estuvimos utlizando las claves primarias y foraneas.

-- Para Crear tablas 
CREATE TABLE IF NOT EXISTS CLASE (
    clase_id INTEGER PRIMARY KEY,
    Nombre_clase TEXT NOT NULL,
    dia_semana TEXT NOT NULL,
    horario TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS INSCRIPCION(
    inscripcion_id INTEGER PRIMARY KEY,
    CEDULA INTEGER NOT NULL,
    CLASE_ID INTEGER NOT NULL,
    FOREIGN KEY (Cedula) REFERENCES MIEMBRO (clase_id),
    FOREIGN KEY (CLASE_ID) REFERENCES CLASE (clase_id)

);

CREATE Table IF NOT EXISTS MIEMBRO (
    Cedula TEXT NOT NULL,
    nombre_completo INTEGER NOT NULL,
    telefono INTEGER NOT NULL
  
);
--Aqui creamos las entidades y atributos, y luego creamos una lista colocando cada cosa en su lugar.
INSERT INTO
    CLASE (Nombre_clase, dia_semana,horario)
VALUES (
        'Yoga',
        'Miercoles',
        '5pm-7pm'
    ),
    (
        'Spinning',
        'Jueves',
        '4pm-6pm'
    ),
     
    (
        'Zumba',
        'Viernes',
        '8am-10am'
    ),
    (
        'Boxeo',
        'Viernes',
        '6pm-7pm'
    ),
    (
        'Clases de Fuerza y Tonificación',
        'Sabdo',
        '8am-12pm'
    );

INSERT INTO 
INSCRIPCION (Cedula, clase_id)

VALUES (
    '023-452-**69'
    ),
    (
    '023-485-**82'
     ),
    ('406-2568-**52'
    ),
    ('406-0235-**45'
    ),
    ('023-4582-**11'
    );

INSERT INTO 
MIEMBRO (Cedula, nombre_completo, telefono)

VALUES
 ('023-452-**69','Michael Valdemar', 809-325-0099),
 ('023-485-**82','Bladimir Aquino', 809-456-3215),
 ('406-2568-**52','Elizabhet Vasquez', 829-846-2653),
 ('406-0235-**45','Maria Pinmentel', 849-256-8575),
 ('023-4582-**11','Ana Esther Peralta',809-562-9686);

-- Aca es para la consulta de tabla relacionadas
SELECT 
    MIEMBRO.nombre_completo,
    CLASE.Nombre_clase,
    CLASE.dia_semana,
    CLASE.horario
FROM MIEMBRO
INNER JOIN INSCRIPCION 
    ON MIEMBRO.Cedula = INSCRIPCION.Cedula
INNER JOIN CLASE 
    ON INSCRIPCION.clase_id = CLASE.clase_id;
