CREATE TABLE pais (
    id_pais BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(40)
);

CREATE TABLE estado (
    id BIGSERIAL PRIMARY KEY,
    id_pais BIGINT,
    nombre VARCHAR(40),
    CONSTRAINT fk_estado_pais FOREIGN KEY (id_pais) REFERENCES pais(id_pais)
);

CREATE TABLE persona (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    edad INT,
    id_pais BIGINT,
    id_estado BIGINT,
    estado_p VARCHAR(50) DEFAULT 'E',

    CONSTRAINT fk_persona_pais 
        FOREIGN KEY (id_pais) REFERENCES pais(id_pais),

    CONSTRAINT fk_persona_estado 
        FOREIGN KEY (id_estado) REFERENCES estado(id)
);

INSERT INTO pais(nombre) VALUES ('Guatemala');
INSERT INTO estado(nombre, id_pais) VALUES ('Sacatepequez', 1);

select * from estado;