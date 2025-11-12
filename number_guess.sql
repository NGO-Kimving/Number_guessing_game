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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer DEFAULT 9999
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 23, 746);
INSERT INTO public.games VALUES (2, 23, 809);
INSERT INTO public.games VALUES (3, 24, 855);
INSERT INTO public.games VALUES (4, 24, 631);
INSERT INTO public.games VALUES (5, 23, 636);
INSERT INTO public.games VALUES (6, 23, 19);
INSERT INTO public.games VALUES (7, 23, 372);
INSERT INTO public.games VALUES (8, 25, 779);
INSERT INTO public.games VALUES (9, 25, 130);
INSERT INTO public.games VALUES (10, 26, 99);
INSERT INTO public.games VALUES (11, 26, 168);
INSERT INTO public.games VALUES (12, 25, 76);
INSERT INTO public.games VALUES (13, 25, 99);
INSERT INTO public.games VALUES (14, 25, 204);
INSERT INTO public.games VALUES (15, 27, 759);
INSERT INTO public.games VALUES (16, 27, 966);
INSERT INTO public.games VALUES (17, 28, 437);
INSERT INTO public.games VALUES (18, 28, 16);
INSERT INTO public.games VALUES (19, 27, 260);
INSERT INTO public.games VALUES (20, 27, 679);
INSERT INTO public.games VALUES (21, 27, 283);
INSERT INTO public.games VALUES (22, 29, 690);
INSERT INTO public.games VALUES (23, 29, 515);
INSERT INTO public.games VALUES (24, 30, 472);
INSERT INTO public.games VALUES (25, 30, 787);
INSERT INTO public.games VALUES (26, 29, 839);
INSERT INTO public.games VALUES (27, 29, 754);
INSERT INTO public.games VALUES (28, 29, 577);
INSERT INTO public.games VALUES (29, 31, 641);
INSERT INTO public.games VALUES (30, 31, 709);
INSERT INTO public.games VALUES (31, 32, 689);
INSERT INTO public.games VALUES (32, 32, 426);
INSERT INTO public.games VALUES (33, 31, 797);
INSERT INTO public.games VALUES (34, 31, 893);
INSERT INTO public.games VALUES (35, 31, 809);
INSERT INTO public.games VALUES (36, 33, 487);
INSERT INTO public.games VALUES (37, 33, 662);
INSERT INTO public.games VALUES (38, 34, 387);
INSERT INTO public.games VALUES (39, 34, 884);
INSERT INTO public.games VALUES (40, 33, 601);
INSERT INTO public.games VALUES (41, 33, 37);
INSERT INTO public.games VALUES (42, 33, 673);
INSERT INTO public.games VALUES (43, 35, 636);
INSERT INTO public.games VALUES (44, 35, 662);
INSERT INTO public.games VALUES (45, 36, 106);
INSERT INTO public.games VALUES (46, 36, 789);
INSERT INTO public.games VALUES (47, 35, 588);
INSERT INTO public.games VALUES (48, 35, 790);
INSERT INTO public.games VALUES (49, 35, 576);
INSERT INTO public.games VALUES (50, 37, 775);
INSERT INTO public.games VALUES (51, 37, 463);
INSERT INTO public.games VALUES (52, 38, 440);
INSERT INTO public.games VALUES (53, 38, 123);
INSERT INTO public.games VALUES (54, 37, 932);
INSERT INTO public.games VALUES (55, 37, 115);
INSERT INTO public.games VALUES (56, 37, 111);
INSERT INTO public.games VALUES (57, 39, 275);
INSERT INTO public.games VALUES (58, 39, 640);
INSERT INTO public.games VALUES (59, 40, 203);
INSERT INTO public.games VALUES (60, 40, 319);
INSERT INTO public.games VALUES (61, 39, 138);
INSERT INTO public.games VALUES (62, 39, 447);
INSERT INTO public.games VALUES (63, 39, 130);
INSERT INTO public.games VALUES (64, 41, 592);
INSERT INTO public.games VALUES (65, 41, 379);
INSERT INTO public.games VALUES (66, 42, 126);
INSERT INTO public.games VALUES (67, 42, 52);
INSERT INTO public.games VALUES (68, 41, 671);
INSERT INTO public.games VALUES (69, 41, 269);
INSERT INTO public.games VALUES (70, 41, 71);
INSERT INTO public.games VALUES (71, 43, 27);
INSERT INTO public.games VALUES (72, 43, 942);
INSERT INTO public.games VALUES (73, 44, 834);
INSERT INTO public.games VALUES (74, 44, 769);
INSERT INTO public.games VALUES (75, 43, 625);
INSERT INTO public.games VALUES (76, 43, 595);
INSERT INTO public.games VALUES (77, 43, 785);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'user_1762938402952', 2, 244);
INSERT INTO public.users VALUES (1, 'user_1762938402953', 5, 102);
INSERT INTO public.users VALUES (16, 'user_1762938990295', 2, 580);
INSERT INTO public.users VALUES (4, 'user_1762938573402', 2, 311);
INSERT INTO public.users VALUES (15, 'user_1762938990296', 5, 138);
INSERT INTO public.users VALUES (3, 'user_1762938573403', 5, 29);
INSERT INTO public.users VALUES (6, 'user_1762938623343', 2, 702);
INSERT INTO public.users VALUES (18, 'user_1762939187591', 2, 153);
INSERT INTO public.users VALUES (5, 'user_1762938623344', 5, 9);
INSERT INTO public.users VALUES (17, 'user_1762939187592', 5, 542);
INSERT INTO public.users VALUES (8, 'user_1762938649619', 2, 247);
INSERT INTO public.users VALUES (7, 'user_1762938649620', 5, 171);
INSERT INTO public.users VALUES (20, 'user_1762939497768', 2, 67);
INSERT INTO public.users VALUES (10, 'user_1762938810173', 2, 417);
INSERT INTO public.users VALUES (9, 'user_1762938810174', 5, 125);
INSERT INTO public.users VALUES (19, 'user_1762939497769', 5, 321);
INSERT INTO public.users VALUES (12, 'user_1762938823189', 2, 5);
INSERT INTO public.users VALUES (11, 'user_1762938823190', 5, 169);
INSERT INTO public.users VALUES (22, 'user_1762939772359', 2, 156);
INSERT INTO public.users VALUES (14, 'user_1762938841973', 2, 212);
INSERT INTO public.users VALUES (21, 'user_1762939772360', 5, 261);
INSERT INTO public.users VALUES (23, 'user_1762941046181', 0, 9999);
INSERT INTO public.users VALUES (24, 'user_1762941046180', 0, 9999);
INSERT INTO public.users VALUES (13, 'user_1762938841974', 5, 70);
INSERT INTO public.users VALUES (25, 'user_1762941217814', 0, 9999);
INSERT INTO public.users VALUES (26, 'user_1762941217813', 0, 9999);
INSERT INTO public.users VALUES (27, 'user_1762941390987', 0, 9999);
INSERT INTO public.users VALUES (28, 'user_1762941390986', 0, 9999);
INSERT INTO public.users VALUES (29, 'user_1762941924576', 0, 9999);
INSERT INTO public.users VALUES (30, 'user_1762941924575', 0, 9999);
INSERT INTO public.users VALUES (31, 'user_1762942290184', 0, 9999);
INSERT INTO public.users VALUES (32, 'user_1762942290183', 0, 9999);
INSERT INTO public.users VALUES (33, 'user_1762942455902', 0, 9999);
INSERT INTO public.users VALUES (34, 'user_1762942455901', 0, 9999);
INSERT INTO public.users VALUES (35, 'user_1762942654101', 0, 9999);
INSERT INTO public.users VALUES (36, 'user_1762942654100', 0, 9999);
INSERT INTO public.users VALUES (37, 'user_1762943073181', 0, 9999);
INSERT INTO public.users VALUES (38, 'user_1762943073180', 0, 9999);
INSERT INTO public.users VALUES (39, 'user_1762943439550', 0, 9999);
INSERT INTO public.users VALUES (40, 'user_1762943439549', 0, 9999);
INSERT INTO public.users VALUES (41, 'user_1762943709238', 0, 9999);
INSERT INTO public.users VALUES (42, 'user_1762943709237', 0, 9999);
INSERT INTO public.users VALUES (43, 'user_1762943948771', 0, 9999);
INSERT INTO public.users VALUES (44, 'user_1762943948770', 0, 9999);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 77, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 44, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

