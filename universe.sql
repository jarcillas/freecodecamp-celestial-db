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
    name character varying(30) NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroids_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroids_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroids_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    distance_from_earth numeric,
    number_of_stars integer,
    number_of_nearby_galaxies integer,
    description text NOT NULL,
    has_life boolean,
    supports_human_life boolean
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
    name character varying(30) NOT NULL,
    distance_from_planet numeric,
    planet_id integer,
    description text NOT NULL,
    diameter numeric,
    number_of_craters integer,
    number_of_manned_expeditions integer,
    has_life boolean,
    supports_human_life boolean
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
    name character varying(30) NOT NULL,
    star_id integer,
    description text NOT NULL,
    diameter numeric,
    distance_from_star numeric,
    number_of_moons integer,
    number_of_rings integer,
    has_life boolean,
    supports_human_life boolean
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
    name character varying(30) NOT NULL,
    diameter numeric,
    galaxy_id integer,
    description text NOT NULL,
    number_of_planets integer,
    number_of_nearby_stars integer,
    is_dying boolean,
    is_dwarf boolean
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

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroids_asteroid_id_seq'::regclass);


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

INSERT INTO public.asteroid VALUES (1, 'B1', 'Spherical asteroid');
INSERT INTO public.asteroid VALUES (2, 'D44', 'Biggg asteroid');
INSERT INTO public.asteroid VALUES (3, 'B2', 'Spherical and huge');
INSERT INTO public.asteroid VALUES (4, 'EE-41', 'Big asteroid');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 244, 4, 2, 'Big galaxy', false, false);
INSERT INTO public.galaxy VALUES (2, 'Pico 2', 12444, 122, 1, 'Small galaxy far away from Milky Way', false, false);
INSERT INTO public.galaxy VALUES (4, 'Pico 1', 12.234, 55, 1, 'Big scary galaxy', false, false);
INSERT INTO public.galaxy VALUES (5, 'Alpha-e', 12.4, 5002, 2, 'Medium-sized galaxy', true, false);
INSERT INTO public.galaxy VALUES (6, 'Alpha-f', 343.33, 488, 3, 'Really nice galaxy for vacations', false, false);
INSERT INTO public.galaxy VALUES (7, 'Gamma', 22.34, 444, 0, 'Big strong galaxy', false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'M1', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (2, 'M2', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (3, 'M3', 3.1, 2, 'nice lol', 244, 6, 0, false, false);
INSERT INTO public.moon VALUES (4, 'M4', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (5, 'M5', 22.1, 3, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (6, 'M6', 22.1, 3, 'nice ya', 44, 4, 0, false, false);
INSERT INTO public.moon VALUES (7, 'M7', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (8, 'M8', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (9, 'M9', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (10, 'M0', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (11, 'M11', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (12, 'M12', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (13, 'M13', 3.1, 2, 'nice lol', 244, 6, 0, false, false);
INSERT INTO public.moon VALUES (14, 'M14', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (15, 'M15', 22.1, 3, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (16, 'M16', 22.1, 3, 'nice ya', 44, 4, 0, false, false);
INSERT INTO public.moon VALUES (17, 'M17', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (18, 'M18', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (19, 'M19', 22.1, 1, 'nice', 44, 4, 0, true, true);
INSERT INTO public.moon VALUES (20, 'M10', 22.1, 1, 'nice', 44, 4, 0, true, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Hercules', 1, 'aaa', 55, 123.5, 4, 0, true, false);
INSERT INTO public.planet VALUES (2, 'Hera', 2, 'girly pop', 44.4, 11, 0, 0, false, false);
INSERT INTO public.planet VALUES (3, 'Arabus', 2, 'kazuha', 422.33, 155, 3, 14, false, true);
INSERT INTO public.planet VALUES (4, 'Kazuha', 1, 'cutie', 944, 110.4, 0, 0, false, false);
INSERT INTO public.planet VALUES (5, 'Ares', 3, 'aa', 55, 123.5, 4, 0, true, false);
INSERT INTO public.planet VALUES (6, 'Nike', 4, 'girly pop', 44.4, 11, 0, 1, false, false);
INSERT INTO public.planet VALUES (7, 'Cheetor', 5, 'chaewon', 422.33, 155, 3, 14, false, true);
INSERT INTO public.planet VALUES (8, 'Puppan', 5, 'cutie', 944, 110.4, 0, 0, false, false);
INSERT INTO public.planet VALUES (9, 'Ursula', 3, 'aasdffsdf', 55, 13.5, 4, 0, true, false);
INSERT INTO public.planet VALUES (10, 'Mighty', 2, 'girly pop', 44.4, 11, 0, 1, false, false);
INSERT INTO public.planet VALUES (11, 'Logan', 5, 'chaewon', 422.33, 155, 3, 14, false, true);
INSERT INTO public.planet VALUES (12, 'Kkura', 6, 'sugoi', 944, 110.4, 0, 0, false, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 5443.2, 1, 'Very similar to the Sun', 1, 1, true, false);
INSERT INTO public.star VALUES (2, 'Sola', 543.2, 2, 'Very similar to the Sun', 1, 1, false, false);
INSERT INTO public.star VALUES (3, 'Sagra', 543.2, 1, 'Very similar to the Sun', 1, 1, false, true);
INSERT INTO public.star VALUES (4, 'Sagrado', 443.2, 2, 'Very close in size to the Sun', 3, 1, false, false);
INSERT INTO public.star VALUES (5, 'Protesto', 6767, 4, 'nice actually won', 6, 7, false, false);
INSERT INTO public.star VALUES (6, 'Quantum', 54939, 5, 'really cool', 5, 3, false, false);


--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroids_asteroid_id_seq', 4, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroids_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroids_name_key UNIQUE (name);


--
-- Name: asteroid asteroids_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroids_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon uq_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT uq_moon_name UNIQUE (name);


--
-- Name: galaxy uq_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT uq_name UNIQUE (name);


--
-- Name: planet uq_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT uq_planet_name UNIQUE (name);


--
-- Name: star uq_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT uq_star_name UNIQUE (name);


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

