--
-- PostgreSQL database dump
--

\restrict yiDu3n72WBH1cA23MSs9FIgAXRKcJsQGc1poCSuwMXcZ5zuK6XmAgky7vt7eiEo

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-05-19 01:52:28

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: pg_database_owner
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO pg_database_owner;

--
-- TOC entry 5005 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 222 (class 1259 OID 16401)
-- Name: tb_exercises; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_exercises (
    id_ex integer NOT NULL,
    id_m_g integer NOT NULL,
    name_ex character varying(150) NOT NULL,
    technique text NOT NULL
);


ALTER TABLE public.tb_exercises OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16400)
-- Name: tb_exercises_id_ex_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_exercises_id_ex_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_exercises_id_ex_seq OWNER TO postgres;

--
-- TOC entry 5006 (class 0 OID 0)
-- Dependencies: 221
-- Name: tb_exercises_id_ex_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_exercises_id_ex_seq OWNED BY public.tb_exercises.id_ex;


--
-- TOC entry 225 (class 1259 OID 16434)
-- Name: tb_favorite_exercises; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_favorite_exercises (
    id_ex integer NOT NULL,
    id_user integer NOT NULL,
    comment character varying(255)
);


ALTER TABLE public.tb_favorite_exercises OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 16555)
-- Name: tb_favorite_workouts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_favorite_workouts (
    id_fw integer NOT NULL,
    id_user integer,
    id_workout integer,
    comment character varying(255)
);


ALTER TABLE public.tb_favorite_workouts OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 16554)
-- Name: tb_favorite_workouts_id_fw_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_favorite_workouts_id_fw_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_favorite_workouts_id_fw_seq OWNER TO postgres;

--
-- TOC entry 5007 (class 0 OID 0)
-- Dependencies: 233
-- Name: tb_favorite_workouts_id_fw_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_favorite_workouts_id_fw_seq OWNED BY public.tb_favorite_workouts.id_fw;


--
-- TOC entry 228 (class 1259 OID 16516)
-- Name: tb_feedback; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_feedback (
    id_fb integer CONSTRAINT td_feedback_id_fb_not_null NOT NULL,
    name_user character varying(150),
    email character varying(150),
    message text
);


ALTER TABLE public.tb_feedback OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16390)
-- Name: tb_muscle_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_muscle_groups (
    id_m_g integer NOT NULL,
    name_m_g character varying(150) NOT NULL
);


ALTER TABLE public.tb_muscle_groups OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16389)
-- Name: tb_muscle_groups_id_m_g_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_muscle_groups_id_m_g_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_muscle_groups_id_m_g_seq OWNER TO postgres;

--
-- TOC entry 5008 (class 0 OID 0)
-- Dependencies: 219
-- Name: tb_muscle_groups_id_m_g_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_muscle_groups_id_m_g_seq OWNED BY public.tb_muscle_groups.id_m_g;


--
-- TOC entry 226 (class 1259 OID 16451)
-- Name: tb_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_records (
    id_ex integer NOT NULL,
    id_user integer NOT NULL,
    result double precision
);


ALTER TABLE public.tb_records OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16423)
-- Name: tb_user; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_user (
    id_user integer NOT NULL,
    name_user character varying(150) NOT NULL,
    password character varying(255) NOT NULL
);


ALTER TABLE public.tb_user OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16422)
-- Name: tb_user_id_user_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_user_id_user_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_user_id_user_seq OWNER TO postgres;

--
-- TOC entry 5009 (class 0 OID 0)
-- Dependencies: 223
-- Name: tb_user_id_user_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_user_id_user_seq OWNED BY public.tb_user.id_user;


--
-- TOC entry 232 (class 1259 OID 16535)
-- Name: tb_workout_exercises; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_workout_exercises (
    id_we integer NOT NULL,
    id_workout integer,
    id_ex integer,
    sets integer DEFAULT 0,
    reps integer DEFAULT 0
);


ALTER TABLE public.tb_workout_exercises OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16534)
-- Name: tb_workout_exercises_id_we_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_workout_exercises_id_we_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_workout_exercises_id_we_seq OWNER TO postgres;

--
-- TOC entry 5010 (class 0 OID 0)
-- Dependencies: 231
-- Name: tb_workout_exercises_id_we_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_workout_exercises_id_we_seq OWNED BY public.tb_workout_exercises.id_we;


--
-- TOC entry 230 (class 1259 OID 16526)
-- Name: tb_workouts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tb_workouts (
    id_workout integer NOT NULL,
    name_workout character varying(255) NOT NULL
);


ALTER TABLE public.tb_workouts OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16525)
-- Name: tb_workouts_id_workout_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tb_workouts_id_workout_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tb_workouts_id_workout_seq OWNER TO postgres;

--
-- TOC entry 5011 (class 0 OID 0)
-- Dependencies: 229
-- Name: tb_workouts_id_workout_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tb_workouts_id_workout_seq OWNED BY public.tb_workouts.id_workout;


--
-- TOC entry 227 (class 1259 OID 16515)
-- Name: td_feedback_id_fb_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.td_feedback_id_fb_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.td_feedback_id_fb_seq OWNER TO postgres;

--
-- TOC entry 5012 (class 0 OID 0)
-- Dependencies: 227
-- Name: td_feedback_id_fb_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.td_feedback_id_fb_seq OWNED BY public.tb_feedback.id_fb;


--
-- TOC entry 4794 (class 2604 OID 16404)
-- Name: tb_exercises id_ex; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_exercises ALTER COLUMN id_ex SET DEFAULT nextval('public.tb_exercises_id_ex_seq'::regclass);


--
-- TOC entry 4801 (class 2604 OID 16558)
-- Name: tb_favorite_workouts id_fw; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_favorite_workouts ALTER COLUMN id_fw SET DEFAULT nextval('public.tb_favorite_workouts_id_fw_seq'::regclass);


--
-- TOC entry 4796 (class 2604 OID 16519)
-- Name: tb_feedback id_fb; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_feedback ALTER COLUMN id_fb SET DEFAULT nextval('public.td_feedback_id_fb_seq'::regclass);


--
-- TOC entry 4793 (class 2604 OID 16393)
-- Name: tb_muscle_groups id_m_g; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_muscle_groups ALTER COLUMN id_m_g SET DEFAULT nextval('public.tb_muscle_groups_id_m_g_seq'::regclass);


--
-- TOC entry 4795 (class 2604 OID 16426)
-- Name: tb_user id_user; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_user ALTER COLUMN id_user SET DEFAULT nextval('public.tb_user_id_user_seq'::regclass);


--
-- TOC entry 4798 (class 2604 OID 16538)
-- Name: tb_workout_exercises id_we; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_workout_exercises ALTER COLUMN id_we SET DEFAULT nextval('public.tb_workout_exercises_id_we_seq'::regclass);


--
-- TOC entry 4797 (class 2604 OID 16529)
-- Name: tb_workouts id_workout; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_workouts ALTER COLUMN id_workout SET DEFAULT nextval('public.tb_workouts_id_workout_seq'::regclass);


--
-- TOC entry 4987 (class 0 OID 16401)
-- Dependencies: 222
-- Data for Name: tb_exercises; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tb_exercises VALUES (1, 2, 'Становая тяга', 'начните с прямой спины и сведенных лопаток, подъем выполняйте за счет ног и ягодиц, а гриф держите максимально близко к ногам');
INSERT INTO public.tb_exercises VALUES (2, 5, 'Жим штанги лёжа', 'Лягте на скамью, сведите лопатки и упритесь ногами в пол, затем снимите штангу с упоров. На вдохе плавно опустите штангу к нижней части грудной клетки, а на выдохе мощно выжмите её вверх до полного выпрямления локтей');
INSERT INTO public.tb_exercises VALUES (3, 3, 'Приседания со штангой', 'Штанга на трапеции, взгляд вперед. На вдохе отводите таз назад и сгибайте колени до параллели бедра с полом, держа спину ровно. Колени не должны выходить за носки. На выдохе мощно вставайте, упираясь пятками в пол. Движение плавное и подконтрольное');
INSERT INTO public.tb_exercises VALUES (4, 2, 'Подтягивания', 'Подтягивания выполняются из положения полного виса на перекладине с прямыми руками. На выдохе плавно и подконтрольно поднимаете тело вверх, стремясь подбородком пересечь уровень турника. Затем, на вдохе, медленно и без рывков опускаетесь обратно');
INSERT INTO public.tb_exercises VALUES (5, 3, 'Жим ногами', 'Спина прижата к спинке. Стопы на середине платформы, на ширине плеч. На вдохе медленно опускайте платформу до 90 градусов, не отрывая поясницу. На выдохе мощно выжимайте вверх, не блокируя колени');


--
-- TOC entry 4990 (class 0 OID 16434)
-- Dependencies: 225
-- Data for Name: tb_favorite_exercises; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tb_favorite_exercises VALUES (2, 1, '');
INSERT INTO public.tb_favorite_exercises VALUES (3, 2, 'Самое любимое упражнение для прокачки нижней части тела');
INSERT INTO public.tb_favorite_exercises VALUES (4, 3, 'Подтягивания хорошо укрепляют спину');
INSERT INTO public.tb_favorite_exercises VALUES (4, 4, '');
INSERT INTO public.tb_favorite_exercises VALUES (5, 5, 'Безопасное и эффективное упражнение');
INSERT INTO public.tb_favorite_exercises VALUES (4, 6, 'good');
INSERT INTO public.tb_favorite_exercises VALUES (5, 7, '');
INSERT INTO public.tb_favorite_exercises VALUES (2, 7, 'Это упражнение хорошо развивает грудные мышцы');
INSERT INTO public.tb_favorite_exercises VALUES (3, 9, '');


--
-- TOC entry 4999 (class 0 OID 16555)
-- Dependencies: 234
-- Data for Name: tb_favorite_workouts; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tb_favorite_workouts VALUES (4, 6, 4, 'new');
INSERT INTO public.tb_favorite_workouts VALUES (12, 7, 12, 'Любимая тренировка на ноги');
INSERT INTO public.tb_favorite_workouts VALUES (13, 7, 13, '');
INSERT INTO public.tb_favorite_workouts VALUES (14, 9, 14, '');


--
-- TOC entry 4993 (class 0 OID 16516)
-- Dependencies: 228
-- Data for Name: tb_feedback; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tb_feedback VALUES (1, 'THE_NEWWW', 'THEEEEE_NEEEEW@example.com', 'Problem exists');
INSERT INTO public.tb_feedback VALUES (2, 'Someone', 'Someone@example.com', 'Something');
INSERT INTO public.tb_feedback VALUES (3, 'Test', 'test@example.com', 'test');
INSERT INTO public.tb_feedback VALUES (4, 'New', 'new@example.ru', 'new');


--
-- TOC entry 4985 (class 0 OID 16390)
-- Dependencies: 220
-- Data for Name: tb_muscle_groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tb_muscle_groups VALUES (1, 'Кор');
INSERT INTO public.tb_muscle_groups VALUES (2, 'Спина');
INSERT INTO public.tb_muscle_groups VALUES (3, 'Ноги');
INSERT INTO public.tb_muscle_groups VALUES (4, 'Руки');
INSERT INTO public.tb_muscle_groups VALUES (5, 'Грудь');
INSERT INTO public.tb_muscle_groups VALUES (6, 'Плечи');


--
-- TOC entry 4991 (class 0 OID 16451)
-- Dependencies: 226
-- Data for Name: tb_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tb_records VALUES (3, 2, 170);
INSERT INTO public.tb_records VALUES (1, 4, 270);
INSERT INTO public.tb_records VALUES (4, 3, 100);
INSERT INTO public.tb_records VALUES (5, 7, 850);
INSERT INTO public.tb_records VALUES (2, 9, 170);


--
-- TOC entry 4989 (class 0 OID 16423)
-- Dependencies: 224
-- Data for Name: tb_user; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tb_user VALUES (1, 'John', 'John_2000');
INSERT INTO public.tb_user VALUES (2, 'Nika', 'like_a_flower');
INSERT INTO public.tb_user VALUES (3, 'Ivan', 'RUSSIAN111');
INSERT INTO public.tb_user VALUES (4, 'Sean', '94239493249');
INSERT INTO public.tb_user VALUES (5, 'Peter', 'hardPaSsWoRd');
INSERT INTO public.tb_user VALUES (6, 'THE_NEW', '$2b$12$PPLRGjl6J0DeFWKu0imUV.M/oEQxhCTt5iqJX7jb2sO2VhHkAbc1W');
INSERT INTO public.tb_user VALUES (7, 'Test', '$2b$12$1gY27PdSrH1Mlm1DZMSaC.d.1cNuWwD2z7xwrF4rkootsUuFRZ4eq');
INSERT INTO public.tb_user VALUES (8, 'NewTest', '$2b$12$3Y25e6DctpHaRaEJ7E8RveqozMLNikHQz0P2PGURXWMouS7e.zrOq');
INSERT INTO public.tb_user VALUES (9, 'Last', '$2b$12$VnNyTBCUDlGWbH17e1dJ0.DyLXBs6tMwUNr0n1THHdTpdXsR4wiqK');


--
-- TOC entry 4997 (class 0 OID 16535)
-- Dependencies: 232
-- Data for Name: tb_workout_exercises; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tb_workout_exercises VALUES (1, 1, 2, 12, 5);
INSERT INTO public.tb_workout_exercises VALUES (2, 1, 4, 8, 4);
INSERT INTO public.tb_workout_exercises VALUES (3, 2, 2, 0, 0);
INSERT INTO public.tb_workout_exercises VALUES (4, 3, 5, 1, 1);
INSERT INTO public.tb_workout_exercises VALUES (5, 4, 5, 5, 12);
INSERT INTO public.tb_workout_exercises VALUES (6, 4, 1, 4, 12);
INSERT INTO public.tb_workout_exercises VALUES (7, 5, 5, 5, 12);
INSERT INTO public.tb_workout_exercises VALUES (8, 5, 1, 4, 12);
INSERT INTO public.tb_workout_exercises VALUES (9, 6, 5, 5, 12);
INSERT INTO public.tb_workout_exercises VALUES (10, 7, 2, 5, 12);
INSERT INTO public.tb_workout_exercises VALUES (11, 8, 5, 5, 15);
INSERT INTO public.tb_workout_exercises VALUES (12, 8, 3, 4, 12);
INSERT INTO public.tb_workout_exercises VALUES (13, 9, 2, 1, 12);
INSERT INTO public.tb_workout_exercises VALUES (14, 10, 2, 4, 12);
INSERT INTO public.tb_workout_exercises VALUES (15, 11, 2, 4, 12);
INSERT INTO public.tb_workout_exercises VALUES (16, 12, 5, 4, 12);
INSERT INTO public.tb_workout_exercises VALUES (17, 12, 3, 5, 5);
INSERT INTO public.tb_workout_exercises VALUES (18, 13, 4, 4, 12);
INSERT INTO public.tb_workout_exercises VALUES (19, 13, 2, 5, 8);
INSERT INTO public.tb_workout_exercises VALUES (20, 13, 1, 5, 8);
INSERT INTO public.tb_workout_exercises VALUES (21, 14, 4, 6, 12);
INSERT INTO public.tb_workout_exercises VALUES (22, 14, 1, 6, 8);


--
-- TOC entry 4995 (class 0 OID 16526)
-- Dependencies: 230
-- Data for Name: tb_workouts; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tb_workouts VALUES (1, 'Casual');
INSERT INTO public.tb_workouts VALUES (2, '---');
INSERT INTO public.tb_workouts VALUES (3, '1');
INSERT INTO public.tb_workouts VALUES (4, 'Machine');
INSERT INTO public.tb_workouts VALUES (5, 'Machine');
INSERT INTO public.tb_workouts VALUES (6, 'Unusual');
INSERT INTO public.tb_workouts VALUES (7, 'Unusual');
INSERT INTO public.tb_workouts VALUES (8, 'Test');
INSERT INTO public.tb_workouts VALUES (9, '13');
INSERT INTO public.tb_workouts VALUES (10, 'New');
INSERT INTO public.tb_workouts VALUES (11, 'Tets');
INSERT INTO public.tb_workouts VALUES (12, 'LegsWorkout');
INSERT INTO public.tb_workouts VALUES (13, 'New');
INSERT INTO public.tb_workouts VALUES (14, 'Back');


--
-- TOC entry 5013 (class 0 OID 0)
-- Dependencies: 221
-- Name: tb_exercises_id_ex_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_exercises_id_ex_seq', 5, true);


--
-- TOC entry 5014 (class 0 OID 0)
-- Dependencies: 233
-- Name: tb_favorite_workouts_id_fw_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_favorite_workouts_id_fw_seq', 14, true);


--
-- TOC entry 5015 (class 0 OID 0)
-- Dependencies: 219
-- Name: tb_muscle_groups_id_m_g_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_muscle_groups_id_m_g_seq', 6, true);


--
-- TOC entry 5016 (class 0 OID 0)
-- Dependencies: 223
-- Name: tb_user_id_user_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_user_id_user_seq', 9, true);


--
-- TOC entry 5017 (class 0 OID 0)
-- Dependencies: 231
-- Name: tb_workout_exercises_id_we_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_workout_exercises_id_we_seq', 22, true);


--
-- TOC entry 5018 (class 0 OID 0)
-- Dependencies: 229
-- Name: tb_workouts_id_workout_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tb_workouts_id_workout_seq', 14, true);


--
-- TOC entry 5019 (class 0 OID 0)
-- Dependencies: 227
-- Name: td_feedback_id_fb_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.td_feedback_id_fb_seq', 4, true);


--
-- TOC entry 4807 (class 2606 OID 16414)
-- Name: tb_exercises tb_exercises_name_ex_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_exercises
    ADD CONSTRAINT tb_exercises_name_ex_key UNIQUE (name_ex);


--
-- TOC entry 4809 (class 2606 OID 16412)
-- Name: tb_exercises tb_exercises_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_exercises
    ADD CONSTRAINT tb_exercises_pkey PRIMARY KEY (id_ex);


--
-- TOC entry 4811 (class 2606 OID 16416)
-- Name: tb_exercises tb_exercises_technique_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_exercises
    ADD CONSTRAINT tb_exercises_technique_key UNIQUE (technique);


--
-- TOC entry 4817 (class 2606 OID 16440)
-- Name: tb_favorite_exercises tb_favorite_exercises_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_favorite_exercises
    ADD CONSTRAINT tb_favorite_exercises_pkey PRIMARY KEY (id_ex, id_user);


--
-- TOC entry 4827 (class 2606 OID 16561)
-- Name: tb_favorite_workouts tb_favorite_workouts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_favorite_workouts
    ADD CONSTRAINT tb_favorite_workouts_pkey PRIMARY KEY (id_fw);


--
-- TOC entry 4803 (class 2606 OID 16399)
-- Name: tb_muscle_groups tb_muscle_groups_name_m_g_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_muscle_groups
    ADD CONSTRAINT tb_muscle_groups_name_m_g_key UNIQUE (name_m_g);


--
-- TOC entry 4805 (class 2606 OID 16397)
-- Name: tb_muscle_groups tb_muscle_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_muscle_groups
    ADD CONSTRAINT tb_muscle_groups_pkey PRIMARY KEY (id_m_g);


--
-- TOC entry 4819 (class 2606 OID 16457)
-- Name: tb_records tb_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_records
    ADD CONSTRAINT tb_records_pkey PRIMARY KEY (id_ex, id_user);


--
-- TOC entry 4813 (class 2606 OID 16433)
-- Name: tb_user tb_user_name_user_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_user
    ADD CONSTRAINT tb_user_name_user_key UNIQUE (name_user);


--
-- TOC entry 4815 (class 2606 OID 16431)
-- Name: tb_user tb_user_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_user
    ADD CONSTRAINT tb_user_pkey PRIMARY KEY (id_user);


--
-- TOC entry 4825 (class 2606 OID 16543)
-- Name: tb_workout_exercises tb_workout_exercises_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_workout_exercises
    ADD CONSTRAINT tb_workout_exercises_pkey PRIMARY KEY (id_we);


--
-- TOC entry 4823 (class 2606 OID 16533)
-- Name: tb_workouts tb_workouts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_workouts
    ADD CONSTRAINT tb_workouts_pkey PRIMARY KEY (id_workout);


--
-- TOC entry 4821 (class 2606 OID 16524)
-- Name: tb_feedback td_feedback_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_feedback
    ADD CONSTRAINT td_feedback_pkey PRIMARY KEY (id_fb);


--
-- TOC entry 4828 (class 2606 OID 16417)
-- Name: tb_exercises tb_exercises_id_m_g_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_exercises
    ADD CONSTRAINT tb_exercises_id_m_g_fkey FOREIGN KEY (id_m_g) REFERENCES public.tb_muscle_groups(id_m_g);


--
-- TOC entry 4829 (class 2606 OID 16441)
-- Name: tb_favorite_exercises tb_favorite_exercises_id_ex_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_favorite_exercises
    ADD CONSTRAINT tb_favorite_exercises_id_ex_fkey FOREIGN KEY (id_ex) REFERENCES public.tb_exercises(id_ex);


--
-- TOC entry 4830 (class 2606 OID 16446)
-- Name: tb_favorite_exercises tb_favorite_exercises_id_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_favorite_exercises
    ADD CONSTRAINT tb_favorite_exercises_id_user_fkey FOREIGN KEY (id_user) REFERENCES public.tb_user(id_user);


--
-- TOC entry 4835 (class 2606 OID 16562)
-- Name: tb_favorite_workouts tb_favorite_workouts_id_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_favorite_workouts
    ADD CONSTRAINT tb_favorite_workouts_id_user_fkey FOREIGN KEY (id_user) REFERENCES public.tb_user(id_user);


--
-- TOC entry 4836 (class 2606 OID 16567)
-- Name: tb_favorite_workouts tb_favorite_workouts_id_workout_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_favorite_workouts
    ADD CONSTRAINT tb_favorite_workouts_id_workout_fkey FOREIGN KEY (id_workout) REFERENCES public.tb_workouts(id_workout) ON DELETE CASCADE;


--
-- TOC entry 4831 (class 2606 OID 16458)
-- Name: tb_records tb_records_id_ex_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_records
    ADD CONSTRAINT tb_records_id_ex_fkey FOREIGN KEY (id_ex) REFERENCES public.tb_exercises(id_ex);


--
-- TOC entry 4832 (class 2606 OID 16463)
-- Name: tb_records tb_records_id_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_records
    ADD CONSTRAINT tb_records_id_user_fkey FOREIGN KEY (id_user) REFERENCES public.tb_user(id_user);


--
-- TOC entry 4833 (class 2606 OID 16549)
-- Name: tb_workout_exercises tb_workout_exercises_id_ex_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_workout_exercises
    ADD CONSTRAINT tb_workout_exercises_id_ex_fkey FOREIGN KEY (id_ex) REFERENCES public.tb_exercises(id_ex);


--
-- TOC entry 4834 (class 2606 OID 16544)
-- Name: tb_workout_exercises tb_workout_exercises_id_workout_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tb_workout_exercises
    ADD CONSTRAINT tb_workout_exercises_id_workout_fkey FOREIGN KEY (id_workout) REFERENCES public.tb_workouts(id_workout) ON DELETE CASCADE;


-- Completed on 2026-05-19 01:52:31

--
-- PostgreSQL database dump complete
--

\unrestrict yiDu3n72WBH1cA23MSs9FIgAXRKcJsQGc1poCSuwMXcZ5zuK6XmAgky7vt7eiEo

