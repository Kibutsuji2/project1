--
-- PostgreSQL database dump
--

-- Dumped from database version 16.9
-- Dumped by pg_dump version 16.9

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

--
-- Data for Name: anime; Type: TABLE DATA; Schema: public; Owner: daniel
--

INSERT INTO public.anime VALUES (1, 'Cowboy Bebop', NULL, 8.78, 'TV', 26, '1998-04-03', '1999-04-24', 'Spring 1998', 'Original', '24 min. per ep', 'R - 17+ (violence & profanity)', 28.0, 39);
INSERT INTO public.anime VALUES (2, 'Cowboy Bebop: The Movie', NULL, 8.39, 'Movie', 1, '2001-09-01', NULL, NULL, 'Original', '1 hr. 55 min.', 'R - 17+ (violence & profanity)', 159.0, 518);
INSERT INTO public.anime VALUES (3, 'Naruto', NULL, 7.91, 'TV', 220, '2002-10-03', '2007-02-08', 'Fall 2002', 'Manga', '23 min. per ep.', 'PG-13 - Teens 13 or older', 660.0, 8);
INSERT INTO public.anime VALUES (4, 'One Piece', NULL, 8.52, 'TV', NULL, '1999-10-20', NULL, 'Fall 1999', 'Manga', '24 min.', 'PG-13 - Teens 13 or older', 95.0, 31);
INSERT INTO public.anime VALUES (5, 'Mobile Suit Gundam SEED', NULL, 7.79, 'TV', 50, '2002-10-05', '2003-09-27', 'Fall 2002', 'Original', '24 min. per ep.', 'R - 17+ (violence & profanity)', 850.0, 1057);
INSERT INTO public.anime VALUES (6, 'Mobile Suit Gundam SEED Destiny', '機動戦士ガンダムSEED DESTINY', 7.22, 'TV', 50, '2004-10-09', '2005-10-01', 'Fall 2004', 'Original', '24 min. per ep.', 'R - 17+ (violence & profanity)', 2687.0, 1530);


--
-- Data for Name: genre; Type: TABLE DATA; Schema: public; Owner: daniel
--

INSERT INTO public.genre VALUES (1, 'Adventure');
INSERT INTO public.genre VALUES (2, 'Space');
INSERT INTO public.genre VALUES (3, 'Action');
INSERT INTO public.genre VALUES (4, 'Drama');
INSERT INTO public.genre VALUES (5, 'Shounen');
INSERT INTO public.genre VALUES (6, 'Sci-Fi');
INSERT INTO public.genre VALUES (7, 'Military');


--
-- Data for Name: anime_genre; Type: TABLE DATA; Schema: public; Owner: daniel
--

INSERT INTO public.anime_genre VALUES (1, 1);
INSERT INTO public.anime_genre VALUES (1, 2);
INSERT INTO public.anime_genre VALUES (1, 3);
INSERT INTO public.anime_genre VALUES (1, 4);
INSERT INTO public.anime_genre VALUES (1, 6);
INSERT INTO public.anime_genre VALUES (2, 2);
INSERT INTO public.anime_genre VALUES (2, 3);
INSERT INTO public.anime_genre VALUES (2, 4);
INSERT INTO public.anime_genre VALUES (2, 6);
INSERT INTO public.anime_genre VALUES (3, 1);
INSERT INTO public.anime_genre VALUES (3, 3);
INSERT INTO public.anime_genre VALUES (3, 5);
INSERT INTO public.anime_genre VALUES (4, 1);
INSERT INTO public.anime_genre VALUES (4, 3);
INSERT INTO public.anime_genre VALUES (4, 5);
INSERT INTO public.anime_genre VALUES (5, 2);
INSERT INTO public.anime_genre VALUES (5, 3);
INSERT INTO public.anime_genre VALUES (5, 4);
INSERT INTO public.anime_genre VALUES (5, 6);
INSERT INTO public.anime_genre VALUES (5, 7);
INSERT INTO public.anime_genre VALUES (6, 2);
INSERT INTO public.anime_genre VALUES (6, 3);
INSERT INTO public.anime_genre VALUES (6, 4);
INSERT INTO public.anime_genre VALUES (6, 6);
INSERT INTO public.anime_genre VALUES (6, 7);


--
-- Data for Name: producer; Type: TABLE DATA; Schema: public; Owner: daniel
--

INSERT INTO public.producer VALUES (1, 'Bandai Visual');
INSERT INTO public.producer VALUES (2, 'Sunrise');
INSERT INTO public.producer VALUES (3, 'Shueisha');
INSERT INTO public.producer VALUES (4, 'Sony Music Entertainment');
INSERT INTO public.producer VALUES (5, 'Sotsu');
INSERT INTO public.producer VALUES (6, 'TV Tokyo');
INSERT INTO public.producer VALUES (7, 'Fuji TV');


--
-- Data for Name: anime_producer; Type: TABLE DATA; Schema: public; Owner: daniel
--

INSERT INTO public.anime_producer VALUES (1, 1);
INSERT INTO public.anime_producer VALUES (2, 1);
INSERT INTO public.anime_producer VALUES (2, 2);
INSERT INTO public.anime_producer VALUES (3, 3);
INSERT INTO public.anime_producer VALUES (3, 6);
INSERT INTO public.anime_producer VALUES (4, 3);
INSERT INTO public.anime_producer VALUES (4, 7);
INSERT INTO public.anime_producer VALUES (5, 4);
INSERT INTO public.anime_producer VALUES (5, 5);
INSERT INTO public.anime_producer VALUES (6, 4);
INSERT INTO public.anime_producer VALUES (6, 5);


--
-- Data for Name: studio; Type: TABLE DATA; Schema: public; Owner: daniel
--

INSERT INTO public.studio VALUES (1, 'Sunrise');
INSERT INTO public.studio VALUES (2, 'Bones');
INSERT INTO public.studio VALUES (3, 'Studio Pierrot');
INSERT INTO public.studio VALUES (4, 'Toei Animation');


--
-- Data for Name: anime_studio; Type: TABLE DATA; Schema: public; Owner: daniel
--

INSERT INTO public.anime_studio VALUES (1, 1);
INSERT INTO public.anime_studio VALUES (2, 2);
INSERT INTO public.anime_studio VALUES (3, 3);
INSERT INTO public.anime_studio VALUES (4, 4);
INSERT INTO public.anime_studio VALUES (5, 1);
INSERT INTO public.anime_studio VALUES (6, 1);


--
-- Name: genre_genre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.genre_genre_id_seq', 7, true);


--
-- Name: producer_producer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.producer_producer_id_seq', 7, true);


--
-- Name: studio_studio_id_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.studio_studio_id_seq', 4, true);


--
-- PostgreSQL database dump complete
--

