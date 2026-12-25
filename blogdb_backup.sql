--
-- PostgreSQL database dump
--

\restrict ZjRsXIjE0WLg27niebxcu78fmtt5tEV4wCfQkvXdIaMDze8Vvh7ERXs2axBYP0M

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: blogs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.blogs (
    id integer NOT NULL,
    title character varying,
    content text
);


--
-- Name: blogs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.blogs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: blogs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.blogs_id_seq OWNED BY public.blogs.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(255) NOT NULL,
    password character varying(255) NOT NULL
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: blogs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blogs ALTER COLUMN id SET DEFAULT nextval('public.blogs_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: blogs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.blogs (id, title, content) FROM stdin;
2	itpoyotuyoiuyoiuiyotry	dhfdhsfkjhdskjfdksff
1	21323123123	sdadasdasdasdasd
3	qweqweqweqew	plpdsfpdsofklsdflknsdfjlnsdf
11	111111111111111111111111	sadsadasdasdsad
12	111111111111111111111111	sadsadasdasdsad
13	222222222222222222222222	sadsadasdasdsad
14	dasdasdas	1212321312
15	dasdasdas	1212321312
16	dasdasdas	1212321312
17	dasdasdas	1212321312
18	dasdasdas	1212321312
19	dasdasdas	1212321312
20	dasdasdas	1212321312
21	dasdasdas	1212321312
22	dasdasdas	1212321312
23	dasdasdas	1212321312
24	dasdasdas	1212321312
25	dasdasdas	1212321312
26	dasdasdas	1212321312
27	dasdasdas	1212321312
28	dasdasdas	1212321312
29	dasdasdas	1212321312
30	dasdasdas	1212321312
31	dasdasdas	1212321312
32	dasdasdas	1212321312
33	dasdasdas	1212321312
34	dasdasdas	1212321312
35	dasdasdas	1212321312
36	dasdasdas	1212321312
37	dasdasdas	1212321312
38	dasdasdas	1212321312
39	dasdasdas	1212321312
40	dasdasdas	1212321312
41	dasdasdas	1212321312
42	dasdasdas	1212321312
43	dasdasdas	1212321312
44	dasdasdas	1212321312
45	dasdasdas	1212321312
46	dasdasdas	1212321312
47	dasdasdas	1212321312
48	dasdasdas	1212321312
49	dasdasdas	1212321312
50	dasdasdas	1212321312
51	dasdasdas	1212321312
52	dasdasdas	1212321312
53	dasdasdas	1212321312
54	dasdasdas	1212321312
55	dasdasdas	1212321312
56	dasdasdas	1212321312
57	dasdasdas	1212321312
58	dasdasdas	1212321312
59	dasdasdas	1212321312
60	dasdasdas	1212321312
61	dasdasdas	1212321312
62	dasdasdas	1212321312
63	dasdasdas	1212321312
64	dasdasdas	1212321312
65	dasdasdas	1212321312
66	dasdasdas	1212321312
67	dasdasdas	1212321312
68	dasdasdas	1212321312
69	dasdasdas	1212321312
70	dasdasdas	1212321312
71	dasdasdas	1212321312
72	dasdasdas	1212321312
73	dasdasdas	1212321312
74	dasdasdas	1212321312
75	dasdasdas	1212321312
76	dasdasdas	1212321312
77	dasdasdas	1212321312
78	dasdasdas	1212321312
79	dasdasdas	1212321312
80	dasdasdas	1212321312
81	dasdasdas	1212321312
82	dasdasdas	1212321312
83	dasdasdas	1212321312
84	dasdasdas	1212321312
85	dasdasdas	1212321312
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, username, password) FROM stdin;
1	admin	admin123
\.


--
-- Name: blogs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.blogs_id_seq', 85, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 1, true);


--
-- Name: blogs blogs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.blogs
    ADD CONSTRAINT blogs_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: ix_blogs_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_blogs_id ON public.blogs USING btree (id);


--
-- PostgreSQL database dump complete
--

\unrestrict ZjRsXIjE0WLg27niebxcu78fmtt5tEV4wCfQkvXdIaMDze8Vvh7ERXs2axBYP0M

