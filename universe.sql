--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer,
    description text,
    diameter_km integer,
    is_dangerous boolean
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    galaxy_types character varying(50),
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,2),
    is_spherical boolean,
    has_life boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,2),
    is_spherical boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    description text,
    planet_types character varying(50),
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,2),
    has_life boolean,
    is_spherical boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,2),
    is_spherical boolean
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 4, 'Asteroide más grande', 940, false);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 4, 'Asteroide brillante', 525, false);
INSERT INTO public.asteroid VALUES (3, 'Apophis', 3, 'Asteroide potencialmente peligroso', 370, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Vía Láctea', 'Nuestra galaxia', 'Espiral', 13600, 0.00, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andrómeda', 'Galaxia vecina', 'Espiral', 10000, 2.50, true, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Galaxia pequeña', 'Espiral', 12000, 3.00, true, false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Galaxia con forma de sombrero', 'Espiral', 13000, 29.30, true, false);
INSERT INTO public.galaxy VALUES (5, 'Remolino', 'Galaxia con brazos prominentes', 'Espiral', 11000, 23.00, true, false);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Galaxia con núcleo activo', 'Elíptica', 12000, 13.70, true, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3, 'Nuestra luna', 4500, 384400.00, true);
INSERT INTO public.moon VALUES (2, 'Fobos', 4, 'Luna de Marte', 4500, 78.00, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Luna de Marte', 4500, 78.00, false);
INSERT INTO public.moon VALUES (4, 'Ío', 5, 'Luna volcánica de Júpiter', 4500, 628.00, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Luna helada de Júpiter', 4500, 628.00, true);
INSERT INTO public.moon VALUES (6, 'Ganimedes', 5, 'Luna más grande de Júpiter', 4500, 628.00, true);
INSERT INTO public.moon VALUES (7, 'Calisto', 5, 'Luna de Júpiter', 4500, 628.00, true);
INSERT INTO public.moon VALUES (8, 'Titán', 6, 'Luna más grande de Saturno', 4500, 1275.00, true);
INSERT INTO public.moon VALUES (9, 'Rea', 6, 'Luna de Saturno', 4500, 1275.00, true);
INSERT INTO public.moon VALUES (10, 'Jápeto', 6, 'Luna de Saturno', 4500, 1275.00, true);
INSERT INTO public.moon VALUES (11, 'Dione', 6, 'Luna de Saturno', 4500, 1275.00, true);
INSERT INTO public.moon VALUES (12, 'Tetis', 6, 'Luna de Saturno', 4500, 1275.00, true);
INSERT INTO public.moon VALUES (13, 'Encélado', 6, 'Luna de Saturno', 4500, 1275.00, true);
INSERT INTO public.moon VALUES (14, 'Mimas', 6, 'Luna de Saturno', 4500, 1275.00, true);
INSERT INTO public.moon VALUES (15, 'Titania', 7, 'Luna de Urano', 4500, 2720.00, true);
INSERT INTO public.moon VALUES (16, 'Oberón', 7, 'Luna de Urano', 4500, 2720.00, true);
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, 'Luna de Urano', 4500, 2720.00, true);
INSERT INTO public.moon VALUES (18, 'Ariel', 7, 'Luna de Urano', 4500, 2720.00, true);
INSERT INTO public.moon VALUES (19, 'Tritón', 8, 'Luna de Neptuno', 4500, 4350.00, true);
INSERT INTO public.moon VALUES (20, 'Nereida', 8, 'Luna de Neptuno', 4500, 4350.00, false);
INSERT INTO public.moon VALUES (21, 'Caronte', 9, 'Luna de Plutón', 4500, 7500.00, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercurio', 1, 'Planeta más cercano al Sol', 'Terrestre', 4500, 77.00, false, true);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Planeta hermano de la Tierra', 'Terrestre', 4500, 41.00, false, true);
INSERT INTO public.planet VALUES (3, 'Tierra', 1, 'Nuestro planeta', 'Terrestre', 4500, 0.00, true, true);
INSERT INTO public.planet VALUES (4, 'Marte', 1, 'Planeta rojo', 'Terrestre', 4500, 78.00, false, true);
INSERT INTO public.planet VALUES (5, 'Júpiter', 1, 'Planeta más grande', 'Gaseoso', 4500, 628.00, false, true);
INSERT INTO public.planet VALUES (6, 'Saturno', 1, 'Planeta con anillos', 'Gaseoso', 4500, 1275.00, false, true);
INSERT INTO public.planet VALUES (7, 'Urano', 1, 'Planeta inclinado', 'Gaseoso', 4500, 2720.00, false, true);
INSERT INTO public.planet VALUES (8, 'Neptuno', 1, 'Planeta azul', 'Gaseoso', 4500, 4350.00, false, true);
INSERT INTO public.planet VALUES (9, 'Plutón', 1, 'Planeta enano', 'Enano', 4500, 7500.00, false, true);
INSERT INTO public.planet VALUES (10, 'Proxima b', 4, 'Exoplaneta', 'Terrestre', 5000, 4.20, false, true);
INSERT INTO public.planet VALUES (11, 'Kepler-22b', 2, 'Exoplaneta en zona habitable', 'Terrestre', 6000, 600.00, false, true);
INSERT INTO public.planet VALUES (12, 'Gliese 581g', 3, 'Super-Tierra', 'Terrestre', 7000, 20.00, false, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 1, 'Nuestra estrella', 4600, 0.00, true);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'Estrella más brillante', 200, 8.60, true);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'Supergigante roja', 10, 642.50, true);
INSERT INTO public.star VALUES (4, 'Alpha Centauri', 1, 'Sistema estelar cercano', 5500, 4.37, true);
INSERT INTO public.star VALUES (5, 'Estrella Polar', 1, 'Estrella del norte', 60, 323.00, true);
INSERT INTO public.star VALUES (6, 'Antares', 1, 'Corazón del Escorpión', 12, 550.00, true);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: asteroid asteroid_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

