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
    name character varying(60) NOT NULL,
    constellation_id integer NOT NULL,
    no_of_stars integer,
    distance_from_earth integer,
    is_habitable boolean NOT NULL,
    description text,
    light_year_distance numeric(5,2)
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_no_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_no_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_no_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_no_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_no_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    distance_from_earth integer,
    age_in_billions integer,
    is_habitable boolean NOT NULL,
    description text,
    light_year_distance numeric(5,2)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_no_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_no_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_no_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_no_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_no_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_billions integer,
    distance_from_earth integer,
    is_habitable boolean NOT NULL,
    description text,
    light_year_distance numeric(5,2),
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_no_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_no_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_no_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_no_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_no_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    distance_from_earth integer,
    age_in_billions integer,
    is_habitable boolean,
    description text,
    light_year_distance numeric(5,2),
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_no_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_no_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_no_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_no_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_no_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_billions integer,
    distance_from_earth integer,
    is_habitable boolean NOT NULL,
    description text,
    light_year_distance numeric(5,2),
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_no_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_no_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_no_seq OWNER TO freecodecamp;

--
-- Name: star_star_no_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_no_seq OWNED BY public.star.star_id;


--
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_no_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_no_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_no_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_no_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_no_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES ('Orion', 1, 7, 1344, false, 'The Hunter, visible globally.', NULL);
INSERT INTO public.constellation VALUES ('Ursa Major', 2, 7, 80, false, 'Contains the Big Dipper.', NULL);
INSERT INTO public.constellation VALUES ('Cassiopeia', 3, 5, 610, false, 'The Queen, recognizable as a W shape.', NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0, 13, true, 'The galaxy containing our Solar System.', 0.00);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2537000, 10, false, 'The nearest major galaxy to the Milky Way.', 2.54);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 2730000, 12, false, 'A spiral galaxy in the constellation Triangulum.', 2.73);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 29000000, 13, false, 'Known for its bright nucleus and large central bulge.', 29.30);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 23000000, 12, false, 'A classic spiral galaxy interacting with a smaller one.', 23.00);
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 17000000, 13, false, 'Has a spectacular dark band of absorbing dust.', 17.00);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Moon', NULL, 0, false, 'Earths only natural satellite.', 0.00, 3);
INSERT INTO public.moon VALUES (22, 'Phobos', NULL, 0, false, 'Larger inner moon of Mars.', 0.00, 4);
INSERT INTO public.moon VALUES (23, 'Deimos', NULL, 0, false, 'Smaller outer moon of Mars.', 0.00, 4);
INSERT INTO public.moon VALUES (24, 'Io', NULL, 0, false, 'Most geologically active body.', 0.00, 5);
INSERT INTO public.moon VALUES (25, 'Europa', NULL, 0, false, 'Subsurface ocean of ice.', 0.00, 5);
INSERT INTO public.moon VALUES (26, 'Ganymede', NULL, 0, false, 'Largest moon in the system.', 0.00, 5);
INSERT INTO public.moon VALUES (27, 'Callisto', NULL, 0, false, 'Third-largest moon.', 0.00, 5);
INSERT INTO public.moon VALUES (28, 'Titan', NULL, 0, false, 'Dense atmosphere.', 0.00, 6);
INSERT INTO public.moon VALUES (29, 'Rhea', NULL, 0, false, 'Second-largest moon of Saturn.', 0.00, 6);
INSERT INTO public.moon VALUES (30, 'Iapetus', NULL, 0, false, 'Third-largest moon of Saturn.', 0.00, 6);
INSERT INTO public.moon VALUES (31, 'Dione', NULL, 0, false, 'Orbits within Saturns E ring.', 0.00, 6);
INSERT INTO public.moon VALUES (32, 'Tethys', NULL, 0, false, 'Water ice moon.', 0.00, 6);
INSERT INTO public.moon VALUES (33, 'Enceladus', NULL, 0, false, 'Reflective surface.', 0.00, 6);
INSERT INTO public.moon VALUES (34, 'Mimas', NULL, 0, false, 'Herschel crater.', 0.00, 6);
INSERT INTO public.moon VALUES (35, 'Hyperion', NULL, 0, false, 'Irregularly shaped.', 0.00, 6);
INSERT INTO public.moon VALUES (36, 'Phoebe', NULL, 0, false, 'Retrograde orbit.', 0.00, 6);
INSERT INTO public.moon VALUES (37, 'Janus', NULL, 0, false, 'Shared orbit.', 0.00, 6);
INSERT INTO public.moon VALUES (38, 'Epimetheus', NULL, 0, false, 'Co-orbital.', 0.00, 6);
INSERT INTO public.moon VALUES (39, 'Atlas', NULL, 0, false, 'Inner satellite.', 0.00, 6);
INSERT INTO public.moon VALUES (40, 'Prometheus', NULL, 0, false, 'Shepherd moon.', 0.00, 6);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 91, 4, false, 'The smallest planet.', 0.00, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 41, 4, false, 'Second planet.', 0.00, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 0, 4, true, 'Our home.', 0.00, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 78, 4, false, 'Red Planet.', 0.00, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 628, 4, false, 'Largest planet.', 0.00, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 1275, 4, false, 'Ringed planet.', 0.00, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 2723, 4, false, 'Ice giant.', 0.00, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 4351, 4, false, 'Distant planet.', 0.00, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 4, 4, true, 'Exoplanet.', 4.24, 2);
INSERT INTO public.planet VALUES (10, 'Sirius B1', 8, 1, false, 'Rocky world.', 8.60, 3);
INSERT INTO public.planet VALUES (11, 'Betelgeuse Prime', 642, 1, false, 'Scorched giant.', 642.00, 4);
INSERT INTO public.planet VALUES (12, 'Vega Minor', 25, 1, false, 'Orbits Vega.', 25.00, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 5, 0, true, 'The star at the center of the Solar System.', 0.00, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 5, 4, false, 'The closest known star to the Sun.', 4.24, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 8, false, 'The brightest star in the night sky.', 8.60, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 642, false, 'A massive red supergiant.', 642.50, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 1, 860, false, 'The brightest star in the constellation Orion.', 860.00, 1);
INSERT INTO public.star VALUES (6, 'Vega', 1, 25, false, 'The fifth-brightest star in the night sky.', 25.00, 1);


--
-- Name: constellation_constellation_no_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_no_seq', 3, true);


--
-- Name: galaxy_galaxy_no_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_no_seq', 6, true);


--
-- Name: moon_moon_no_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_no_seq', 40, true);


--
-- Name: planet_planet_no_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_no_seq', 12, true);


--
-- Name: star_star_no_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_no_seq', 6, true);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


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
-- Name: constellation unique_constellation_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT unique_constellation_name UNIQUE (name);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: moon unique_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name UNIQUE (name);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


--
-- Name: star unique_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name UNIQUE (name);


--
-- Name: moon moon_in_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_in_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_in_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_in_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_in_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_in_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

