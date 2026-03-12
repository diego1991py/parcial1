Create DATABASE registro_bibliografico

USE registro_bibliografico;

CREATE TABLE Editorial(
id_editorial INT IDENTITY PRIMARY KEY NOT NULL,
nombre VARCHAR(100),
ubicacion VARCHAR(100)
);

CREATE TABLE Publicacion(
    id_publicacion INT IDENTITY PRIMARY KEY NOT NULL,
    titulo VARCHAR(200),
    tipo VARCHAR(50),
    anio INT,
    id_editorial INT,
    CONSTRAINT FK_id_editorial FOREIGN KEY (id_editorial)
    REFERENCES Editorial(id_editorial)
);

CREATE TABLE Volumen(
    id_volumen INT IDENTITY PRIMARY KEY NOT NULL,
    numero INT,
    id_publicacion INT,
    CONSTRAINT FK_id_publicacion FOREIGN KEY (id_publicacion)
    REFERENCES Publicacion(id_publicacion)
);

CREATE TABLE Autor(
    id_autor INT IDENTITY PRIMARY KEY NOT NULL,
    nombre VARCHAR(100),
    tipo_autor VARCHAR(50),
);

CREATE TABLE Publicacion_Autor(
    id_autor INT
        CONSTRAINT FK_id_autor FOREIGN KEY (id_autor)
        REFERENCES Autor(id_autor),

    id_publicacion INT
        CONSTRAINT FK_publicacion FOREIGN KEY (id_publicacion)
        REFERENCES Publicacion(id_publicacion)
);

CREATE TABLE Descriptor(
id_descriptor INT IDENTITY PRIMARY KEY NOT NULL,
nombre VARCHAR(100)
);

CREATE TABLE Publicacion_Descriptor(
id_publicacion INT
    CONSTRAINT FKpublicacion FOREIGN KEY (id_publicacion)
    REFERENCES Publicacion(id_publicacion),

id_descriptor INT
    CONSTRAINT FK_id_descriptor FOREIGN KEY (id_descriptor)
    REFERENCES Descriptor(id_descriptor),
);
