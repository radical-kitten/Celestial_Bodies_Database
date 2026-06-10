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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(100) NOT NULL,
    visible_from_northern boolean NOT NULL,
    brightest_apparent_magnitude numeric(4,2),
    origin_mythology text
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_count bigint NOT NULL,
    diameter_light_years numeric(10,2),
    has_black_hole boolean NOT NULL,
    discovery_year integer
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
    orbital_radius_km numeric(12,2) NOT NULL,
    diameter_km integer,
    is_tidally_locked boolean NOT NULL,
    geological_activity text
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
    orbital_period_days numeric(10,4) NOT NULL,
    distance_from_star_au numeric(8,4) NOT NULL,
    radius_km integer,
    has_atmosphere boolean NOT NULL,
    surface_composition text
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
    stellar_class text NOT NULL,
    mass_solar_units numeric(8,3) NOT NULL,
    surface_temperature_k integer,
    is_binary boolean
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
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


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
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', true, 0.50, 'Greek hunter');
INSERT INTO public.constellation VALUES (2, 'Ursa Major', true, 1.79, 'Greek bear');
INSERT INTO public.constellation VALUES (3, 'Cassiopeia', true, 2.24, 'Greek queen');
INSERT INTO public.constellation VALUES (4, 'Cygnus', true, 1.25, 'Greek swan');
INSERT INTO public.constellation VALUES (5, 'Lyra', true, 0.03, 'Greek harp');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 100000000000, 100000.00, true, -1000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1000000000000, 220000.00, true, 964);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 40000000000, 60000.00, true, 1612);
INSERT INTO public.galaxy VALUES (4, 'Centaurus A', 50000000000, 60000.00, true, 1826);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 80000000000, 50000.00, true, 1783);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 120000000000, 80000.00, true, 1773);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 27, 384400.00, 3474, true, 'minimal');
INSERT INTO public.moon VALUES (2, 'Phobos', 28, 9376.00, 22, true, 'none');
INSERT INTO public.moon VALUES (3, 'Deimos', 28, 23463.00, 12, true, 'none');
INSERT INTO public.moon VALUES (4, 'Io', 29, 421700.00, 3642, true, 'extensive volcanism');
INSERT INTO public.moon VALUES (5, 'Europa', 29, 671034.00, 3122, true, 'subsurface ocean');
INSERT INTO public.moon VALUES (6, 'Ganymede', 29, 1070412.00, 5262, true, 'moderate tectonic');
INSERT INTO public.moon VALUES (7, 'Callisto', 29, 1882709.00, 4821, true, 'minimal cratering');
INSERT INTO public.moon VALUES (8, 'Metis', 29, 128000.00, 43, true, 'none');
INSERT INTO public.moon VALUES (9, 'Adrastea', 29, 129000.00, 16, true, 'none');
INSERT INTO public.moon VALUES (10, 'Amalthea', 29, 181400.00, 167, true, 'minimal');
INSERT INTO public.moon VALUES (11, 'Thebe', 29, 222000.00, 98, true, 'minimal');
INSERT INTO public.moon VALUES (12, 'Mimas', 30, 185539.00, 396, true, 'cratered');
INSERT INTO public.moon VALUES (13, 'Enceladus', 30, 238020.00, 504, true, 'cryovolcanic vents');
INSERT INTO public.moon VALUES (14, 'Tethys', 30, 294610.00, 1062, true, 'cratered');
INSERT INTO public.moon VALUES (15, 'Dione', 30, 377396.00, 1123, true, 'tectonic activity');
INSERT INTO public.moon VALUES (16, 'Rhea', 30, 527108.00, 1527, true, 'cratered');
INSERT INTO public.moon VALUES (17, 'Titan', 30, 1221870.00, 5149, true, 'dense atmosphere');
INSERT INTO public.moon VALUES (18, 'Hyperion', 30, 1481010.00, 270, false, 'porous sponge-like');
INSERT INTO public.moon VALUES (19, 'Iapetus', 30, 3560816.00, 1470, true, 'two-tone coloration');
INSERT INTO public.moon VALUES (20, 'Charon', 33, 19591.00, 1212, true, 'ice geology');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (25, 'Mercury', 7, 87.9691, 0.3870, 2440, false, 'rocky');
INSERT INTO public.planet VALUES (26, 'Venus', 7, 224.7010, 0.7230, 6052, true, 'rocky');
INSERT INTO public.planet VALUES (27, 'Earth', 7, 365.2560, 1.0000, 6371, true, 'rocky');
INSERT INTO public.planet VALUES (28, 'Mars', 7, 686.9800, 1.5240, 3390, true, 'rocky');
INSERT INTO public.planet VALUES (29, 'Jupiter', 7, 4332.5900, 5.2030, 69911, true, 'gas');
INSERT INTO public.planet VALUES (30, 'Saturn', 7, 10759.2200, 9.5370, 58232, true, 'gas');
INSERT INTO public.planet VALUES (31, 'Kepler-186f', 12, 130.0000, 0.4000, 6378, true, 'rocky');
INSERT INTO public.planet VALUES (32, 'TRAPPIST-1e', 12, 6.1000, 0.0280, 6060, true, 'rocky');
INSERT INTO public.planet VALUES (33, 'TRAPPIST-1f', 12, 9.2000, 0.0370, 6620, true, 'rocky');
INSERT INTO public.planet VALUES (34, 'TRAPPIST-1g', 12, 12.4000, 0.0450, 6870, true, 'rocky');
INSERT INTO public.planet VALUES (35, 'TOI-700d', 12, 37.4000, 0.1630, 6378, true, 'rocky');
INSERT INTO public.planet VALUES (36, 'Proxima b', 8, 11.1860, 0.0485, 6378, true, 'rocky');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (7, 'Sun', 1, 'G-type main-sequence', 1.000, 5778, false);
INSERT INTO public.star VALUES (8, 'Proxima Centauri', 1, 'M-type red dwarf', 0.122, 3042, true);
INSERT INTO public.star VALUES (9, 'Alpha Centauri A', 1, 'G-type main-sequence', 1.100, 5790, true);
INSERT INTO public.star VALUES (10, 'Sirius A', 1, 'A-type main-sequence', 2.063, 9940, true);
INSERT INTO public.star VALUES (11, 'Betelgeuse', 1, 'M-type red supergiant', 11.600, 3500, false);
INSERT INTO public.star VALUES (12, 'TRAPPIST-1', 1, 'M-type ultra-cool dwarf', 0.089, 2566, false);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 5, true);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 36, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 12, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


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

