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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60),
    description text,
    age_in_millions_of_years numeric(9,2) NOT NULL,
    type character varying(20),
    age_in_billions_of_years integer,
    universe_id integer DEFAULT 1 NOT NULL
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
    name character varying(60),
    planet_id integer,
    description text,
    has_life boolean,
    age_in_millions_of_years numeric(9,2) NOT NULL,
    type character varying(20),
    age_in_billions_of_years integer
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
    name character varying(60),
    star_id integer,
    description text,
    has_life boolean,
    age_in_millions_of_years numeric(9,2) NOT NULL,
    type character varying(20),
    age_in_billions_of_years integer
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
    name character varying(60),
    galaxy_id integer,
    description text,
    age_in_millions_of_years numeric(9,2) NOT NULL,
    type character varying(20),
    age_in_billions_of_years integer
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
-- Name: universe; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.universe (
    universe_id integer NOT NULL,
    name character varying(20),
    description text NOT NULL,
    is_expanding boolean NOT NULL
);


ALTER TABLE public.universe OWNER TO freecodecamp;

--
-- Name: universe_universe_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.universe_universe_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.universe_universe_id_seq OWNER TO freecodecamp;

--
-- Name: universe_universe_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.universe_universe_id_seq OWNED BY public.universe.universe_id;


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
-- Name: universe universe_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe ALTER COLUMN universe_id SET DEFAULT nextval('public.universe_universe_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy, a barred spiral containing our Solar System', 13600.00, 'Barred spiral', 13, 1);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy to the Milky Way, on collision course with us', 10000.00, 'Spiral', 10, 1);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third largest galaxy in the Local Group', 12000.00, 'Spiral', 12, 1);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'Satellite galaxy of the Milky Way, visible from Southern Hemisphere', 13000.00, 'Irregular', 13, 1);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Named for its distinctive hat-like appearance', 13250.00, 'Spiral', 13, 1);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'Famous for its grand spiral structure and companion galaxy', 400.00, 'Spiral', 0, 1);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, 'Earth''s only natural satellite, tidally locked', false, 4510.00, 'Rocky', 4);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 'Larger of Mars'' two moons, irregularly shaped', false, 4603.00, 'Irregular', 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 'Smaller moon of Mars, possibly captured asteroid', false, 4603.00, 'Irregular', 4);
INSERT INTO public.moon VALUES (4, 'Io', 3, 'Most volcanically active body in the Solar System', false, 4603.00, 'Volcanic', 4);
INSERT INTO public.moon VALUES (5, 'Europa', 3, 'Ice-covered moon with subsurface ocean, potential for life', false, 4603.00, 'Ice', 4);
INSERT INTO public.moon VALUES (6, 'Ganymede', 3, 'Largest moon in the Solar System, has magnetic field', false, 4603.00, 'Ice/Rock', 4);
INSERT INTO public.moon VALUES (7, 'Callisto', 3, 'Heavily cratered, ancient surface', false, 4603.00, 'Ice/Rock', 4);
INSERT INTO public.moon VALUES (8, 'Amalthea', 3, 'Small irregular moon orbiting close to Jupiter', false, 4603.00, 'Irregular', 4);
INSERT INTO public.moon VALUES (9, 'Proxima b-I', 5, 'Tidally locked moon with extreme temperature variations', false, 4850.00, 'Rocky', 4);
INSERT INTO public.moon VALUES (10, 'Proxima b-II', 5, 'Small captured moon in elliptical orbit', false, 4850.00, 'Irregular', 4);
INSERT INTO public.moon VALUES (11, 'Betelgeuse Alpha', 7, 'Large moon surviving stellar evolution', false, 10.00, 'Rocky', 0);
INSERT INTO public.moon VALUES (12, 'Betelgeuse Beta', 7, 'Volcanic moon with active geology', false, 10.00, 'Volcanic', 0);
INSERT INTO public.moon VALUES (13, 'Sirius Minor', 8, 'Ice-covered moon with subsurface water', false, 242.00, 'Ice', 0);
INSERT INTO public.moon VALUES (14, 'Sirius Tertius', 8, 'Rocky moon with thin atmosphere', false, 242.00, 'Rocky', 0);
INSERT INTO public.moon VALUES (15, 'Glacius', 9, 'Frozen moon with nitrogen ice surface', false, 242.00, 'Ice', 0);
INSERT INTO public.moon VALUES (16, 'Frigus', 9, 'Small icy moon in distant orbit', false, 242.00, 'Ice', 0);
INSERT INTO public.moon VALUES (17, 'Doradus Minor', 10, 'Forming moon in protoplanetary disk', false, 2.00, 'Protoplanetary', 0);
INSERT INTO public.moon VALUES (18, 'R136-Beta', 11, 'Tidally heated moon with extreme radiation', false, 1.00, 'Volcanic', 0);
INSERT INTO public.moon VALUES (19, 'Alpheratz-I', 12, 'Moon with complex orbital dynamics due to binary stars', false, 60.00, 'Rocky', 0);
INSERT INTO public.moon VALUES (20, 'Alpheratz-II', 12, 'Outer moon with stable circumbinary orbit', false, 60.00, 'Ice/Rock', 0);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 'Our home planet, the only known world with life', true, 4540.00, 'Terrestrial', 4);
INSERT INTO public.planet VALUES (2, 'Mars', 1, 'The Red Planet, potential for past microbial life', false, 4603.00, 'Terrestrial', 4);
INSERT INTO public.planet VALUES (3, 'Jupiter', 1, 'Largest planet in our Solar System, gas giant', false, 4603.00, 'Gas giant', 4);
INSERT INTO public.planet VALUES (4, 'Venus', 1, 'Earth twin in size, but with extreme greenhouse effect', false, 4503.00, 'Terrestrial', 4);
INSERT INTO public.planet VALUES (5, 'Proxima Centauri b', 2, 'Potentially habitable exoplanet in the habitable zone', false, 4850.00, 'Terrestrial', 4);
INSERT INTO public.planet VALUES (6, 'Proxima Centauri d', 4, 'Smallest known exoplanet orbiting Proxima Centauri', false, 4850.00, 'Sub-Earth', 4);
INSERT INTO public.planet VALUES (7, 'Betelgeuse Prime ', 3, 'Hypothetical planet in the outer regions', false, 10.00, 'Gas giant', 0);
INSERT INTO public.planet VALUES (8, 'Sirius b-I', 4, 'Hypothetical rocky planet orbiting in the habitable zone', false, 242.00, 'Terrestrial', 0);
INSERT INTO public.planet VALUES (9, 'Sirius b-II', 4, 'Hypothetical ice giant in outer system', false, 242.00, 'Ice giant', 0);
INSERT INTO public.planet VALUES (10, 'Doradus-1 ', 5, 'Young planet forming in stellar winds', false, 2.00, 'Protoplanet', 0);
INSERT INTO public.planet VALUES (11, 'R136-Alpha', 6, 'Massive planet surviving extreme radiation', false, 1.00, 'Hot Jupiter', 0);
INSERT INTO public.planet VALUES (12, 'Alpheratz Prime', 7, 'Binary system planet with complex orbit', false, 60.00, 'Circumbinary', 0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'Our home star, a G-type main-sequence star', 4600.00, 'G Main', 4);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'Closest star to our Solar System', 4850.00, 'Red dwarf', 4);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'Red supergiant, one of the brightest stars in the night sky', 10.00, 'Red supergiant', 0);
INSERT INTO public.star VALUES (4, 'Sirius', 1, 'Brightest star in Earth night sky', 242.00, 'A Main', 0);
INSERT INTO public.star VALUES (5, 'S Doradus', 4, 'One of the most luminous stars known', 2.00, 'Luminous blue var', 0);
INSERT INTO public.star VALUES (6, 'R136a1', 4, 'Most massive star known', 1.00, 'Wolf-Rayet', 0);
INSERT INTO public.star VALUES (7, 'Alpheratz', 2, 'Alpha star of Andromeda constellation', 60.00, 'Binary star system', 0);


--
-- Data for Name: universe; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.universe VALUES (1, 'Observable', 'Our observable universe', true);
INSERT INTO public.universe VALUES (2, 'Parallel', 'Parallel Universe', false);
INSERT INTO public.universe VALUES (3, 'Tolkien', 'Imagined universe from Tolkien novels', false);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: universe_universe_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.universe_universe_id_seq', 3, true);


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
-- Name: universe universe_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe
    ADD CONSTRAINT universe_pkey PRIMARY KEY (universe_id);


--
-- Name: universe universe_universe_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe
    ADD CONSTRAINT universe_universe_id_key UNIQUE (universe_id);


--
-- Name: galaxy galaxy_universe_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_universe_id_fkey FOREIGN KEY (universe_id) REFERENCES public.universe(universe_id);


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