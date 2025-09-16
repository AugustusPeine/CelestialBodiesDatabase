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
-- Name: discovery; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.discovery (
    discovery_id integer NOT NULL,
    name character varying NOT NULL,
    star_id integer,
    discoverer text,
    year_of_discovery integer NOT NULL,
    certainty_of_existence text NOT NULL
);


ALTER TABLE public.discovery OWNER TO freecodecamp;

--
-- Name: discovery_discovery_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.discovery_discovery_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.discovery_discovery_id_seq OWNER TO freecodecamp;

--
-- Name: discovery_discovery_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.discovery_discovery_id_seq OWNED BY public.discovery.discovery_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    galaxy_type text,
    distance_from_earth_in_light_years integer NOT NULL,
    has_life boolean NOT NULL,
    age_in_millions_of_years numeric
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
    name character varying NOT NULL,
    planet_id integer,
    distance_from_earth integer NOT NULL,
    description text,
    is_spherical boolean NOT NULL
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
    name character varying NOT NULL,
    star_id integer,
    has_life boolean NOT NULL,
    planet_types text,
    age_in_millions_of_years numeric NOT NULL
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
    name character varying NOT NULL,
    galaxy_id integer,
    width_in_hundredthousands_of_miles integer NOT NULL,
    description text,
    is_spherical boolean NOT NULL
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
-- Name: discovery discovery_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery ALTER COLUMN discovery_id SET DEFAULT nextval('public.discovery_discovery_id_seq'::regclass);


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
-- Data for Name: discovery; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.discovery VALUES (1, 'Lunar Landing', 1, 'NASA', 1969, 'true');
INSERT INTO public.discovery VALUES (2, 'Signs of Water', 2, 'Mars Reconnaissance Orbiter', 2015, 'true');
INSERT INTO public.discovery VALUES (3, 'Cryo Plume', 4, 'Europa Explorer', 2023, 'true');
INSERT INTO public.discovery VALUES (4, 'Possible Biosignals', 6, 'M82 Probe', 2025, 'false');
INSERT INTO public.discovery VALUES (5, 'Halo Ring Echo', 5, 'SETI Array', 2024, 'false');
INSERT INTO public.discovery VALUES (6, 'Twister Storm Core', 6, 'Whirlpool Observer', 2022, 'true');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0, true, 13600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 3, false, 10000);
INSERT INTO public.galaxy VALUES (3, 'Cigar', 'Starburst Irregular', 12, false, 13000);
INSERT INTO public.galaxy VALUES (4, 'Pinwheel', 'Face-on-Spiral', 21, false, 13200);
INSERT INTO public.galaxy VALUES (5, 'Somrero', 'Spiral', 29, false, 13000);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'Spiral', 28, false, 13000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 1, 238900, 'Earth’s only natural satellite', true);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 3760, 'Inner moon of Mars', false);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 14580, 'Outer moon of Mars', false);
INSERT INTO public.moon VALUES (4, 'Andros Minor', 3, 5000000, 'Gas giant moon', true);
INSERT INTO public.moon VALUES (5, 'Borealis', 3, 5100000, 'Frozen moon with geysers', true);
INSERT INTO public.moon VALUES (6, 'Cryo', 4, 5200000, 'Icy moon with subsurface ocean', true);
INSERT INTO public.moon VALUES (7, 'Flare', 5, 6000000, 'Hot Jupiter moon', false);
INSERT INTO public.moon VALUES (8, 'Ashen', 5, 6100000, 'Charred rocky moon', false);
INSERT INTO public.moon VALUES (9, 'Verdant', 6, 6200000, 'Lush moon with vegetation', true);
INSERT INTO public.moon VALUES (10, 'M82 Echo', 6, 6250000, 'Moon with magnetic anomalies', true);
INSERT INTO public.moon VALUES (11, 'Spindle', 7, 7000000, 'Moon in spiral arm orbit', true);
INSERT INTO public.moon VALUES (12, 'Cyclone', 8, 7100000, 'Stormy gas moon', false);
INSERT INTO public.moon VALUES (13, 'Drift', 8, 7150000, 'Moon with erratic orbit', false);
INSERT INTO public.moon VALUES (14, 'Dustveil', 9, 8000000, 'Moon near galactic dust lane', true);
INSERT INTO public.moon VALUES (15, 'Halo Ring', 10, 8200000, 'Moon with glowing ring system', true);
INSERT INTO public.moon VALUES (16, 'Cascade', 10, 8250000, 'Moon with cascading ice cliffs', true);
INSERT INTO public.moon VALUES (17, 'Twister Moon', 11, 9000000, 'Moon caught in gravitational whirl', false);
INSERT INTO public.moon VALUES (18, 'Tempest', 12, 9100000, 'Gas moon with violent storms', false);
INSERT INTO public.moon VALUES (19, 'Vortex', 12, 9150000, 'Moon with swirling atmosphere', false);
INSERT INTO public.moon VALUES (20, 'Whirl', 12, 9180000, 'Fast-spinning moon', true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, true, 'Terrestrial', 4500);
INSERT INTO public.planet VALUES (2, 'Mars', 1, false, 'Terrestrial', 4600);
INSERT INTO public.planet VALUES (3, 'Andros b', 2, false, 'Gas Giant', 5000);
INSERT INTO public.planet VALUES (4, 'Andros c', 2, false, 'Ice Giant', 5100);
INSERT INTO public.planet VALUES (5, 'Cigar Prime', 3, false, 'Hot Jupiter', 6000);
INSERT INTO public.planet VALUES (6, 'M82 Terra', 3, true, 'Super Earth', 6200);
INSERT INTO public.planet VALUES (7, 'Pinwheel Alpha', 4, false, 'Terrestrial', 7000);
INSERT INTO public.planet VALUES (8, 'Pinwheel Beta', 4, false, 'Gas Giant', 7100);
INSERT INTO public.planet VALUES (9, 'Sombrero Minor', 5, false, 'Ice Planet', 8000);
INSERT INTO public.planet VALUES (10, 'Halo Prime', 5, true, 'Ocean World', 8200);
INSERT INTO public.planet VALUES (11, 'Whirlpool X', 6, false, 'Rocky Planet', 9000);
INSERT INTO public.planet VALUES (12, 'Twister b', 6, false, 'Gas Giant', 9100);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 865, 'Our home star', true);
INSERT INTO public.star VALUES (2, 'Andros Prime', 2, 1100, 'Blue giant', true);
INSERT INTO public.star VALUES (3, 'Cigar Flame', 3, 980, 'Core emitter', true);
INSERT INTO public.star VALUES (4, 'Pinwheel Core', 4, 1050, 'Center spiral', true);
INSERT INTO public.star VALUES (5, 'Sombrero Light', 5, 990, 'Bright halo', true);
INSERT INTO public.star VALUES (6, 'Whirlpool Eye', 6, 1150, 'Core star', true);


--
-- Name: discovery_discovery_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.discovery_discovery_id_seq', 6, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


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
-- Name: discovery discovery_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_name_key UNIQUE (name);


--
-- Name: discovery discovery_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_pkey PRIMARY KEY (discovery_id);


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
-- Name: discovery discovery_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery
    ADD CONSTRAINT discovery_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

