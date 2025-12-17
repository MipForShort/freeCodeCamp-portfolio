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
-- Name: cosmo; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.cosmo (
    cosmo_id integer NOT NULL,
    name character varying(60) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.cosmo OWNER TO freecodecamp;

--
-- Name: cosmo_cosmo_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.cosmo_cosmo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cosmo_cosmo_id_seq OWNER TO freecodecamp;

--
-- Name: cosmo_cosmo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.cosmo_cosmo_id_seq OWNED BY public.cosmo.cosmo_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    height integer,
    weight integer,
    age numeric,
    location text,
    danger boolean,
    moving boolean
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
    name character varying(60) NOT NULL,
    planet_id integer,
    age numeric,
    location text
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
    name character varying(60) NOT NULL,
    star_id integer,
    age numeric,
    location text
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
    name character varying(60) NOT NULL,
    galaxy_id integer,
    age numeric,
    location text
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
-- Name: cosmo cosmo_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cosmo ALTER COLUMN cosmo_id SET DEFAULT nextval('public.cosmo_cosmo_id_seq'::regclass);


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
-- Data for Name: cosmo; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.cosmo VALUES (1, 'LAGARTIJA', 2);
INSERT INTO public.cosmo VALUES (2, 'IGUANA', 3);
INSERT INTO public.cosmo VALUES (3, 'LAGARTO', 6);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'LOL', 300, 300, 1000, 'nowhere', false, false);
INSERT INTO public.galaxy VALUES (2, 'LMAO', 300, 300, 1000, 'nowhere', false, false);
INSERT INTO public.galaxy VALUES (3, 'XD', 300, 300, 1000, 'nowhere', false, false);
INSERT INTO public.galaxy VALUES (4, 'NEL', 300, 300, 1000, 'nowhere', false, false);
INSERT INTO public.galaxy VALUES (5, 'NOPE', 300, 300, 1000, 'nowhere', false, false);
INSERT INTO public.galaxy VALUES (6, 'DAMN', 300, 300, 1000, 'nowhere', false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, NULL, NULL);
INSERT INTO public.moon VALUES (2, 'Selene', 1, 800, 'Orbit A2');
INSERT INTO public.moon VALUES (3, 'Korra', 2, 600, 'Field B1');
INSERT INTO public.moon VALUES (4, 'Mythra', 2, 900, 'Arc B3');
INSERT INTO public.moon VALUES (5, 'Nima', 3, 700, 'Track C1');
INSERT INTO public.moon VALUES (6, 'Drae', 3, 400, 'Track C2');
INSERT INTO public.moon VALUES (7, 'Polaris', 4, 1500, 'Loop D1');
INSERT INTO public.moon VALUES (8, 'Arith', 4, 1100, 'Loop D2');
INSERT INTO public.moon VALUES (9, 'Sarf', 5, 300, 'Ring E1');
INSERT INTO public.moon VALUES (10, 'Ylona', 5, 450, 'Ring E2');
INSERT INTO public.moon VALUES (11, 'Threx', 6, 650, 'Orbit F1');
INSERT INTO public.moon VALUES (12, 'Vexa', 6, 900, 'Orbit F2');
INSERT INTO public.moon VALUES (13, 'Gryla', 7, 1000, 'Drift G1');
INSERT INTO public.moon VALUES (14, 'Orin', 7, 300, 'Drift G2');
INSERT INTO public.moon VALUES (15, 'Plexi', 8, 550, 'Spin H1');
INSERT INTO public.moon VALUES (16, 'Vyr', 8, 250, 'Spin H2');
INSERT INTO public.moon VALUES (17, 'Mora', 9, 700, 'Trace I1');
INSERT INTO public.moon VALUES (18, 'Erix', 9, 840, 'Trace I2');
INSERT INTO public.moon VALUES (19, 'Zuna', 10, 300, 'Track J1');
INSERT INTO public.moon VALUES (20, 'Rhel', 11, 200, 'Track K1');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'LOOL', 1, 30, 'nowhere');
INSERT INTO public.planet VALUES (2, 'Aurelia', 1, 4500, 'Sector A-1');
INSERT INTO public.planet VALUES (3, 'Novera', 2, 3200, 'Quadrant B-7');
INSERT INTO public.planet VALUES (4, 'Kalypsis', 3, 5100, 'Outer Rim X3');
INSERT INTO public.planet VALUES (5, 'Velutria', 4, 2870, 'Nebula-14');
INSERT INTO public.planet VALUES (6, 'Solmare', 5, 6100, 'Arc Field 5');
INSERT INTO public.planet VALUES (7, 'Thalor', 6, 4200, 'Ring Zone 2B');
INSERT INTO public.planet VALUES (8, 'Heptar', 7, 3890, 'Crosspoint Delta');
INSERT INTO public.planet VALUES (9, 'Mirelda', 1, 2500, 'Subsector A-9');
INSERT INTO public.planet VALUES (10, 'Orpheon', 3, 5600, 'Frontier Z0');
INSERT INTO public.planet VALUES (11, 'Trevona', 2, 3100, 'North Spiral S3');
INSERT INTO public.planet VALUES (12, 'Quintara', 5, 4700, 'Blue Expanse C4');
INSERT INTO public.planet VALUES (13, 'Zyphera', 4, 2950, 'Region K-22');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'LOL', 1, NULL, NULL);
INSERT INTO public.star VALUES (2, 'XD', 1, NULL, NULL);
INSERT INTO public.star VALUES (3, 'NEL', 3, NULL, NULL);
INSERT INTO public.star VALUES (4, 'WHY', 2, NULL, NULL);
INSERT INTO public.star VALUES (5, 'HUH', 4, NULL, NULL);
INSERT INTO public.star VALUES (6, 'WELL', 5, NULL, NULL);
INSERT INTO public.star VALUES (7, 'OK', 6, NULL, NULL);


--
-- Name: cosmo_cosmo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.cosmo_cosmo_id_seq', 3, true);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: cosmo cosmo_cosmo_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cosmo
    ADD CONSTRAINT cosmo_cosmo_id_key UNIQUE (cosmo_id);


--
-- Name: cosmo cosmo_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cosmo
    ADD CONSTRAINT cosmo_pkey PRIMARY KEY (cosmo_id);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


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
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: cosmo cosmo_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cosmo
    ADD CONSTRAINT cosmo_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

