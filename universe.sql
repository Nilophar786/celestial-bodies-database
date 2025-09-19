-- Create the universe database
CREATE DATABASE universe;

\c universe;

-- Create galaxy table
CREATE TABLE galaxy (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    type VARCHAR(50) NOT NULL,
    description TEXT
);

-- Insert data into galaxy
INSERT INTO galaxy (name, type, description) VALUES
('Milky Way', 'Spiral', 'Our home galaxy'),
('Andromeda', 'Spiral', 'Nearest large galaxy'),
('Triangulum', 'Spiral', 'Small spiral galaxy'),
('Sombrero', 'Elliptical', 'Bright galaxy with a large central bulge'),
('Whirlpool', 'Spiral', 'Interacting grand-design spiral galaxy');

-- Create star table
CREATE TABLE star (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_id INTEGER NOT NULL REFERENCES galaxy(id),
    type VARCHAR(50) NOT NULL
);

-- Insert data into star
INSERT INTO star (name, galaxy_id, type) VALUES
('Sun', 1, 'G-type main-sequence'),
('Alpha Centauri A', 1, 'G-type main-sequence'),
('Betelgeuse', 1, 'Red supergiant'),
('Rigel', 1, 'Blue supergiant'),
('Sirius', 1, 'Main-sequence');

-- Create planet table
CREATE TABLE planet (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    star_id INTEGER NOT NULL REFERENCES star(id),
    type VARCHAR(50) NOT NULL
);

-- Insert data into planet
INSERT INTO planet (name, star_id, type) VALUES
('Earth', 1, 'Terrestrial'),
('Mars', 1, 'Terrestrial'),
('Jupiter', 1, 'Gas giant'),
('Proxima b', 2, 'Exoplanet'),
('Kepler-22b', 2, 'Exoplanet');

-- Create moon table
CREATE TABLE moon (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    planet_id INTEGER NOT NULL REFERENCES planet(id),
    radius_km INTEGER NOT NULL
);

-- Insert data into moon
INSERT INTO moon (name, planet_id, radius_km) VALUES
('Moon', 1, 1737),
('Phobos', 2, 11),
('Deimos', 2, 6),
('Europa', 3, 1560),
('Ganymede', 3, 2634);

-- Create nebula table
CREATE TABLE nebula (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_id INTEGER NOT NULL REFERENCES galaxy(id),
    type VARCHAR(50) NOT NULL
);

-- Insert data into nebula
INSERT INTO nebula (name, galaxy_id, type) VALUES
('Orion Nebula', 1, 'Diffuse'),
('Crab Nebula', 1, 'Supernova remnant'),
('Eagle Nebula', 1, 'Emission'),
('Ring Nebula', 1, 'Planetary'),
('Helix Nebula', 1, 'Planetary');
