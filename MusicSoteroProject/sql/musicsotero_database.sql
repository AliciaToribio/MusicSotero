-- ============================================================
-- MusicSotero - Script de creación de Base de Datos
-- Motor: MariaDB / MySQL
-- Ejecutar en MySQL Workbench conectado como root (pass: 123456)
-- ============================================================

-- 1. Crear la base de datos
DROP DATABASE IF EXISTS musicsotero;
CREATE DATABASE musicsotero
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_general_ci;

USE musicsotero;

-- ============================================================
-- 2. Tabla: artista
-- Clase Java: org.example.model.Artista
-- Atributos: id, nombre, biografia, oyentesMensuales
-- ============================================================
CREATE TABLE artista (
    id              VARCHAR(50)     NOT NULL,
    nombre          VARCHAR(150)    NOT NULL,
    biografia       TEXT,
    oyentes_mensuales INT           DEFAULT 0,
    PRIMARY KEY (id)
) ENGINE=InnoDB;

-- ============================================================
-- 3. Tabla: album
-- Clase Java: referenciada por Cancion y Artista (AlbumDAO)
-- Atributos inferidos: id, titulo, anio_lanzamiento, artista_id
-- ============================================================
CREATE TABLE album (
    id              VARCHAR(50)     NOT NULL,
    titulo          VARCHAR(200)    NOT NULL,
    anio_lanzamiento INT,
    artista_id      VARCHAR(50),
    PRIMARY KEY (id),
    CONSTRAINT fk_album_artista
        FOREIGN KEY (artista_id) REFERENCES artista(id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- ============================================================
-- 4. Tabla: cancion
-- Clase Java: org.example.model.Cancion
-- Atributos: id, titulo, duracionSegundos, artista, album, reproducciones
-- ============================================================
CREATE TABLE cancion (
    id                  VARCHAR(50)     NOT NULL,
    titulo              VARCHAR(200)    NOT NULL,
    duracion_segundos   INT             DEFAULT 0,
    artista_id          VARCHAR(50),
    album_id            VARCHAR(50),
    reproducciones      INT             DEFAULT 0,
    PRIMARY KEY (id),
    CONSTRAINT fk_cancion_artista
        FOREIGN KEY (artista_id) REFERENCES artista(id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT fk_cancion_album
        FOREIGN KEY (album_id) REFERENCES album(id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- ============================================================
-- 5. Tabla: usuario
-- Clase Java: org.example.model.Usuario
-- Atributos: id, nombreUsuario, email, contrasena
-- ============================================================
CREATE TABLE usuario (
    id              VARCHAR(50)     NOT NULL,
    nombre_usuario  VARCHAR(100)    NOT NULL,
    email           VARCHAR(200)    NOT NULL,
    contrasena      VARCHAR(255)    NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_usuario_email (email),
    UNIQUE KEY uk_usuario_nombre (nombre_usuario)
) ENGINE=InnoDB;

-- ============================================================
-- 6. Tabla: playlist
-- Clase Java: org.example.model.Playlist
-- Atributos: id, nombre, descripcion, creador (Usuario), esPublica
-- ============================================================
CREATE TABLE playlist (
    id              VARCHAR(50)     NOT NULL,
    nombre          VARCHAR(200)    NOT NULL,
    descripcion     TEXT,
    creador_id      VARCHAR(50),
    es_publica      TINYINT(1)      DEFAULT 1,
    PRIMARY KEY (id),
    CONSTRAINT fk_playlist_creador
        FOREIGN KEY (creador_id) REFERENCES usuario(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================================
-- 7. Tabla intermedia: playlist_cancion  (relación N:M)
-- Playlist.canciones -> List<Cancion>
-- ============================================================
CREATE TABLE playlist_cancion (
    playlist_id     VARCHAR(50)     NOT NULL,
    cancion_id      VARCHAR(50)     NOT NULL,
    posicion        INT             DEFAULT 0,
    PRIMARY KEY (playlist_id, cancion_id),
    CONSTRAINT fk_pc_playlist
        FOREIGN KEY (playlist_id) REFERENCES playlist(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_pc_cancion
        FOREIGN KEY (cancion_id) REFERENCES cancion(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================================
-- 8. Tabla intermedia: usuario_cancion_favorita  (relación N:M)
-- Usuario.cancionesFavoritas -> List<Cancion>
-- ============================================================
CREATE TABLE usuario_cancion_favorita (
    usuario_id      VARCHAR(50)     NOT NULL,
    cancion_id      VARCHAR(50)     NOT NULL,
    fecha_agregada  DATETIME        DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (usuario_id, cancion_id),
    CONSTRAINT fk_ucf_usuario
        FOREIGN KEY (usuario_id) REFERENCES usuario(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_ucf_cancion
        FOREIGN KEY (cancion_id) REFERENCES cancion(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- ============================================================
-- 9. Índices adicionales para mejorar rendimiento
-- ============================================================
CREATE INDEX idx_cancion_artista ON cancion(artista_id);
CREATE INDEX idx_cancion_album   ON cancion(album_id);
CREATE INDEX idx_album_artista   ON album(artista_id);
CREATE INDEX idx_playlist_creador ON playlist(creador_id);

-- ============================================================
-- 10. Verificación: mostrar todas las tablas creadas
-- ============================================================
SHOW TABLES;
