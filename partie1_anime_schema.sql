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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: anime; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.anime (
    anime_id integer NOT NULL,
    english_name text NOT NULL,
    original_name text,
    score numeric(4,2),
    type text NOT NULL,
    episodes integer,
    aired_start date,
    aired_end date,
    premiered text,
    source text,
    duration text,
    rating text,
    ranked numeric,
    popularity integer,
    CONSTRAINT anime_episodes_check CHECK (((episodes IS NULL) OR (episodes >= 0))),
    CONSTRAINT anime_score_check CHECK (((score >= (0)::numeric) AND (score <= (10)::numeric))),
    CONSTRAINT anime_source_check CHECK ((source = ANY (ARRAY['Original'::text, 'Manga'::text]))),
    CONSTRAINT anime_type_check CHECK ((type = ANY (ARRAY['TV'::text, 'Movie'::text])))
);


ALTER TABLE public.anime OWNER TO daniel;

--
-- Name: anime_genre; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.anime_genre (
    anime_id integer NOT NULL,
    genre_id integer NOT NULL
);


ALTER TABLE public.anime_genre OWNER TO daniel;

--
-- Name: anime_producer; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.anime_producer (
    anime_id integer NOT NULL,
    producer_id integer NOT NULL
);


ALTER TABLE public.anime_producer OWNER TO daniel;

--
-- Name: anime_studio; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.anime_studio (
    anime_id integer NOT NULL,
    studio_id integer NOT NULL
);


ALTER TABLE public.anime_studio OWNER TO daniel;

--
-- Name: genre; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.genre (
    genre_id integer NOT NULL,
    genre_name text NOT NULL
);


ALTER TABLE public.genre OWNER TO daniel;

--
-- Name: genre_genre_id_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.genre_genre_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.genre_genre_id_seq OWNER TO daniel;

--
-- Name: genre_genre_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.genre_genre_id_seq OWNED BY public.genre.genre_id;


--
-- Name: producer; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.producer (
    producer_id integer NOT NULL,
    producer_name text NOT NULL
);


ALTER TABLE public.producer OWNER TO daniel;

--
-- Name: producer_producer_id_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.producer_producer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.producer_producer_id_seq OWNER TO daniel;

--
-- Name: producer_producer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.producer_producer_id_seq OWNED BY public.producer.producer_id;


--
-- Name: studio; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.studio (
    studio_id integer NOT NULL,
    studio_name text NOT NULL
);


ALTER TABLE public.studio OWNER TO daniel;

--
-- Name: studio_studio_id_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.studio_studio_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.studio_studio_id_seq OWNER TO daniel;

--
-- Name: studio_studio_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.studio_studio_id_seq OWNED BY public.studio.studio_id;


--
-- Name: genre genre_id; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.genre ALTER COLUMN genre_id SET DEFAULT nextval('public.genre_genre_id_seq'::regclass);


--
-- Name: producer producer_id; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.producer ALTER COLUMN producer_id SET DEFAULT nextval('public.producer_producer_id_seq'::regclass);


--
-- Name: studio studio_id; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.studio ALTER COLUMN studio_id SET DEFAULT nextval('public.studio_studio_id_seq'::regclass);


--
-- Name: anime_genre anime_genre_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_genre
    ADD CONSTRAINT anime_genre_pkey PRIMARY KEY (anime_id, genre_id);


--
-- Name: anime anime_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime
    ADD CONSTRAINT anime_pkey PRIMARY KEY (anime_id);


--
-- Name: anime_producer anime_producer_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_producer
    ADD CONSTRAINT anime_producer_pkey PRIMARY KEY (anime_id, producer_id);


--
-- Name: anime_studio anime_studio_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_studio
    ADD CONSTRAINT anime_studio_pkey PRIMARY KEY (anime_id, studio_id);


--
-- Name: genre genre_genre_name_key; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT genre_genre_name_key UNIQUE (genre_name);


--
-- Name: genre genre_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT genre_pkey PRIMARY KEY (genre_id);


--
-- Name: producer producer_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.producer
    ADD CONSTRAINT producer_pkey PRIMARY KEY (producer_id);


--
-- Name: producer producer_producer_name_key; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.producer
    ADD CONSTRAINT producer_producer_name_key UNIQUE (producer_name);


--
-- Name: studio studio_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.studio
    ADD CONSTRAINT studio_pkey PRIMARY KEY (studio_id);


--
-- Name: studio studio_studio_name_key; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.studio
    ADD CONSTRAINT studio_studio_name_key UNIQUE (studio_name);


--
-- Name: anime_genre anime_genre_anime_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_genre
    ADD CONSTRAINT anime_genre_anime_id_fkey FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id) ON DELETE CASCADE;


--
-- Name: anime_genre anime_genre_genre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_genre
    ADD CONSTRAINT anime_genre_genre_id_fkey FOREIGN KEY (genre_id) REFERENCES public.genre(genre_id) ON DELETE RESTRICT;


--
-- Name: anime_producer anime_producer_anime_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_producer
    ADD CONSTRAINT anime_producer_anime_id_fkey FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id) ON DELETE CASCADE;


--
-- Name: anime_producer anime_producer_producer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_producer
    ADD CONSTRAINT anime_producer_producer_id_fkey FOREIGN KEY (producer_id) REFERENCES public.producer(producer_id) ON DELETE RESTRICT;


--
-- Name: anime_studio anime_studio_anime_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_studio
    ADD CONSTRAINT anime_studio_anime_id_fkey FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id) ON DELETE CASCADE;


--
-- Name: anime_studio anime_studio_studio_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_studio
    ADD CONSTRAINT anime_studio_studio_id_fkey FOREIGN KEY (studio_id) REFERENCES public.studio(studio_id) ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

