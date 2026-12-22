--
-- PostgreSQL database dump
--

\restrict FIUtEiWsuZuHxFLYuA4VFwX7443MoWLTZuD2Chj8sRVNp7gew4ZYjOOgnhDCj6z

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- Name: _migrations; Type: TABLE; Schema: public; Owner: itbook
--

CREATE TABLE public._migrations (
    name text NOT NULL,
    applied_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public._migrations OWNER TO itbook;

--
-- Name: bookings; Type: TABLE; Schema: public; Owner: itbook
--

CREATE TABLE public.bookings (
    id integer NOT NULL,
    user_id integer NOT NULL,
    room_id integer NOT NULL,
    booking_date date NOT NULL,
    slot smallint NOT NULL,
    status text DEFAULT 'active'::text NOT NULL,
    purpose text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT bookings_slot_check CHECK (((slot >= 8) AND (slot <= 19))),
    CONSTRAINT bookings_status_check CHECK ((status = ANY (ARRAY['active'::text, 'cancelled'::text])))
);


ALTER TABLE public.bookings OWNER TO itbook;

--
-- Name: bookings_id_seq; Type: SEQUENCE; Schema: public; Owner: itbook
--

CREATE SEQUENCE public.bookings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bookings_id_seq OWNER TO itbook;

--
-- Name: bookings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itbook
--

ALTER SEQUENCE public.bookings_id_seq OWNED BY public.bookings.id;


--
-- Name: rooms; Type: TABLE; Schema: public; Owner: itbook
--

CREATE TABLE public.rooms (
    id integer NOT NULL,
    name text NOT NULL,
    capacity integer NOT NULL,
    floor integer DEFAULT 1 NOT NULL,
    description text DEFAULT ''::text NOT NULL,
    photo_path text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT rooms_capacity_check CHECK ((capacity > 0))
);


ALTER TABLE public.rooms OWNER TO itbook;

--
-- Name: rooms_id_seq; Type: SEQUENCE; Schema: public; Owner: itbook
--

CREATE SEQUENCE public.rooms_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rooms_id_seq OWNER TO itbook;

--
-- Name: rooms_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itbook
--

ALTER SEQUENCE public.rooms_id_seq OWNED BY public.rooms.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: itbook
--

CREATE TABLE public.users (
    id integer NOT NULL,
    email text NOT NULL,
    password_hash text NOT NULL,
    name text NOT NULL,
    role text DEFAULT 'user'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT users_role_check CHECK ((role = ANY (ARRAY['user'::text, 'admin'::text])))
);


ALTER TABLE public.users OWNER TO itbook;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: itbook
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO itbook;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: itbook
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: bookings id; Type: DEFAULT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public.bookings ALTER COLUMN id SET DEFAULT nextval('public.bookings_id_seq'::regclass);


--
-- Name: rooms id; Type: DEFAULT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public.rooms ALTER COLUMN id SET DEFAULT nextval('public.rooms_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: _migrations; Type: TABLE DATA; Schema: public; Owner: itbook
--

COPY public._migrations (name, applied_at) FROM stdin;
001_users.sql	2026-12-21 23:38:46.661679+07
002_rooms.sql	2026-12-21 23:38:46.694706+07
003_bookings.sql	2026-12-21 23:38:46.720058+07
\.


--
-- Data for Name: bookings; Type: TABLE DATA; Schema: public; Owner: itbook
--

COPY public.bookings (id, user_id, room_id, booking_date, slot, status, purpose, created_at) FROM stdin;
1	2	1	2026-12-21	10	active	Демо: проектная встреча	2026-12-21 23:38:47.65606+07
2	2	2	2026-12-21	12	active	Демо: консультация	2026-12-21 23:38:47.660248+07
3	2	5	2026-12-22	14	active	Демо: собеседование	2026-12-21 23:38:47.663786+07
5	18	51	2026-12-22	8	active		2026-12-22 01:25:42.200769+07
4	18	51	2026-12-23	10	cancelled	Проектная встреча	2026-12-22 01:25:41.865379+07
6	19	51	2026-12-23	10	cancelled		2026-12-22 01:25:42.353315+07
\.


--
-- Data for Name: rooms; Type: TABLE DATA; Schema: public; Owner: itbook
--

COPY public.rooms (id, name, capacity, floor, description, photo_path, is_active, created_at) FROM stdin;
1	2-411	12	2	Лаборатория программирования	\N	t	2026-12-21 23:38:47.62465+07
2	2-412	8	2	Лаборатория сетей	\N	t	2026-12-21 23:38:47.628904+07
3	3-105	20	3	Лекционная аудитория	\N	t	2026-12-21 23:38:47.63128+07
4	3-210	10	3	Компьютерный класс	\N	t	2026-12-21 23:38:47.633878+07
5	Переговорная "Байкал"	6	2	Переговорная с экраном	\N	t	2026-12-21 23:38:47.636948+07
6	Переговорная "Обь"	4	2	Малая переговорная	\N	t	2026-12-21 23:38:47.639743+07
7	Коворкинг-зона	16	1	Открытая зона с рабочими местами	\N	t	2026-12-21 23:38:47.642493+07
8	Медиа-студия	5	1	Студия записи и подкастов	\N	t	2026-12-21 23:38:47.645623+07
9	TEST-m8ydoi-1exw	9	2	тестовая комната	\N	f	2026-12-21 23:39:52.48084+07
10	TEST-m8ydoi-sckt	6	2	тестовая комната	\N	t	2026-12-21 23:39:52.658272+07
11	TEST-m8ydoi-lybk	6	2	тестовая комната	\N	t	2026-12-21 23:39:52.973197+07
12	TEST-m8ydoi-1z53	6	2	тестовая комната	\N	t	2026-12-21 23:39:53.110031+07
14	HACK	1	1		\N	t	2026-12-22 00:39:33.419161+07
13	HACKED	6	2	тестовая комната	\N	f	2026-12-22 00:39:33.378492+07
15	TEST-re0bcu-cdyf	6	2	тестовая комната	\N	t	2026-12-22 00:39:33.578031+07
40	TEST-7l06sv-8r1c	6	2	тестовая комната	\N	t	2026-12-22 01:06:17.501882+07
41	TEST-7l06sv-76bv	6	2	тестовая комната	\N	t	2026-12-22 01:06:17.699319+07
42	BOOK-h62i3c	6	2	тестовая комната	\N	t	2026-12-22 01:22:06.221807+07
51	BOOK-0oihgr	6	2	тестовая комната	\N	t	2026-12-22 01:25:41.578026+07
53	FILTER-0bv8sw-Beta	10	3	лаборатория beta	\N	t	2026-12-22 01:27:12.312306+07
52	FILTER-0bv8sw-Alpha	4	2	переговорная alpha	\N	f	2026-12-22 01:27:12.289463+07
79	FILTER-uxc4d7-Beta	10	3	лаборатория beta	\N	t	2026-12-22 02:04:35.658657+07
78	FILTER-uxc4d7-Alpha	4	2	переговорная alpha	\N	f	2026-12-22 02:04:35.619705+07
88	FILTER-lae8sh-Alpha	4	2	переговорная alpha	\N	t	2026-12-22 02:06:55.28596+07
89	FILTER-lae8sh-Beta	10	3	лаборатория beta	\N	t	2026-12-22 02:06:55.321505+07
98	FILTER-kq9aam-Alpha	4	2	переговорная alpha	\N	t	2026-12-22 02:09:09.214377+07
99	FILTER-kq9aam-Beta	10	3	лаборатория beta	\N	t	2026-12-22 02:09:09.23532+07
109	FILTER-mhg0hm-Beta	10	3	лаборатория beta	\N	t	2026-12-22 02:14:10.094229+07
108	FILTER-mhg0hm-Alpha	4	2	переговорная alpha	\N	f	2026-12-22 02:14:10.04524+07
119	FILTER-v5jlsm-Beta	10	3	лаборатория beta	\N	t	2026-12-22 02:17:02.015777+07
118	FILTER-v5jlsm-Alpha	4	2	переговорная alpha	\N	f	2026-12-22 02:17:01.98881+07
137	FILTER-dy05ai-Beta	10	3	лаборатория beta	\N	t	2026-12-22 15:58:14.416336+07
136	FILTER-dy05ai-Alpha	4	2	переговорная alpha	\N	f	2026-12-22 15:58:14.374526+07
139	FILTER-m60te6-Beta	10	3	лаборатория beta	\N	t	2026-12-22 16:08:26.864032+07
138	FILTER-m60te6-Alpha	4	2	переговорная alpha	\N	f	2026-12-22 16:08:26.842179+07
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: itbook
--

COPY public.users (id, email, password_hash, name, role, created_at) FROM stdin;
1	admin@ithub.local	$2a$10$TpYtOwQN2WGsL16bkmRWaeG51whP1yi4vW7lQoMCnr8ZGdIMQpmmC	Администратор	admin	2026-12-21 23:38:47.507553+07
2	user@ithub.local	$2a$10$kocQt1E74QzQTTYwfcsEkOYxmCxcyH/D2vfNIVv9JzdPEkUzP3zJe	Демо Пользователь	user	2026-12-21 23:38:47.61158+07
3	test-m8ydoi-reg@test.local	$2a$10$V0XA24TCsIRLaTsfnr3LyOjnVFObtRvPdSWtJXAEeh7ZGTsfzwAfu	Тест reg	user	2026-12-21 23:39:51.28343+07
4	test-m8ydoi-dup@test.local	$2a$10$CrRIa3J/DBi.BNfSVnCC8eL4lDE00Zgq0hGpveB0XhmDCR0WAs4Ja	Тест dup	user	2026-12-21 23:39:51.446742+07
5	test-m8ydoi-me@test.local	$2a$10$9lHgZVS4UOtM6kEGujrY5OJWz.GVHWmyFmQYl2sMg0CCbYJlhrmBu	Тест me	user	2026-12-21 23:39:52.072313+07
6	test-re0bcu-guard@test.local	$2a$10$OU15LX7KQb2GMyrmnqTCq.ewNZOd98lpMg.TGzcMnYJhmiBcUNWdC	Тест guard	user	2026-12-22 00:39:33.344608+07
13	test-7l06sv-guard@test.local	$2a$10$wdv4YxkoRt/5hMiM8SJLBeKnUXA.A8H1GMqsvlGktqEP6Faq.d0Oq	Тест guard	user	2026-12-22 01:06:17.471585+07
14	test-h62i3c-booka@test.local	$2a$10$/Bov601kUkouDVFhfKfUieuIJObtMFaul7pnXWfrsc80QhRUuG22.	Тест bookA	user	2026-12-22 01:22:06.089665+07
15	test-h62i3c-bookb@test.local	$2a$10$YuJnajJth2Y94/2VByGVnueeEM0t7kN9hHCYTKT6UrYeDNG2T.dHK	Тест bookB	user	2026-12-22 01:22:06.205842+07
18	test-0oihgr-booka@test.local	$2a$10$vD46rGgnOv3REwcRD0lzL.Z6fFF2Os/9zM5m0furJ5ZSic9hcD9fO	Тест bookA	user	2026-12-22 01:25:41.128989+07
19	test-0oihgr-bookb@test.local	$2a$10$4xQJQiBR99qp.TCWKMLYI.z18SmuH7B/EwCHA6uGe3J8oi7HESt2G	Тест bookB	user	2026-12-22 01:25:41.509096+07
\.


--
-- Name: bookings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itbook
--

SELECT pg_catalog.setval('public.bookings_id_seq', 6, true);


--
-- Name: rooms_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itbook
--

SELECT pg_catalog.setval('public.rooms_id_seq', 139, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: itbook
--

SELECT pg_catalog.setval('public.users_id_seq', 37, true);


--
-- Name: _migrations _migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public._migrations
    ADD CONSTRAINT _migrations_pkey PRIMARY KEY (name);


--
-- Name: bookings bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_pkey PRIMARY KEY (id);


--
-- Name: rooms rooms_name_key; Type: CONSTRAINT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public.rooms
    ADD CONSTRAINT rooms_name_key UNIQUE (name);


--
-- Name: rooms rooms_pkey; Type: CONSTRAINT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public.rooms
    ADD CONSTRAINT rooms_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: idx_bookings_user; Type: INDEX; Schema: public; Owner: itbook
--

CREATE INDEX idx_bookings_user ON public.bookings USING btree (user_id);


--
-- Name: uq_active_slot; Type: INDEX; Schema: public; Owner: itbook
--

CREATE UNIQUE INDEX uq_active_slot ON public.bookings USING btree (room_id, booking_date, slot) WHERE (status = 'active'::text);


--
-- Name: bookings bookings_room_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_room_id_fkey FOREIGN KEY (room_id) REFERENCES public.rooms(id);


--
-- Name: bookings bookings_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: itbook
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- PostgreSQL database dump complete
--

\unrestrict FIUtEiWsuZuHxFLYuA4VFwX7443MoWLTZuD2Chj8sRVNp7gew4ZYjOOgnhDCj6z

