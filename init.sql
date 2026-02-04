-- Tablas independientes
CREATE TABLE Pais (
    paisId SERIAL PRIMARY KEY,
    nombrePais VARCHAR(100) NOT NULL
);

CREATE TABLE Idioma (
    idiomaId SERIAL PRIMARY KEY,
    codigoIdioma VARCHAR(10) NOT NULL,
    nombreIdioma VARCHAR(50) NOT NULL
);

CREATE TABLE Genero (
    generoId SERIAL PRIMARY KEY,
    nombreGenero VARCHAR(50) NOT NULL
);

-- Tablas principales
CREATE TABLE Usuario (
    usuarioId SERIAL PRIMARY KEY,
    nombreUsuario VARCHAR(50) NOT NULL,
    correoElectronico VARCHAR(100) UNIQUE NOT NULL,
    contraseña VARCHAR(255) NOT NULL,
    esPremium BOOLEAN DEFAULT FALSE,
    fechaRegistro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    paisId INT REFERENCES Pais(paisId)
);

CREATE TABLE Anime (
    animeId SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    sinopsis TEXT,
    calificacion DECIMAL(3, 1) -- Ej: 8.5
);

-- Tablas dependientes de Anime
CREATE TABLE Temporada (
    temporadaId SERIAL PRIMARY KEY,
    animeId INT REFERENCES Anime(animeId) ON DELETE CASCADE,
    numeroTemporada INT NOT NULL,
    temporadaLanzamiento VARCHAR(20),
    añoLanzamiento INT
);

CREATE TABLE Episodio (
    episodioId SERIAL PRIMARY KEY,
    temporadaId INT REFERENCES Temporada(temporadaId) ON DELETE CASCADE,
    numeroEpisodio INT NOT NULL,
    titulo VARCHAR(150),
    duracionEnSegundos INT,
    fechaLanzamiento DATE
);

CREATE TABLE GeneroAnime (
    animeId INT REFERENCES Anime(animeId) ON DELETE CASCADE,
    generoId INT REFERENCES Genero(generoId) ON DELETE CASCADE,
    PRIMARY KEY (animeId, generoId)
);

-- Tablas de relación
CREATE TABLE Watchlist (
    usuarioId INT REFERENCES Usuario(usuarioId) ON DELETE CASCADE,
    animeId INT REFERENCES Anime(animeId) ON DELETE CASCADE,
    fechaAgregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (usuarioId, animeId)
);

CREATE TABLE Historial (
    usuarioId INT REFERENCES Usuario(usuarioId) ON DELETE CASCADE,
    episodioId INT REFERENCES Episodio(episodioId) ON DELETE CASCADE,
    episodioYaVisto BOOLEAN DEFAULT FALSE,
    ultimaFechaVisto TIMESTAMP,
    progresoEnSegundos INT,
    PRIMARY KEY (usuarioId, episodioId)
);

CREATE TABLE Reseña (
    reviewId SERIAL PRIMARY KEY,
    usuarioId INT REFERENCES Usuario(usuarioId) ON DELETE CASCADE,
    animeId INT REFERENCES Anime(animeId) ON DELETE CASCADE,
    calificacion DECIMAL(2, 1) CHECK (calificacion BETWEEN 0 AND 10),
    textoReseña TEXT,
    fechaReseña TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Pago (
    pagoId SERIAL PRIMARY KEY,
    usuarioId INT REFERENCES Usuario(usuarioId),
    monto DECIMAL(10, 2) NOT NULL,
    metodoPago VARCHAR(50),
    fechaPago TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Recomendaciones (
    usuarioId INT REFERENCES Usuario(usuarioId) ON DELETE CASCADE,
    animeId INT REFERENCES Anime(animeId) ON DELETE CASCADE,
    porcentajeRecomendacion DECIMAL(5, 2),
    PRIMARY KEY (usuarioId, animeId)
);

-- Tablas de Recursos 
CREATE TABLE Subtítulo (
    subtituloId SERIAL PRIMARY KEY,
    idiomaId INT REFERENCES Idioma(idiomaId),
    episodioId INT REFERENCES Episodio(episodioId) ON DELETE CASCADE,
    urlSubtitulo VARCHAR(255)
);

CREATE TABLE Doblaje (
    doblajeId SERIAL PRIMARY KEY,
    idiomaId INT REFERENCES Idioma(idiomaId),
    episodioId INT REFERENCES Episodio(episodioId) ON DELETE CASCADE,
    urlSubtitulo VARCHAR(255) -- Nota: En tu modelo dice urlSubtitulo, aunque debería ser urlAudio. Lo dejé igual.
);

CREATE TABLE PreferenciasUsuario (
    usuarioId INT PRIMARY KEY REFERENCES Usuario(usuarioId) ON DELETE CASCADE,
    idiomaAudioId INT REFERENCES Idioma(idiomaId),
    idiomaSubtitulosId INT REFERENCES Idioma(idiomaId),
    calidadReproduccion VARCHAR(20), -- Ej: '1080p', '4k'
    otrasPreferencias TEXT
);