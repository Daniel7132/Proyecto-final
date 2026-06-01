CREATE TABLE Patrocinador (
    id INT,
    nombre VARCHAR(100),
    tipo VARCHAR(50),
    sector VARCHAR(50),

    CONSTRAINT pk_patrocinador PRIMARY KEY (id)
);
CREATE TABLE Concierto (
    id INT,
    nombre VARCHAR(100),
    aforo INT,
    fecha DATE,

    CONSTRAINT pk_concierto PRIMARY KEY (id),
    CONSTRAINT ck_aforo CHECK (aforo > 0)
);
CREATE TABLE Poseer (
    concierto INT,
    patrocinador INT,

    CONSTRAINT pk_poseer PRIMARY KEY (concierto, patrocinador),
    CONSTRAINT fk_poseer_concierto FOREIGN KEY (concierto)
        REFERENCES Concierto(id),
    CONSTRAINT fk_poseer_patrocinador FOREIGN KEY (patrocinador)
        REFERENCES Patrocinador(id)
);
CREATE TABLE Musico (
    dni VARCHAR(9),
    nombre VARCHAR(100),
    telefono VARCHAR(15),

    CONSTRAINT pk_musico PRIMARY KEY (dni)
);
CREATE TABLE Participar (
    musico VARCHAR(9),
    concierto INT,
    fecha DATE,
    hora TIME,

    CONSTRAINT pk_participar PRIMARY KEY (musico, concierto),
    CONSTRAINT fk_participar_musico FOREIGN KEY (musico)
        REFERENCES Musico(dni),
    CONSTRAINT fk_participar_concierto FOREIGN KEY (concierto)
        REFERENCES Concierto(id)
);
CREATE TABLE Sociedad (
    codigo INT,
    nombre VARCHAR(100),
    n_musicos INT,
    dni VARCHAR(9),

    CONSTRAINT pk_sociedad PRIMARY KEY (codigo),
    CONSTRAINT fk_sociedad_musico FOREIGN KEY (dni)
        REFERENCES Musico(dni),
    CONSTRAINT ck_n_musicos CHECK (n_musicos >= 0)
);
CREATE TABLE Organizar (
    concierto INT,
    sociedad INT,
    fecha DATE,
    publico INT,
    lugar VARCHAR(100),

    CONSTRAINT pk_organizar PRIMARY KEY (concierto, sociedad),
    CONSTRAINT fk_organizar_concierto FOREIGN KEY (concierto)
        REFERENCES Concierto(id),
    CONSTRAINT fk_organizar_sociedad FOREIGN KEY (sociedad)
        REFERENCES Sociedad(codigo)
);
CREATE TABLE Ensayo (
    cod INT,
    fecha DATE,
    parcial BOOLEAN,

    CONSTRAINT pk_ensayo PRIMARY KEY (cod)
);
CREATE TABLE Agrupacion (
    id INT,
    tipo VARCHAR(50),
    nombre VARCHAR(100),
    cod INT,

    CONSTRAINT pk_agrupacion PRIMARY KEY (id),
    CONSTRAINT fk_agrupacion_ensayo FOREIGN KEY (cod)
        REFERENCES Ensayo(cod)
);
CREATE TABLE Tener (
    sociedad INT,
    agrupacion INT,

    CONSTRAINT pk_tener PRIMARY KEY (sociedad),
    CONSTRAINT uq_tener_agrupacion UNIQUE (agrupacion),
    CONSTRAINT fk_tener_sociedad FOREIGN KEY (sociedad)
        REFERENCES Sociedad(codigo),
    CONSTRAINT fk_tener_agrupacion FOREIGN KEY (agrupacion)
        REFERENCES Agrupacion(id)
);
CREATE TABLE Instrumento (
    id INT,
    forma VARCHAR(50),

    CONSTRAINT pk_instrumento PRIMARY KEY (id)
);
CREATE TABLE Tocar (
    instrumento INT,
    musico VARCHAR(9),

    CONSTRAINT pk_tocar PRIMARY KEY (instrumento, musico),
    CONSTRAINT fk_tocar_instrumento FOREIGN KEY (instrumento)
        REFERENCES Instrumento(id),
    CONSTRAINT fk_tocar_musico FOREIGN KEY (musico)
        REFERENCES Musico(dni)
);
CREATE TABLE Fabricante (
    id INT,
    nombre VARCHAR(100),
    pais_origen VARCHAR(100),

    CONSTRAINT pk_fabricante PRIMARY KEY (id)
);
CREATE TABLE Vender (
    fabricante INT,
    instrumento INT NOT NULL,
    musico VARCHAR(9),

    CONSTRAINT pk_vender PRIMARY KEY (fabricante, musico),
    CONSTRAINT fk_vender_fabricante FOREIGN KEY (fabricante)
        REFERENCES Fabricante(id),
    CONSTRAINT fk_vender_instrumento FOREIGN KEY (instrumento)
        REFERENCES Instrumento(id),
    CONSTRAINT fk_vender_musico FOREIGN KEY (musico)
        REFERENCES Musico(dni)
);
CREATE TABLE Percusion (
    id INT,
    n_baquetas INT,

    CONSTRAINT pk_percusion PRIMARY KEY (id),
    CONSTRAINT fk_percusion_instrumento FOREIGN KEY (id)
        REFERENCES Instrumento(id)
);
CREATE TABLE Madera (
    id INT,
    n_canias INT,

    CONSTRAINT pk_madera PRIMARY KEY (id),
    CONSTRAINT fk_madera_instrumento FOREIGN KEY (id)
        REFERENCES Instrumento(id)
);
CREATE TABLE Metal (
    id INT,
    sordina BOOLEAN,

    CONSTRAINT pk_metal PRIMARY KEY (id),
    CONSTRAINT fk_metal_instrumento FOREIGN KEY (id)
        REFERENCES Instrumento(id)
);
CREATE TABLE Cuerda (
    id INT,
    n_cuerdas INT,

    CONSTRAINT pk_cuerda PRIMARY KEY (id),
    CONSTRAINT fk_cuerda_instrumento FOREIGN KEY (id)
        REFERENCES Instrumento(id)
);
CREATE TABLE Compositor (
    dni VARCHAR(9),
    nombre VARCHAR(100),
    periodo VARCHAR(50),
    nacionalidad VARCHAR(50),
    numcompositor2 VARCHAR(9),

    CONSTRAINT pk_compositor PRIMARY KEY (dni),
    CONSTRAINT fk_compositor_autor FOREIGN KEY (numcompositor2)
        REFERENCES Compositor(dni)
);
CREATE TABLE Obra (
    n_obra INT,
    arreglista VARCHAR(100),
    anyo INT,
    compositor VARCHAR(9) NOT NULL,

    CONSTRAINT pk_obra PRIMARY KEY (n_obra),
    CONSTRAINT fk_obra_compositor FOREIGN KEY (compositor)
        REFERENCES Compositor(dni)
);
CREATE TABLE Interpretar (
    concierto INT,
    musico VARCHAR(9),
    n_obra INT,

    CONSTRAINT pk_interpretar PRIMARY KEY (concierto, musico, n_obra),
    CONSTRAINT fk_interpretar_participar FOREIGN KEY (musico, concierto)
        REFERENCES Participar(musico, concierto),
    CONSTRAINT fk_interpretar_obra FOREIGN KEY (n_obra)
        REFERENCES Obra(n_obra)
);
CREATE TABLE Certamen (
    id INT,
    edicion INT,
    anyo INT,
    tipo VARCHAR(50),
    repertorio TEXT,

    CONSTRAINT pk_certamen PRIMARY KEY (id)
);
CREATE TABLE Registrar (
    compositor VARCHAR(9),
    certamen INT,
    lugar VARCHAR(100),
    tipo VARCHAR(50),

    CONSTRAINT pk_registrar PRIMARY KEY (compositor, certamen),
    CONSTRAINT fk_registrar_compositor FOREIGN KEY (compositor)
        REFERENCES Compositor(dni),
    CONSTRAINT fk_registrar_certamen FOREIGN KEY (certamen)
        REFERENCES Certamen(id)
);
