--
-- PostgreSQL database dump
--

\restrict Cu0c9txfvuIXtLmzVjSFN8B1SkPRRbnlJAidHEUYkjQTLj1AQxbR9cILr8ks0t7

-- Dumped from database version 19.0 (Ubuntu 19.0-2.pgdg24.04+1)
-- Dumped by pg_dump version 19.0 (Ubuntu 19.0-2.pgdg24.04+1)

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

ALTER TABLE IF EXISTS ONLY public.telefone_veterinario DROP CONSTRAINT IF EXISTS telefone_veterinario_id_veterinario_fkey;
ALTER TABLE IF EXISTS ONLY public.telefone_responsavel DROP CONSTRAINT IF EXISTS telefone_responsavel_id_responsavel_fkey;
ALTER TABLE IF EXISTS ONLY public.telefone_adotante DROP CONSTRAINT IF EXISTS telefone_adotante_id_adotante_fkey;
ALTER TABLE IF EXISTS ONLY public.telefone_abrigo DROP CONSTRAINT IF EXISTS telefone_abrigo_id_abrigo_fkey;
ALTER TABLE IF EXISTS ONLY public.resgate DROP CONSTRAINT IF EXISTS resgate_id_responsavel_fkey;
ALTER TABLE IF EXISTS ONLY public.resgate DROP CONSTRAINT IF EXISTS resgate_id_animal_fkey;
ALTER TABLE IF EXISTS ONLY public.permanencia_abrigo DROP CONSTRAINT IF EXISTS permanencia_abrigo_id_animal_fkey;
ALTER TABLE IF EXISTS ONLY public.permanencia_abrigo DROP CONSTRAINT IF EXISTS permanencia_abrigo_id_abrigo_fkey;
ALTER TABLE IF EXISTS ONLY public.devolucao DROP CONSTRAINT IF EXISTS devolucao_id_adocao_fkey;
ALTER TABLE IF EXISTS ONLY public.atendimento_veterinario DROP CONSTRAINT IF EXISTS atendimento_veterinario_id_veterinario_fkey;
ALTER TABLE IF EXISTS ONLY public.atendimento_veterinario DROP CONSTRAINT IF EXISTS atendimento_veterinario_id_animal_fkey;
ALTER TABLE IF EXISTS ONLY public.adocao DROP CONSTRAINT IF EXISTS adocao_id_animal_fkey;
ALTER TABLE IF EXISTS ONLY public.adocao DROP CONSTRAINT IF EXISTS adocao_id_adotante_fkey;
ALTER TABLE IF EXISTS ONLY public.veterinario DROP CONSTRAINT IF EXISTS veterinario_pkey;
ALTER TABLE IF EXISTS ONLY public.veterinario DROP CONSTRAINT IF EXISTS veterinario_crmv_key;
ALTER TABLE IF EXISTS ONLY public.telefone_veterinario DROP CONSTRAINT IF EXISTS telefone_veterinario_pkey;
ALTER TABLE IF EXISTS ONLY public.telefone_responsavel DROP CONSTRAINT IF EXISTS telefone_responsavel_pkey;
ALTER TABLE IF EXISTS ONLY public.telefone_adotante DROP CONSTRAINT IF EXISTS telefone_adotante_pkey;
ALTER TABLE IF EXISTS ONLY public.telefone_abrigo DROP CONSTRAINT IF EXISTS telefone_abrigo_pkey;
ALTER TABLE IF EXISTS ONLY public.responsavel DROP CONSTRAINT IF EXISTS responsavel_pkey;
ALTER TABLE IF EXISTS ONLY public.responsavel DROP CONSTRAINT IF EXISTS responsavel_cpf_key;
ALTER TABLE IF EXISTS ONLY public.resgate DROP CONSTRAINT IF EXISTS resgate_pkey;
ALTER TABLE IF EXISTS ONLY public.permanencia_abrigo DROP CONSTRAINT IF EXISTS permanencia_abrigo_pkey;
ALTER TABLE IF EXISTS ONLY public.devolucao DROP CONSTRAINT IF EXISTS devolucao_pkey;
ALTER TABLE IF EXISTS ONLY public.devolucao DROP CONSTRAINT IF EXISTS devolucao_id_adocao_key;
ALTER TABLE IF EXISTS ONLY public.atendimento_veterinario DROP CONSTRAINT IF EXISTS atendimento_veterinario_pkey;
ALTER TABLE IF EXISTS ONLY public.animal DROP CONSTRAINT IF EXISTS animal_pkey;
ALTER TABLE IF EXISTS ONLY public.adotante DROP CONSTRAINT IF EXISTS adotante_pkey;
ALTER TABLE IF EXISTS ONLY public.adotante DROP CONSTRAINT IF EXISTS adotante_cpf_key;
ALTER TABLE IF EXISTS ONLY public.adocao DROP CONSTRAINT IF EXISTS adocao_pkey;
ALTER TABLE IF EXISTS ONLY public.abrigo DROP CONSTRAINT IF EXISTS abrigo_pkey;
DROP TABLE IF EXISTS public.veterinario;
DROP TABLE IF EXISTS public.telefone_veterinario;
DROP TABLE IF EXISTS public.telefone_responsavel;
DROP TABLE IF EXISTS public.telefone_adotante;
DROP TABLE IF EXISTS public.telefone_abrigo;
DROP TABLE IF EXISTS public.responsavel;
DROP TABLE IF EXISTS public.resgate;
DROP TABLE IF EXISTS public.permanencia_abrigo;
DROP TABLE IF EXISTS public.devolucao;
DROP TABLE IF EXISTS public.atendimento_veterinario;
DROP TABLE IF EXISTS public.animal;
DROP TABLE IF EXISTS public.adotante;
DROP TABLE IF EXISTS public.adocao;
DROP TABLE IF EXISTS public.abrigo;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: abrigo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.abrigo (
    id_abrigo integer NOT NULL,
    nome character varying(100) NOT NULL,
    rua character varying(100),
    numero integer,
    bairro character varying(50),
    cidade character varying(50),
    capacidade integer,
    email character varying(100)
);


--
-- Name: adocao; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.adocao (
    id_adocao integer NOT NULL,
    data_adocao date NOT NULL,
    observacoes text,
    id_animal integer NOT NULL,
    id_adotante integer NOT NULL
);


--
-- Name: adotante; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.adotante (
    id_adotante integer NOT NULL,
    cpf character varying(15) NOT NULL,
    nome character varying(100) NOT NULL,
    rua character varying(100),
    numero integer,
    bairro character varying(50),
    cidade character varying(50),
    cep character varying(20),
    email character varying(100)
);


--
-- Name: animal; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.animal (
    id_animal integer NOT NULL,
    nome character varying(100) NOT NULL,
    especie character varying(50) NOT NULL,
    raca character varying(50),
    sexo character(1),
    idade_aproximada integer,
    porte character varying(30),
    caracteristicas text,
    situacao_atual character varying(50) NOT NULL
);


--
-- Name: atendimento_veterinario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.atendimento_veterinario (
    id_atendimento integer NOT NULL,
    data_atendimento date NOT NULL,
    procedimento character varying(100) NOT NULL,
    diagnostico text,
    observacoes text,
    id_animal integer NOT NULL,
    id_veterinario integer NOT NULL
);


--
-- Name: devolucao; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.devolucao (
    id_devolucao integer NOT NULL,
    data_devolucao date NOT NULL,
    motivo text NOT NULL,
    situacao_pos_retorno character varying(100),
    id_adocao integer NOT NULL
);


--
-- Name: permanencia_abrigo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.permanencia_abrigo (
    id_permanencia integer NOT NULL,
    data_entrada date NOT NULL,
    data_saida date,
    id_animal integer NOT NULL,
    id_abrigo integer NOT NULL
);


--
-- Name: resgate; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resgate (
    id_resgate integer NOT NULL,
    data_resgate date NOT NULL,
    local_resgate character varying(150),
    situacao_encontrada character varying(100),
    id_animal integer NOT NULL,
    id_responsavel integer NOT NULL
);


--
-- Name: responsavel; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.responsavel (
    id_responsavel integer NOT NULL,
    cpf character varying(15) NOT NULL,
    nome character varying(100) NOT NULL,
    email character varying(100)
);


--
-- Name: telefone_abrigo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telefone_abrigo (
    id_abrigo integer NOT NULL,
    numero character varying(20) NOT NULL
);


--
-- Name: telefone_adotante; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telefone_adotante (
    id_adotante integer NOT NULL,
    numero character varying(20) NOT NULL
);


--
-- Name: telefone_responsavel; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telefone_responsavel (
    id_responsavel integer NOT NULL,
    numero character varying(20) NOT NULL
);


--
-- Name: telefone_veterinario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.telefone_veterinario (
    id_veterinario integer NOT NULL,
    numero character varying(20) NOT NULL
);


--
-- Name: veterinario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.veterinario (
    id_veterinario integer NOT NULL,
    crmv character varying(20) NOT NULL,
    nome character varying(100) NOT NULL,
    email character varying(100)
);


--
-- Data for Name: abrigo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.abrigo (id_abrigo, nome, rua, numero, bairro, cidade, capacidade, email) FROM stdin;
1	Arca de Noé - Unidade 1	Av. Plácido Castelo	506	Centro	Quixadá	82	siqueirayan@dias.br
2	Acolhe Bicho - Unidade 2	Av. Washington Soares	193	Combate	Sobral	51	melinaporto@correia.br
3	Lar dos Focinhos - Unidade 3	Rua José de Alencar	1155	Planalto Universitário	Iguatu	81	xmendes@mendes.com
4	Instituto Protege - Unidade 4	Rua Tenente Cravo	1352	Baviera	Baturité	41	maria-helena32@borges.br
5	Abrigo São Lázaro - Unidade 5	Av. Bezerra de Menezes	162	Baviera	Juazeiro do Norte	135	isismendonca@camargo.net
6	Arca de Noé - Unidade 6	Rua Tenente Cravo	315	Benfica	Sobral	93	manuelada-mata@vieira.com
7	Cão Feliz - Unidade 7	Av. Plácido Castelo	294	Centro	Crato	41	pietro09@da.com
8	Arca de Noé - Unidade 8	Rua Tenente Cravo	867	Benfica	Iguatu	40	ana-luizacostela@da.net
9	Amor em Patas - Unidade 9	Av. Plácido Castelo	1341	Aldeota	Juazeiro do Norte	44	francisco83@porto.com.br
10	Acolhe Bicho - Unidade 10	Rua José de Alencar	632	Baviera	Quixeramobim	125	maria-julia44@viana.edu.br
11	Cão Feliz - Unidade 11	Av. Plácido Castelo	68	Benfica	Sobral	121	kgoncalves@barbosa.com
12	Arca de Noé - Unidade 12	Av. Washington Soares	208	Planalto Universitário	Baturité	126	kaique04@goncalves.com
13	Refúgio Animal - Unidade 13	Av. Washington Soares	1039	Combate	Fortaleza	38	zcirino@nogueira.net
14	Refúgio Animal - Unidade 14	Av. Plácido Castelo	1265	Aldeota	Sobral	82	dante27@aragao.br
15	Instituto Protege - Unidade 15	Av. Plácido Castelo	919	Aldeota	Sobral	78	valentinavasconcelos@fogaca.com.br
16	Abrigo São Lázaro - Unidade 16	Rua 13 de Maio	1212	Campo Novo	Fortaleza	59	liz05@borges.com.br
17	Patas Solidárias - Unidade 17	Rua 13 de Maio	149	Meireles	Quixeramobim	86	cauaalmeida@machado.org
18	Arca de Noé - Unidade 18	Rua Tenente Cravo	619	Aldeota	Baturité	124	xduarte@machado.com.br
19	Amor em Patas - Unidade 19	Rua 13 de Maio	971	Aldeota	Iguatu	134	luccacostela@moreira.edu.br
20	Refúgio Animal - Unidade 20	Av. Plácido Castelo	1264	Centro	Juazeiro do Norte	57	calebesa@cassiano.br
21	Instituto Protege - Unidade 21	Rua Tenente Cravo	836	Planalto Universitário	Iguatu	51	bernardo89@camara.com.br
22	SOS Patas - Unidade 22	Rua José de Alencar	798	Baviera	Iguatu	112	oliver05@sales.com
23	Cão Feliz - Unidade 23	Rua 13 de Maio	435	Aldeota	Crato	118	joao-pedromacedo@duarte.net
24	Instituto Protege - Unidade 24	Av. Bezerra de Menezes	936	Planalto Universitário	Sobral	95	ana-livia83@da.br
25	Instituto Protege - Unidade 25	Av. Plácido Castelo	1282	Planalto Universitário	Quixeramobim	51	ana-liz51@siqueira.com.br
26	Acolhe Bicho - Unidade 26	Rua Tenente Cravo	1198	Baviera	Baturité	78	mateus92@martins.com.br
27	Arca de Noé - Unidade 27	Rua Tenente Cravo	131	Aldeota	Quixadá	132	joanaborges@sales.net
28	Amor em Patas - Unidade 28	Av. Washington Soares	701	Aldeota	Crato	58	rezendethales@fonseca.com
29	Cão Feliz - Unidade 29	Av. Washington Soares	594	Benfica	Iguatu	126	amoraes@monteiro.edu.br
30	Acolhe Bicho - Unidade 30	Av. Washington Soares	461	Centro	Crato	97	uaragao@rodrigues.edu.br
31	Acolhe Bicho - Unidade 31	Rua 13 de Maio	1285	Benfica	Juazeiro do Norte	101	maria-juliaguerra@casa.net
32	Amor em Patas - Unidade 32	Rua 13 de Maio	739	Centro	Fortaleza	60	carolinemelo@sales.net
33	Lar dos Focinhos - Unidade 33	Rua José de Alencar	1014	Meireles	Baturité	134	uandrade@correia.com
34	Refúgio Animal - Unidade 34	Rua 13 de Maio	1060	Planalto Universitário	Iguatu	33	nunescalebe@castro.br
35	Cão Feliz - Unidade 35	Av. Plácido Castelo	217	Campo Novo	Juazeiro do Norte	80	icamara@da.com.br
36	SOS Patas - Unidade 36	Rua 13 de Maio	1241	Benfica	Fortaleza	83	beatriz27@camara.br
37	Lar dos Focinhos - Unidade 37	Av. Bezerra de Menezes	646	Centro	Fortaleza	143	da-matanoah@aparecida.com.br
38	SOS Patas - Unidade 38	Av. Bezerra de Menezes	1359	Baviera	Baturité	110	mendoncalevi@borges.org
39	Acolhe Bicho - Unidade 39	Av. Plácido Castelo	1328	Campo Novo	Juazeiro do Norte	141	luccafarias@duarte.com
40	Cão Feliz - Unidade 40	Rua 13 de Maio	708	Baviera	Fortaleza	41	vramos@guerra.br
41	Patas Solidárias - Unidade 41	Rua José de Alencar	315	Combate	Baturité	139	leandro60@novais.gov.br
42	SOS Patas - Unidade 42	Av. Washington Soares	877	Baviera	Fortaleza	32	mouranicole@nogueira.com.br
43	Arca de Noé - Unidade 43	Rua 13 de Maio	138	Combate	Baturité	37	rafaelacamara@pastor.com
44	Arca de Noé - Unidade 44	Rua 13 de Maio	729	Campo Novo	Quixadá	82	cmelo@camara.br
45	Refúgio Animal - Unidade 45	Rua 13 de Maio	1321	Campo Novo	Quixeramobim	121	melina06@campos.gov.br
46	Cão Feliz - Unidade 46	Av. Washington Soares	518	Meireles	Fortaleza	74	ymendes@da.br
47	Refúgio Animal - Unidade 47	Av. Plácido Castelo	300	Aldeota	Quixeramobim	129	pmoraes@lopes.edu.br
48	Acolhe Bicho - Unidade 48	Av. Plácido Castelo	1433	Planalto Universitário	Iguatu	149	martinsmaria@santos.com
49	SOS Patas - Unidade 49	Rua 13 de Maio	1307	Campo Novo	Quixeramobim	70	amandacardoso@gomes.gov.br
50	Acolhe Bicho - Unidade 50	Av. Washington Soares	1194	Aldeota	Juazeiro do Norte	124	ysampaio@cirino.gov.br
51	Amor em Patas - Unidade 51	Av. Washington Soares	381	Meireles	Quixeramobim	34	lunafarias@souza.br
52	Cão Feliz - Unidade 52	Av. Washington Soares	525	Combate	Quixeramobim	82	guilherme54@melo.gov.br
53	Instituto Protege - Unidade 53	Rua José de Alencar	1459	Combate	Sobral	75	pedro-henriqueporto@marques.com.br
54	Cão Feliz - Unidade 54	Av. Bezerra de Menezes	553	Aldeota	Fortaleza	141	laviniarios@rodrigues.com.br
55	Amor em Patas - Unidade 55	Rua José de Alencar	13	Planalto Universitário	Iguatu	119	arthurviana@da.br
56	Patas Solidárias - Unidade 56	Rua Tenente Cravo	1316	Campo Novo	Iguatu	81	novaisfrancisco@montenegro.net
57	Acolhe Bicho - Unidade 57	Av. Washington Soares	955	Meireles	Fortaleza	77	melostella@aragao.com
58	Acolhe Bicho - Unidade 58	Rua Tenente Cravo	937	Benfica	Crato	75	henry-gabriel53@caldeira.edu.br
59	Abrigo São Lázaro - Unidade 59	Av. Bezerra de Menezes	801	Benfica	Quixeramobim	130	dalmeida@da.com.br
60	Arca de Noé - Unidade 60	Av. Plácido Castelo	747	Meireles	Baturité	35	enzo-gabrielmarques@leao.br
61	Amor em Patas - Unidade 61	Av. Plácido Castelo	1462	Aldeota	Quixadá	44	cirinomaysa@freitas.br
62	Patas Solidárias - Unidade 62	Rua 13 de Maio	545	Meireles	Quixeramobim	147	hduarte@das.com.br
63	Instituto Protege - Unidade 63	Av. Plácido Castelo	432	Planalto Universitário	Quixadá	39	ucardoso@aparecida.com
64	Lar dos Focinhos - Unidade 64	Rua José de Alencar	111	Benfica	Baturité	43	carvalhodante@gomes.br
65	Amor em Patas - Unidade 65	Av. Washington Soares	1067	Centro	Quixeramobim	46	acostela@ribeiro.br
66	SOS Patas - Unidade 66	Rua 13 de Maio	479	Campo Novo	Fortaleza	146	nlima@barbosa.br
67	SOS Patas - Unidade 67	Av. Plácido Castelo	1216	Meireles	Quixadá	47	mteixeira@lima.edu.br
68	Arca de Noé - Unidade 68	Av. Washington Soares	59	Aldeota	Crato	148	nunesolivia@alves.gov.br
69	Patas Solidárias - Unidade 69	Av. Washington Soares	1395	Combate	Juazeiro do Norte	149	maria-julianunes@da.gov.br
70	Abrigo São Lázaro - Unidade 70	Rua 13 de Maio	648	Baviera	Quixeramobim	111	icastro@fogaca.com.br
71	Cão Feliz - Unidade 71	Rua José de Alencar	1252	Meireles	Quixadá	38	aparecidathiago@camargo.com.br
72	Arca de Noé - Unidade 72	Av. Washington Soares	854	Combate	Baturité	111	agatha07@jesus.br
73	Refúgio Animal - Unidade 73	Av. Plácido Castelo	598	Campo Novo	Sobral	85	brayan43@da.org
74	Lar dos Focinhos - Unidade 74	Av. Bezerra de Menezes	956	Baviera	Juazeiro do Norte	71	cassianoclara@brito.com
75	Refúgio Animal - Unidade 75	Rua Tenente Cravo	614	Centro	Fortaleza	54	plopes@dias.net
76	Arca de Noé - Unidade 76	Rua 13 de Maio	167	Benfica	Crato	39	henry90@melo.com
77	Abrigo São Lázaro - Unidade 77	Av. Bezerra de Menezes	1191	Campo Novo	Quixeramobim	100	fjesus@mendes.org
78	Lar dos Focinhos - Unidade 78	Rua José de Alencar	706	Aldeota	Fortaleza	68	lsales@goncalves.gov.br
79	Cão Feliz - Unidade 79	Av. Washington Soares	237	Campo Novo	Juazeiro do Norte	89	heloisasampaio@da.com
80	Cão Feliz - Unidade 80	Av. Bezerra de Menezes	291	Baviera	Sobral	54	pviana@machado.edu.br
81	Cão Feliz - Unidade 81	Av. Bezerra de Menezes	1409	Campo Novo	Crato	62	vda-rosa@oliveira.gov.br
82	Amor em Patas - Unidade 82	Rua Tenente Cravo	974	Benfica	Juazeiro do Norte	54	agatharibeiro@sales.br
83	Refúgio Animal - Unidade 83	Av. Bezerra de Menezes	980	Campo Novo	Sobral	109	joao-felipecavalcante@alves.gov.br
84	Instituto Protege - Unidade 84	Av. Washington Soares	110	Benfica	Juazeiro do Norte	122	ravi51@lima.com.br
85	Instituto Protege - Unidade 85	Rua 13 de Maio	1310	Centro	Quixeramobim	49	da-matamatteo@costela.edu.br
86	Instituto Protege - Unidade 86	Rua 13 de Maio	814	Campo Novo	Juazeiro do Norte	69	macedoleonardo@guerra.net
87	SOS Patas - Unidade 87	Av. Bezerra de Menezes	1398	Meireles	Fortaleza	91	helena81@cavalcanti.com
88	Patas Solidárias - Unidade 88	Av. Bezerra de Menezes	621	Baviera	Quixadá	148	da-luznatalia@araujo.br
89	SOS Patas - Unidade 89	Av. Bezerra de Menezes	900	Campo Novo	Juazeiro do Norte	113	alicemendes@fonseca.net
90	Lar dos Focinhos - Unidade 90	Av. Washington Soares	33	Centro	Iguatu	55	andradeclarice@cirino.gov.br
91	Abrigo São Lázaro - Unidade 91	Rua Tenente Cravo	662	Campo Novo	Quixeramobim	93	upires@freitas.br
92	Cão Feliz - Unidade 92	Rua 13 de Maio	1408	Benfica	Juazeiro do Norte	35	natalia87@andrade.com
93	Patas Solidárias - Unidade 93	Rua Tenente Cravo	1189	Combate	Baturité	118	montenegroguilherme@carvalho.com
94	Acolhe Bicho - Unidade 94	Av. Plácido Castelo	1290	Benfica	Iguatu	55	pimentanoah@lopes.com.br
95	Cão Feliz - Unidade 95	Av. Bezerra de Menezes	1146	Benfica	Crato	98	melina71@da.com
96	SOS Patas - Unidade 96	Rua Tenente Cravo	1336	Centro	Crato	89	yramos@andrade.br
97	Abrigo São Lázaro - Unidade 97	Rua Tenente Cravo	1235	Centro	Baturité	48	nathanazevedo@camargo.edu.br
98	Arca de Noé - Unidade 98	Rua 13 de Maio	256	Benfica	Fortaleza	63	da-luzana-livia@correia.com.br
99	SOS Patas - Unidade 99	Rua José de Alencar	875	Planalto Universitário	Juazeiro do Norte	65	andradefernando@barros.com
100	Lar dos Focinhos - Unidade 100	Rua 13 de Maio	1412	Centro	Fortaleza	34	bgomes@casa.gov.br
101	Cão Feliz - Unidade 101	Rua 13 de Maio	729	Baviera	Crato	145	bruna93@novaes.com.br
102	Refúgio Animal - Unidade 102	Rua José de Alencar	1446	Aldeota	Sobral	69	monteirocalebe@da.br
103	Acolhe Bicho - Unidade 103	Av. Bezerra de Menezes	875	Meireles	Crato	55	eleao@lima.com
104	SOS Patas - Unidade 104	Rua 13 de Maio	779	Benfica	Juazeiro do Norte	107	felipe38@campos.com.br
105	Cão Feliz - Unidade 105	Rua Tenente Cravo	1232	Combate	Quixeramobim	128	wribeiro@aparecida.com.br
106	Patas Solidárias - Unidade 106	Rua Tenente Cravo	499	Benfica	Fortaleza	139	natalia83@melo.com.br
107	Lar dos Focinhos - Unidade 107	Rua Tenente Cravo	558	Baviera	Fortaleza	88	nicolaspacheco@nascimento.com
108	Refúgio Animal - Unidade 108	Rua José de Alencar	1488	Planalto Universitário	Quixeramobim	109	cavalcanteana-beatriz@da.com
109	Acolhe Bicho - Unidade 109	Rua 13 de Maio	941	Centro	Quixeramobim	139	thales13@melo.com.br
110	Instituto Protege - Unidade 110	Rua Tenente Cravo	197	Centro	Quixeramobim	136	gcassiano@vieira.com.br
111	Arca de Noé - Unidade 111	Av. Bezerra de Menezes	1434	Campo Novo	Crato	143	brendamachado@campos.gov.br
112	Cão Feliz - Unidade 112	Av. Washington Soares	893	Benfica	Crato	41	mathias09@fonseca.com
113	SOS Patas - Unidade 113	Rua Tenente Cravo	1414	Aldeota	Fortaleza	120	rezendegustavo@vasconcelos.br
114	Abrigo São Lázaro - Unidade 114	Av. Washington Soares	275	Planalto Universitário	Iguatu	133	isales@da.com
115	Amor em Patas - Unidade 115	Av. Bezerra de Menezes	472	Aldeota	Quixeramobim	31	santosaurora@martins.com
116	Instituto Protege - Unidade 116	Rua José de Alencar	1168	Aldeota	Baturité	65	limahenry@cirino.com
117	Arca de Noé - Unidade 117	Av. Washington Soares	1480	Campo Novo	Sobral	64	goncalvesisis@da.br
118	Instituto Protege - Unidade 118	Rua 13 de Maio	26	Baviera	Crato	41	thomas19@mendonca.com
119	Amor em Patas - Unidade 119	Av. Bezerra de Menezes	837	Centro	Quixadá	38	yanalves@souza.net
120	Abrigo São Lázaro - Unidade 120	Av. Plácido Castelo	1476	Centro	Iguatu	111	davi-lucas19@mendonca.com
121	Refúgio Animal - Unidade 121	Av. Plácido Castelo	53	Combate	Quixadá	128	maria-luiza84@andrade.com.br
122	Abrigo São Lázaro - Unidade 122	Av. Washington Soares	231	Combate	Quixadá	55	davi-lucas80@rocha.net
123	Amor em Patas - Unidade 123	Rua José de Alencar	1019	Planalto Universitário	Juazeiro do Norte	34	benicio19@pacheco.br
124	Patas Solidárias - Unidade 124	Rua 13 de Maio	77	Planalto Universitário	Quixadá	69	danteaparecida@ramos.edu.br
125	Cão Feliz - Unidade 125	Av. Washington Soares	987	Combate	Fortaleza	144	leonardo03@andrade.com.br
126	Acolhe Bicho - Unidade 126	Rua Tenente Cravo	828	Campo Novo	Fortaleza	69	sgarcia@fonseca.org
127	Acolhe Bicho - Unidade 127	Rua José de Alencar	738	Campo Novo	Fortaleza	30	bmarques@da.net
128	Refúgio Animal - Unidade 128	Av. Plácido Castelo	512	Planalto Universitário	Quixadá	36	yfarias@rodrigues.com
129	Instituto Protege - Unidade 129	Av. Plácido Castelo	1299	Planalto Universitário	Quixadá	30	camargogael@novaes.br
130	Instituto Protege - Unidade 130	Rua José de Alencar	808	Planalto Universitário	Baturité	41	caiomonteiro@sa.com.br
\.


--
-- Data for Name: adocao; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.adocao (id_adocao, data_adocao, observacoes, id_animal, id_adotante) FROM stdin;
1	2026-03-22	Contrato assinado em via física.	83	42
2	2025-08-21	Contrato assinado em via física.	11	49
3	2025-12-17	Contrato assinado em via física.	4	88
4	2025-12-02	Contrato assinado em via física.	70	114
5	2026-08-26	Contrato assinado em via física.	12	79
6	2026-01-01	Contrato assinado em via física.	65	63
7	2025-08-07	Contrato assinado em via física.	61	8
8	2026-06-05	Contrato assinado em via física.	80	26
9	2026-03-21	Contrato assinado em via física.	80	80
10	2025-03-14	Contrato assinado em via física.	55	46
11	2025-01-13	Contrato assinado em via física.	114	110
12	2026-01-18	Contrato assinado em via física.	64	100
13	2025-09-21	Contrato assinado em via física.	101	13
14	2025-10-30	Contrato assinado em via física.	106	24
15	2026-05-07	Contrato assinado em via física.	68	10
18	2026-01-14	Contrato assinado em via física.	72	36
19	2026-03-03	Contrato assinado em via física.	129	22
20	2026-12-24	Contrato assinado em via física.	127	50
21	2025-12-23	Contrato assinado em via física.	62	28
23	2025-11-28	Contrato assinado em via física.	31	31
25	2025-02-01	Contrato assinado em via física.	44	22
26	2025-08-13	Contrato assinado em via física.	55	26
28	2025-12-27	Contrato assinado em via física.	67	78
29	2025-11-29	Contrato assinado em via física.	125	26
31	2025-10-27	Contrato assinado em via física.	115	53
33	2026-09-19	Contrato assinado em via física.	65	53
34	2025-06-19	Contrato assinado em via física.	76	67
35	2025-09-17	Contrato assinado em via física.	98	86
36	2026-10-09	Contrato assinado em via física.	61	125
37	2025-01-05	Contrato assinado em via física.	85	3
38	2025-01-09	Contrato assinado em via física.	98	40
41	2025-04-14	Contrato assinado em via física.	34	62
42	2025-06-09	Contrato assinado em via física.	89	15
43	2025-03-14	Contrato assinado em via física.	121	61
44	2026-11-03	Contrato assinado em via física.	40	99
45	2026-10-22	Contrato assinado em via física.	64	50
46	2026-12-26	Contrato assinado em via física.	104	117
47	2026-10-13	Contrato assinado em via física.	101	80
50	2025-11-13	Contrato assinado em via física.	41	6
51	2026-05-26	Contrato assinado em via física.	113	68
52	2025-05-07	Contrato assinado em via física.	97	90
53	2025-11-25	Contrato assinado em via física.	128	34
54	2026-06-04	Contrato assinado em via física.	90	72
55	2026-05-05	Contrato assinado em via física.	101	112
56	2026-10-24	Contrato assinado em via física.	128	113
57	2026-01-25	Contrato assinado em via física.	60	72
58	2025-09-26	Contrato assinado em via física.	130	32
59	2025-01-28	Contrato assinado em via física.	44	53
60	2026-08-07	Contrato assinado em via física.	57	90
62	2025-08-26	Contrato assinado em via física.	96	78
63	2025-10-19	Contrato assinado em via física.	109	66
64	2025-10-15	Contrato assinado em via física.	51	52
65	2025-06-28	Contrato assinado em via física.	76	57
66	2025-01-29	Contrato assinado em via física.	63	14
67	2025-09-25	Contrato assinado em via física.	79	31
68	2026-05-23	Contrato assinado em via física.	63	91
69	2026-05-14	Contrato assinado em via física.	41	4
70	2026-04-29	Contrato assinado em via física.	32	8
71	2025-03-07	Contrato assinado em via física.	56	100
72	2025-06-24	Contrato assinado em via física.	126	1
75	2026-03-03	Contrato assinado em via física.	80	22
76	2025-11-17	Contrato assinado em via física.	90	51
77	2026-10-22	Contrato assinado em via física.	106	52
78	2025-12-11	Contrato assinado em via física.	80	48
79	2026-03-23	Contrato assinado em via física.	77	10
80	2026-06-19	Contrato assinado em via física.	104	44
81	2025-04-19	Contrato assinado em via física.	81	77
82	2026-04-28	Contrato assinado em via física.	122	26
83	2025-05-24	Contrato assinado em via física.	127	77
84	2026-02-07	Contrato assinado em via física.	39	37
86	2025-05-12	Contrato assinado em via física.	88	90
88	2026-07-16	Contrato assinado em via física.	63	39
89	2025-11-24	Contrato assinado em via física.	65	62
90	2026-11-24	Contrato assinado em via física.	81	76
92	2026-02-27	Contrato assinado em via física.	96	38
93	2025-12-06	Contrato assinado em via física.	130	52
94	2025-06-28	Contrato assinado em via física.	65	61
95	2026-03-21	Contrato assinado em via física.	57	18
96	2026-07-24	Contrato assinado em via física.	79	122
97	2026-01-27	Contrato assinado em via física.	65	43
101	2025-08-18	Contrato assinado em via física.	126	127
103	2025-05-18	Contrato assinado em via física.	78	38
104	2026-01-14	Contrato assinado em via física.	100	65
105	2026-09-01	Contrato assinado em via física.	58	49
106	2026-01-11	Contrato assinado em via física.	67	89
107	2026-01-15	Contrato assinado em via física.	107	48
108	2025-01-06	Contrato assinado em via física.	119	53
109	2025-07-20	Contrato assinado em via física.	114	66
110	2025-11-24	Contrato assinado em via física.	35	109
111	2025-02-26	Contrato assinado em via física.	35	58
112	2025-06-10	Contrato assinado em via física.	87	51
113	2026-07-13	Contrato assinado em via física.	86	30
114	2025-11-25	Contrato assinado em via física.	56	65
115	2026-07-01	Contrato assinado em via física.	35	109
116	2025-10-01	Contrato assinado em via física.	98	80
117	2025-06-18	Contrato assinado em via física.	80	47
118	2026-08-17	Contrato assinado em via física.	123	59
119	2025-09-11	Contrato assinado em via física.	49	111
120	2026-03-10	Contrato assinado em via física.	44	4
121	2025-06-18	Contrato assinado em via física.	37	44
123	2026-09-16	Contrato assinado em via física.	124	21
124	2025-11-25	Contrato assinado em via física.	77	123
125	2026-06-22	Contrato assinado em via física.	96	14
126	2026-12-14	Contrato assinado em via física.	76	43
127	2025-04-03	Contrato assinado em via física.	4	49
128	2026-04-25	Contrato assinado em via física.	119	129
129	2026-01-08	Contrato assinado em via física.	122	64
130	2026-08-28	Contrato assinado em via física.	37	119
131	2026-12-05	Adoção de teste para evidência	134	1
\.


--
-- Data for Name: adotante; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.adotante (id_adotante, cpf, nome, rua, numero, bairro, cidade, cep, email) FROM stdin;
1	507.527.766-73	Isabel Freitas	Av. Washington Soares	1298	Benfica	Quixadá	46443-329	pedro-miguel03@example.org
2	293.172.898-51	Eduarda Albuquerque	Rua 13 de Maio	124	Campo Novo	Baturité	10136-270	brenosampaio@example.com
3	390.774.603-14	Noah Vieira	Av. Plácido Castelo	612	Campo Novo	Iguatu	54926408	gcavalcante@example.net
4	974.407.663-18	Diego Camargo	Av. Plácido Castelo	948	Centro	Fortaleza	22985888	erick08@example.net
5	129.798.666-01	Dr. Danilo da Rosa	Rua José de Alencar	474	Baviera	Iguatu	52583-243	ecamara@example.net
6	636.766.220-06	Stephany Sales	Rua José de Alencar	787	Benfica	Crato	81906377	borgesmaria-fernanda@example.org
7	663.389.232-20	Dr. Francisco Abreu	Rua Tenente Cravo	1937	Planalto Universitário	Baturité	33745-926	carvalhopietro@example.org
8	955.383.251-21	Juliana Rodrigues	Av. Washington Soares	1928	Baviera	Baturité	42894-298	pda-conceicao@example.net
9	148.901.690-24	Daniela Pereira	Rua 13 de Maio	1424	Centro	Sobral	81547-850	lucas-gabriel10@example.org
10	455.451.800-01	Daniel Ribeiro	Av. Plácido Castelo	1410	Meireles	Fortaleza	15846-835	das-nevesapollo@example.net
11	494.324.520-00	Laís Silveira	Rua José de Alencar	193	Planalto Universitário	Iguatu	53810-598	correiaallana@example.org
12	420.472.824-38	Amanda Correia	Rua 13 de Maio	125	Combate	Quixadá	85763375	melina89@example.com
13	056.172.722-84	Benjamim Pires	Av. Plácido Castelo	341	Baviera	Juazeiro do Norte	83424-154	lmoraes@example.com
14	513.022.892-84	Agatha Carvalho	Av. Washington Soares	829	Meireles	Iguatu	09440-741	costamariah@example.com
15	079.304.014-05	Sr. Caleb da Luz	Rua José de Alencar	533	Planalto Universitário	Sobral	94255-269	isaac68@example.org
16	707.279.367-43	Yago Duarte	Rua 13 de Maio	606	Meireles	Iguatu	29958-470	luarafarias@example.com
17	213.139.096-37	Felipe Teixeira	Av. Bezerra de Menezes	70	Campo Novo	Juazeiro do Norte	75151-974	ecavalcanti@example.com
18	568.921.753-09	Ágatha Vargas	Rua Tenente Cravo	742	Campo Novo	Quixadá	50847238	qda-costa@example.net
19	888.322.183-48	Ana Clara Cavalcanti	Rua Tenente Cravo	1441	Centro	Crato	29777976	jade55@example.com
20	416.371.558-40	Bernardo Cardoso	Rua José de Alencar	1798	Combate	Fortaleza	02993-351	ymendes@example.net
21	438.360.035-20	Aurora Silveira	Rua Tenente Cravo	1470	Combate	Fortaleza	91127993	pirescarolina@example.org
22	010.815.373-88	Benjamim Gomes	Rua Tenente Cravo	254	Baviera	Quixeramobim	23345-512	kvargas@example.org
23	182.345.942-06	Isis Almeida	Rua José de Alencar	483	Benfica	Fortaleza	87282-857	noahpastor@example.com
24	200.301.083-14	Maria Clara Lopes	Rua 13 de Maio	694	Benfica	Quixadá	47067-780	maria-cecilia64@example.org
25	591.559.713-00	Bruna Ferreira	Av. Washington Soares	1772	Meireles	Quixadá	75075721	scassiano@example.org
26	794.220.545-24	Leonardo Mendonça	Av. Plácido Castelo	666	Aldeota	Juazeiro do Norte	81776039	qcassiano@example.net
27	918.927.573-03	José Pedro Cavalcante	Av. Plácido Castelo	793	Campo Novo	Quixadá	72092-264	albuquerquemathias@example.net
28	340.235.590-67	Brayan Pires	Rua José de Alencar	1881	Centro	Sobral	25006530	sophieabreu@example.net
29	521.913.269-51	Isaque Caldeira	Rua José de Alencar	719	Centro	Sobral	69840737	joao-guilherme06@example.org
30	446.173.006-94	Brayan Borges	Av. Plácido Castelo	726	Baviera	Quixadá	77631-155	casa-grandegabriela@example.org
31	964.726.999-41	Davi Lucas Oliveira	Av. Bezerra de Menezes	1471	Campo Novo	Fortaleza	77772884	danilogoncalves@example.org
32	023.210.617-74	Marcos Vinicius Abreu	Av. Bezerra de Menezes	1090	Baviera	Quixeramobim	35421-208	santosnicolas@example.org
33	792.634.428-19	Calebe Nogueira	Av. Plácido Castelo	1655	Planalto Universitário	Quixeramobim	85970-294	almeidaallana@example.net
34	197.765.474-60	João Pedro Araújo	Av. Plácido Castelo	1163	Centro	Sobral	01648-728	bpinto@example.org
35	313.303.583-50	Srta. Lívia Costela	Rua José de Alencar	1043	Meireles	Fortaleza	41837-102	ravycirino@example.org
36	911.936.440-70	João Miguel Sousa	Rua José de Alencar	768	Baviera	Fortaleza	60804193	anna-lizsousa@example.net
37	187.074.829-81	Laís Casa Grande	Rua Tenente Cravo	268	Baviera	Sobral	67769-593	caleb35@example.net
38	049.910.989-98	Luiza Rodrigues	Rua José de Alencar	1438	Meireles	Juazeiro do Norte	81158-560	luiz-fernando25@example.org
39	408.916.979-85	Lucas da Rosa	Rua 13 de Maio	1625	Combate	Baturité	49505493	da-cruzmatheus@example.org
40	766.915.246-08	Dra. Melissa Freitas	Rua 13 de Maio	95	Aldeota	Quixadá	97379-112	elisacassiano@example.org
41	489.496.355-85	Dr. Breno Dias	Av. Bezerra de Menezes	625	Baviera	Quixeramobim	75678224	bda-mota@example.com
42	100.157.816-31	Leandro Rios	Rua 13 de Maio	1065	Benfica	Quixeramobim	36164471	noah23@example.net
43	154.348.662-23	Ravi Lucca Castro	Rua Tenente Cravo	312	Aldeota	Sobral	84386150	ccaldeira@example.org
44	164.727.471-05	Bruna Cirino	Rua 13 de Maio	882	Aldeota	Fortaleza	91389-001	camilanogueira@example.org
45	350.653.363-00	Ana Siqueira	Rua Tenente Cravo	1445	Baviera	Baturité	11974963	daniela56@example.com
46	583.018.385-40	Caroline Sampaio	Av. Bezerra de Menezes	523	Combate	Crato	24573-214	ufernandes@example.com
47	225.575.410-01	Daniel Lima	Rua 13 de Maio	81	Aldeota	Baturité	59699813	roliveira@example.com
48	712.749.009-05	Otto Pires	Av. Plácido Castelo	459	Planalto Universitário	Crato	98354-095	casa-grandeayla@example.net
49	738.639.634-15	Helena da Costa	Rua Tenente Cravo	106	Benfica	Iguatu	58835-105	aylla74@example.org
50	722.348.215-09	Sr. Samuel Camargo	Av. Plácido Castelo	583	Meireles	Iguatu	43848-714	maria-sophia76@example.org
51	527.016.415-94	Luiz Felipe Carvalho	Rua 13 de Maio	23	Meireles	Quixadá	02437144	portopedro-henrique@example.com
52	724.721.595-01	Cecília Monteiro	Av. Bezerra de Menezes	875	Aldeota	Juazeiro do Norte	12221-049	tsampaio@example.net
53	553.293.007-46	Dra. Rafaela Rios	Rua José de Alencar	417	Combate	Sobral	07250111	souzalara@example.org
54	041.252.964-56	Dr. Apollo Gonçalves	Rua 13 de Maio	1114	Combate	Baturité	71861700	livia45@example.net
55	833.055.806-15	Diego Casa Grande	Av. Plácido Castelo	21	Meireles	Quixeramobim	54341-393	xfogaca@example.com
56	621.367.229-05	Gabriela Abreu	Av. Bezerra de Menezes	587	Meireles	Quixeramobim	36277-009	machadoluiz-miguel@example.net
57	349.035.675-67	Ana Júlia Macedo	Av. Plácido Castelo	1798	Planalto Universitário	Baturité	44814998	novaesthales@example.com
58	193.793.343-11	Benicio Campos	Rua José de Alencar	55	Benfica	Crato	10952-959	sampaiovinicius@example.net
59	130.698.345-23	João Gabriel Costa	Av. Washington Soares	501	Baviera	Crato	97743298	ana-juliamendes@example.org
60	896.472.708-87	Thiago Sales	Rua 13 de Maio	1389	Centro	Baturité	63462-401	ymonteiro@example.org
61	501.468.907-87	Francisco Campos	Av. Bezerra de Menezes	797	Meireles	Iguatu	67651185	vasconcelosbrenda@example.com
62	827.362.272-04	Enrico Almeida	Av. Plácido Castelo	838	Aldeota	Quixadá	86202342	juan69@example.org
63	060.845.667-58	Sr. Thomas Melo	Rua 13 de Maio	1152	Baviera	Quixadá	17721-105	alexandrepeixoto@example.org
64	806.293.424-15	Caleb Silva	Rua Tenente Cravo	1938	Planalto Universitário	Crato	92539597	pcunha@example.net
65	931.544.380-25	Maria Isis Duarte	Rua José de Alencar	1651	Baviera	Quixadá	12650062	ana-livia37@example.com
66	798.587.116-03	Catarina Moraes	Av. Washington Soares	1283	Combate	Crato	35189-602	pedro-lucasda-conceicao@example.org
67	132.108.480-33	Lucas Gabriel Pacheco	Av. Washington Soares	681	Planalto Universitário	Baturité	89173462	luiz-fernando00@example.net
68	620.269.785-73	João Pedro Pereira	Av. Plácido Castelo	231	Centro	Quixadá	75566-598	ada-mota@example.com
69	499.856.282-76	Nathan da Mata	Av. Washington Soares	1061	Combate	Crato	40208-438	jose25@example.org
70	687.180.201-00	Ravi Rios	Rua Tenente Cravo	46	Centro	Sobral	74620968	zoelopes@example.com
71	822.686.197-70	Alice Cardoso	Av. Washington Soares	1664	Baviera	Sobral	67309498	maria-luiza57@example.com
72	604.514.993-95	Benicio Dias	Av. Plácido Castelo	1747	Combate	Quixadá	91104575	isabella07@example.net
73	725.004.232-71	Davi Gonçalves	Av. Plácido Castelo	1288	Meireles	Sobral	38099-125	barbosamaria-luisa@example.net
74	183.398.545-18	Pedro Henrique Fernandes	Av. Washington Soares	1068	Aldeota	Quixeramobim	61320764	machadomateus@example.net
75	570.241.223-07	Maria Eduarda Barbosa	Rua José de Alencar	1021	Baviera	Quixadá	23730-588	gabrielanunes@example.com
76	424.623.997-63	Srta. Rafaela Andrade	Rua Tenente Cravo	777	Baviera	Quixeramobim	87418-350	riosmariah@example.net
77	801.186.874-84	Luiz Miguel Andrade	Av. Bezerra de Menezes	446	Campo Novo	Baturité	85550-964	arthur38@example.com
78	132.531.131-67	Gabriela Rodrigues	Rua 13 de Maio	560	Meireles	Crato	05197552	luccaalmeida@example.com
79	737.301.981-14	Hellena Albuquerque	Av. Bezerra de Menezes	431	Baviera	Juazeiro do Norte	35771-566	theodororibeiro@example.net
80	888.869.104-95	Rafael Aragão	Av. Plácido Castelo	885	Combate	Baturité	97931996	mendoncathiago@example.org
81	431.349.736-69	Henrique Ferreira	Rua 13 de Maio	1221	Baviera	Fortaleza	88261890	mda-mata@example.net
82	434.965.272-85	Léo Andrade	Av. Bezerra de Menezes	188	Benfica	Juazeiro do Norte	76572315	wcassiano@example.com
83	108.935.346-41	Brayan Barbosa	Av. Bezerra de Menezes	614	Combate	Crato	42425-585	maria-alicepereira@example.com
84	900.764.032-11	Maria da Cruz	Rua 13 de Maio	273	Benfica	Sobral	63493-887	giovannafonseca@example.org
85	637.767.663-87	Fernanda Câmara	Av. Plácido Castelo	1090	Centro	Juazeiro do Norte	49006-391	bruna10@example.com
86	346.959.393-04	Sra. Mariah da Luz	Rua José de Alencar	345	Campo Novo	Sobral	05331-741	nogueiraisaque@example.net
87	011.556.274-58	Brenda Caldeira	Rua Tenente Cravo	885	Meireles	Crato	14827-866	ninadias@example.org
88	229.344.605-09	Enzo Barros	Av. Washington Soares	322	Baviera	Baturité	93392229	cardosobento@example.com
89	087.961.456-09	Dom Fernandes	Av. Plácido Castelo	451	Planalto Universitário	Fortaleza	93322438	ravicamargo@example.com
90	541.375.929-00	Amanda Jesus	Rua José de Alencar	1799	Aldeota	Baturité	60405-696	tmoreira@example.org
91	767.915.966-19	Sophia Mendonça	Av. Plácido Castelo	761	Centro	Sobral	51099864	mmoreira@example.com
92	007.042.748-84	Manuela Dias	Rua Tenente Cravo	1535	Benfica	Sobral	61048514	nicolas26@example.net
93	363.759.273-82	Clarice Martins	Av. Washington Soares	371	Centro	Baturité	57934274	henrique18@example.com
94	532.794.476-07	Srta. Julia da Paz	Av. Bezerra de Menezes	351	Benfica	Crato	95212795	costaisadora@example.com
95	667.192.113-07	Otávio Mendonça	Av. Bezerra de Menezes	1016	Planalto Universitário	Baturité	68503-889	ferreiraana-luiza@example.net
96	881.242.144-09	Caleb Rocha	Av. Plácido Castelo	999	Meireles	Juazeiro do Norte	11119929	leaobenicio@example.com
97	502.259.027-10	Helena Moraes	Av. Bezerra de Menezes	669	Baviera	Crato	84829-914	emartins@example.org
98	141.111.621-69	Sr. Léo Jesus	Av. Plácido Castelo	1450	Meireles	Quixeramobim	85367173	nfogaca@example.com
99	241.829.777-26	Carlos Eduardo Brito	Av. Bezerra de Menezes	8	Campo Novo	Fortaleza	83127-288	esilva@example.com
100	631.661.365-25	Lucca Souza	Av. Bezerra de Menezes	768	Aldeota	Crato	12192-793	obrito@example.com
101	997.815.253-98	Henry Gabriel Teixeira	Av. Plácido Castelo	1696	Meireles	Iguatu	51347-636	pnascimento@example.org
102	899.029.310-30	Luiz Fernando da Conceição	Rua Tenente Cravo	1092	Aldeota	Iguatu	25978796	abreugustavo@example.net
103	491.587.096-06	Matteo Ferreira	Rua Tenente Cravo	1562	Centro	Quixadá	60605-113	ana-beatriznunes@example.net
104	274.247.109-07	Stella Sampaio	Rua 13 de Maio	1294	Aldeota	Iguatu	27321-422	caleb63@example.net
105	629.338.640-02	Davi Lucas Pereira	Av. Plácido Castelo	1854	Aldeota	Fortaleza	53398-455	alexandrenovaes@example.com
106	236.531.216-04	Dra. Marina Nascimento	Av. Plácido Castelo	229	Planalto Universitário	Juazeiro do Norte	50050820	eduarda17@example.com
107	794.784.742-86	Rael Alves	Av. Plácido Castelo	1638	Benfica	Crato	89402853	agathapereira@example.com
108	262.167.205-11	Maria Alice Novaes	Av. Plácido Castelo	529	Centro	Juazeiro do Norte	61054-650	yleao@example.net
109	744.058.298-53	Sr. Mathias Costela	Rua 13 de Maio	1048	Campo Novo	Iguatu	77920-642	da-cruzheitor@example.net
110	770.401.146-40	Dra. Lorena Cavalcante	Rua Tenente Cravo	1595	Meireles	Fortaleza	21562-074	ravy59@example.net
111	893.893.310-56	Anna Liz Rocha	Av. Plácido Castelo	145	Centro	Fortaleza	06162621	ana-luizadias@example.com
112	818.475.641-00	Benício Gomes	Av. Washington Soares	1451	Benfica	Quixeramobim	54433405	bento87@example.net
113	186.816.841-75	Sra. Eduarda Nascimento	Av. Bezerra de Menezes	633	Meireles	Fortaleza	39252-735	anthonygomes@example.org
114	996.589.497-38	Dra. Catarina Silveira	Av. Bezerra de Menezes	209	Benfica	Baturité	68691359	vfonseca@example.net
115	609.049.150-00	Renan da Cunha	Av. Bezerra de Menezes	1521	Planalto Universitário	Sobral	02900602	jduarte@example.net
116	579.714.556-15	Heloisa Silva	Av. Plácido Castelo	102	Baviera	Iguatu	23294685	mendesesther@example.com
117	971.351.402-57	Sr. Luigi Ferreira	Av. Bezerra de Menezes	1171	Centro	Sobral	26148840	cecilia49@example.net
118	151.934.192-08	Otávio Nunes	Rua Tenente Cravo	1725	Campo Novo	Quixadá	24986-764	da-cruzana-beatriz@example.net
119	742.435.457-40	Sra. Sophie Nogueira	Av. Bezerra de Menezes	1200	Benfica	Juazeiro do Norte	11879-024	scavalcante@example.net
120	981.148.629-80	Yago Macedo	Av. Plácido Castelo	1618	Aldeota	Sobral	17120-463	jesussabrina@example.com
121	630.533.668-78	Luiz Henrique Porto	Rua José de Alencar	995	Planalto Universitário	Juazeiro do Norte	72029-272	maria-eduarda75@example.net
122	021.281.626-88	Hadassa Sampaio	Rua Tenente Cravo	784	Combate	Iguatu	47903-351	matteoguerra@example.com
123	859.230.263-33	Sarah Vasconcelos	Av. Plácido Castelo	856	Benfica	Quixeramobim	13493-272	sousaana-clara@example.org
124	091.348.771-69	Mathias Rodrigues	Rua José de Alencar	551	Combate	Quixeramobim	05550-024	wmoreira@example.org
125	664.136.818-10	Ísis Albuquerque	Av. Bezerra de Menezes	1845	Centro	Iguatu	09001405	rodriguesana-cecilia@example.com
126	350.469.787-33	Vitor Sousa	Av. Washington Soares	547	Centro	Crato	05093-641	rodriguesian@example.com
127	524.772.035-09	Antony Carvalho	Av. Bezerra de Menezes	749	Benfica	Crato	14032455	ccavalcanti@example.net
128	633.240.002-11	Gabriel Freitas	Rua Tenente Cravo	1655	Baviera	Iguatu	14471217	bcasa-grande@example.com
129	900.783.238-78	Samuel Gonçalves	Rua José de Alencar	1093	Aldeota	Iguatu	31274064	valentinamoreira@example.com
130	486.558.346-70	Benício Costela	Rua 13 de Maio	156	Meireles	Juazeiro do Norte	98073-254	falves@example.org
\.


--
-- Data for Name: animal; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.animal (id_animal, nome, especie, raca, sexo, idade_aproximada, porte, caracteristicas, situacao_atual) FROM stdin;
1	Isaac	Canino	Ipsum	M	4	Grande	Animal de pelagem clara.	Disponível
5	Laura	Felino	Rem	F	5	Médio	Animal de pelagem curta.	Em Tratamento
6	Ágatha	Canino	SRD	F	6	Médio	Animal de pelagem longa, escura.	Em Abrigo
8	Lunna	Felino	SRD	F	7	Grande	Animal de pelagem longa, escura.	Em Abrigo
16	Mariane	Felino	SRD	M	7	Grande	Animal de pelagem longa, escura.	Em Abrigo
23	Eduardo	Canino	Laboriosam	M	7	Pequeno	Animal de pelagem curta.	Em Tratamento
26	Ana	Canino	SRD	M	7	Grande	Animal de pelagem longa, escura.	Disponível
33	Melina	Canino	SRD	M	1	Pequeno	Animal de pelagem longa, escura.	Em Tratamento
36	Mariane	Felino	SRD	M	2	Médio	Animal de pelagem curta.	Disponível
38	Valentim	Felino	Nihil	M	5	Médio	Animal de pelagem curta.	Em Tratamento
42	José Pedro	Felino	SRD	M	11	Médio	Animal de pelagem clara.	Em Tratamento
43	Carlos Eduardo	Felino	Voluptatibus	F	1	Grande	Animal de pelagem clara.	Disponível
45	Gustavo	Felino	Soluta	M	9	Médio	Animal de pelagem curta.	Em Abrigo
46	Liz	Canino	Optio	M	2	Pequeno	Animal de pelagem curta.	Em Tratamento
47	João Miguel	Felino	Perspiciatis	M	6	Médio	Animal de pelagem longa, escura.	Disponível
48	Raul	Canino	SRD	M	3	Pequeno	Animal de pelagem clara.	Em Abrigo
50	Maria Alice	Felino	SRD	F	3	Grande	Animal de pelagem clara.	Em Abrigo
52	Zoe	Canino	SRD	M	11	Pequeno	Animal de pelagem longa, escura.	Em Abrigo
53	Theodoro	Canino	SRD	M	12	Médio	Animal de pelagem clara.	Em Tratamento
54	Isadora	Canino	SRD	F	6	Pequeno	Animal de pelagem longa, escura.	Em Tratamento
59	Isadora	Canino	SRD	F	9	Grande	Animal de pelagem clara.	Adotado
66	Mariana	Canino	Magni	F	8	Pequeno	Animal de pelagem clara.	Em Abrigo
69	Nina	Canino	Praesentium	M	8	Médio	Animal de pelagem longa, escura.	Adotado
71	Bernardo	Felino	Illum	M	8	Pequeno	Animal de pelagem clara.	Em Tratamento
73	Maria Cecília	Felino	Consequuntur	M	6	Médio	Animal de pelagem longa, escura.	Em Tratamento
74	Luna	Canino	SRD	F	4	Médio	Animal de pelagem curta.	Em Abrigo
75	Olívia	Felino	Facilis	F	11	Médio	Animal de pelagem longa, escura.	Em Abrigo
82	Gael	Canino	SRD	M	6	Pequeno	Animal de pelagem longa, escura.	Adotado
84	Juliana	Canino	Dignissimos	F	1	Pequeno	Animal de pelagem clara.	Adotado
91	Miguel	Felino	SRD	F	11	Pequeno	Animal de pelagem clara.	Adotado
92	Thales	Canino	SRD	M	7	Grande	Animal de pelagem clara.	Adotado
93	Isaque	Canino	SRD	F	12	Médio	Animal de pelagem curta.	Em Tratamento
94	Caio	Felino	SRD	F	9	Grande	Animal de pelagem clara.	Adotado
95	Zoe	Canino	SRD	M	12	Pequeno	Animal de pelagem curta.	Em Abrigo
99	Anthony	Felino	SRD	M	8	Grande	Animal de pelagem clara.	Disponível
102	João Gabriel	Felino	SRD	M	9	Pequeno	Animal de pelagem curta.	Disponível
103	Zoe	Felino	Et	M	4	Pequeno	Animal de pelagem clara.	Disponível
105	João	Canino	SRD	F	9	Grande	Animal de pelagem longa, escura.	Em Abrigo
108	Lara	Felino	Velit	F	7	Pequeno	Animal de pelagem longa, escura.	Disponível
110	João Gabriel	Felino	SRD	M	12	Grande	Animal de pelagem clara.	Em Tratamento
111	Ana Laura	Felino	SRD	M	8	Médio	Animal de pelagem longa, escura.	Em Abrigo
112	Natália	Felino	Neque	M	10	Pequeno	Animal de pelagem curta.	Disponível
116	Fernanda	Canino	SRD	F	12	Pequeno	Animal de pelagem longa, escura.	Disponível
117	Arthur	Canino	Corrupti	F	12	Pequeno	Animal de pelagem longa, escura.	Adotado
118	Heloisa	Felino	SRD	F	4	Grande	Animal de pelagem curta.	Disponível
120	Cauã	Felino	SRD	F	12	Pequeno	Animal de pelagem clara.	Disponível
98	Leonardo	Felino	SRD	F	9	Pequeno	Animal de pelagem longa, escura.	Adotado
104	Maria Júlia	Canino	Repudiandae	F	12	Médio	Animal de pelagem longa, escura.	Adotado
72	Anna Liz	Felino	SRD	F	4	Pequeno	Animal de pelagem longa, escura.	Adotado
77	Luiz Otávio	Felino	Nisi	F	1	Médio	Animal de pelagem clara.	Adotado
125	Nina	Canino	SRD	F	2	Médio	Animal de pelagem curta.	Adotado
56	Ágatha	Canino	SRD	M	8	Pequeno	Animal de pelagem longa, escura.	Adotado
40	Rafaela	Canino	Alias	F	2	Pequeno	Animal de pelagem clara.	Adotado
123	Benjamim	Canino	SRD	M	8	Médio	Animal de pelagem curta.	Adotado
96	Vitor Gabriel	Canino	Velit	F	3	Pequeno	Animal de pelagem longa, escura.	Adotado
107	Amanda	Canino	Blanditiis	F	4	Médio	Animal de pelagem curta.	Adotado
37	Isabella	Canino	Qui	M	6	Grande	Animal de pelagem curta.	Adotado
85	Manuella	Felino	SRD	F	6	Médio	Animal de pelagem longa, escura.	Adotado
32	Fernando	Canino	Natus	F	8	Pequeno	Animal de pelagem clara.	Adotado
78	Maria Luiza	Canino	At	F	3	Médio	Animal de pelagem clara.	Adotado
100	Ana Sophia	Canino	SRD	M	12	Grande	Animal de pelagem curta.	Adotado
113	Heloisa	Canino	Distinctio	F	10	Médio	Animal de pelagem clara.	Adotado
128	Ana Júlia	Felino	Odio	M	3	Grande	Animal de pelagem curta.	Adotado
129	Aylla	Canino	Cupiditate	M	8	Médio	Animal de pelagem curta.	Adotado
106	Mirella	Canino	SRD	M	2	Médio	Animal de pelagem clara.	Adotado
101	Mariane	Canino	Voluptas	F	10	Grande	Animal de pelagem clara.	Adotado
64	Kaique	Canino	Ullam	M	3	Pequeno	Animal de pelagem curta.	Adotado
68	Maria Vitória	Felino	Omnis	M	6	Grande	Animal de pelagem longa, escura.	Adotado
122	Clarice	Felino	SRD	M	9	Pequeno	Animal de pelagem clara.	Adotado
62	Vitor Gabriel	Felino	Accusamus	F	4	Grande	Animal de pelagem clara.	Adotado
127	Beatriz	Felino	SRD	F	9	Grande	Animal de pelagem curta.	Adotado
97	Eduarda	Canino	SRD	M	12	Pequeno	Animal de pelagem curta.	Adotado
114	Raquel	Canino	SRD	M	1	Pequeno	Animal de pelagem longa, escura.	Adotado
126	Maria Laura	Canino	SRD	M	8	Grande	Animal de pelagem clara.	Adotado
67	Murilo	Felino	Facilis	F	11	Pequeno	Animal de pelagem longa, escura.	Adotado
51	Maria Isis	Canino	SRD	F	6	Grande	Animal de pelagem clara.	Adotado
76	Marcela	Felino	SRD	F	2	Grande	Animal de pelagem longa, escura.	Adotado
81	Ester	Felino	SRD	F	2	Grande	Animal de pelagem clara.	Adotado
79	Vitor	Felino	SRD	F	6	Pequeno	Animal de pelagem curta.	Adotado
90	Enzo	Felino	Similique	F	6	Pequeno	Animal de pelagem curta.	Adotado
41	Pietro	Felino	SRD	M	7	Médio	Animal de pelagem clara.	Adotado
115	Matteo	Canino	SRD	F	1	Pequeno	Animal de pelagem clara.	Adotado
44	Rebeca	Canino	Velit	F	5	Grande	Animal de pelagem curta.	Adotado
58	Maria Luiza	Canino	SRD	M	1	Grande	Animal de pelagem curta.	Adotado
86	Arthur	Felino	SRD	F	5	Pequeno	Animal de pelagem clara.	Adotado
49	Joaquim	Felino	SRD	M	4	Pequeno	Animal de pelagem curta.	Adotado
60	Luana	Canino	Eligendi	F	6	Grande	Animal de pelagem longa, escura.	Adotado
124	Benjamim	Felino	SRD	M	4	Pequeno	Animal de pelagem curta.	Adotado
87	Francisco	Canino	A	F	5	Médio	Animal de pelagem curta.	Adotado
121	Cecilia	Canino	Tenetur	F	5	Médio	Animal de pelagem clara.	Adotado
35	Laís	Canino	Quae	F	9	Grande	Animal de pelagem clara.	Adotado
63	Benício	Felino	SRD	F	9	Pequeno	Animal de pelagem clara.	Adotado
88	Marcela	Felino	SRD	F	5	Pequeno	Animal de pelagem clara.	Adotado
130	Maysa	Canino	SRD	M	9	Médio	Animal de pelagem curta.	Adotado
83	Mathias	Canino	SRD	M	10	Médio	Animal de pelagem clara.	Devolvido
11	Enrico	Felino	SRD	F	9	Médio	Animal de pelagem clara.	Devolvido
4	Gustavo	Felino	Et	F	6	Médio	Animal de pelagem longa, escura.	Devolvido
70	Luara	Canino	Quos	F	6	Grande	Animal de pelagem clara.	Devolvido
12	Henry	Felino	SRD	F	7	Pequeno	Animal de pelagem longa, escura.	Devolvido
65	Maria Cecília	Felino	Quasi	F	4	Grande	Animal de pelagem curta.	Devolvido
61	Ana Beatriz	Canino	SRD	M	3	Médio	Animal de pelagem longa, escura.	Devolvido
80	Melina	Canino	SRD	F	6	Pequeno	Animal de pelagem curta.	Devolvido
55	Ana Liz	Felino	SRD	F	11	Grande	Animal de pelagem longa, escura.	Devolvido
3	Olivia	Canino	Tenetur	M	8	Pequeno	Animal de pelagem clara.	Disponível
7	Mariane	Felino	SRD	F	2	Médio	Animal de pelagem clara.	Disponível
9	Rhavi	Canino	SRD	M	12	Grande	Animal de pelagem clara.	Disponível
14	Manuella	Felino	SRD	F	9	Médio	Animal de pelagem longa, escura.	Disponível
21	Fernanda	Felino	SRD	F	2	Médio	Animal de pelagem clara.	Em Abrigo
134	Pipoca	Canino	SRD	F	2	Pequeno	Dócil, vacinada e castrada	Adotado
132	Pipoca	Canino	SRD	F	2	Pequeno	Dócil, vacinada e castrada	Disponível
133	Pipoca	Canino	SRD	F	2	Pequeno	Dócil, vacinada e castrada	Disponível
119	Diogo	Canino	SRD	F	10	Médio	Animal de pelagem longa, escura.	Adotado
39	Maria Luiza	Felino	Quam	F	5	Médio	Animal de pelagem curta.	Adotado
89	Zoe	Felino	SRD	F	8	Grande	Animal de pelagem curta.	Adotado
109	Liam	Felino	SRD	F	3	Pequeno	Animal de pelagem curta.	Adotado
57	Melissa	Canino	SRD	M	5	Médio	Animal de pelagem clara.	Adotado
31	Maria Eduarda	Felino	Nisi	F	8	Médio	Animal de pelagem longa, escura.	Adotado
34	Igor	Felino	SRD	M	1	Médio	Animal de pelagem curta.	Adotado
2	Milena	Felino	SRD	F	4	Pequeno	Animal de pelagem clara.	Disponível
10	André	Felino	SRD	F	4	Pequeno	Animal de pelagem clara.	Disponível
13	Alícia	Canino	Consequuntur	F	9	Médio	Animal de pelagem longa, escura.	Disponível
15	Antônio	Felino	Vitae	M	8	Grande	Animal de pelagem clara.	Disponível
17	Ana Sophia	Felino	SRD	F	2	Pequeno	Animal de pelagem clara.	Em Abrigo
18	Otto	Canino	SRD	M	2	Pequeno	Animal de pelagem longa, escura.	Em Abrigo
19	Isabella	Canino	Explicabo	M	9	Médio	Animal de pelagem clara.	Em Abrigo
20	Cecília	Canino	Magnam	F	12	Grande	Animal de pelagem curta.	Em Abrigo
22	Olivia	Canino	SRD	F	9	Médio	Animal de pelagem longa, escura.	Em Abrigo
24	Felipe	Felino	SRD	M	1	Grande	Animal de pelagem longa, escura.	Em Tratamento
25	Stephany	Felino	SRD	M	8	Médio	Animal de pelagem clara.	Em Tratamento
27	Alícia	Canino	SRD	M	9	Médio	Animal de pelagem curta.	Em Tratamento
28	Maria Cecília	Canino	Dicta	M	8	Grande	Animal de pelagem curta.	Em Tratamento
29	Ana Luiza	Canino	Alias	M	9	Pequeno	Animal de pelagem curta.	Em Tratamento
30	Emilly	Felino	Maiores	F	2	Médio	Animal de pelagem longa, escura.	Em Tratamento
\.


--
-- Data for Name: atendimento_veterinario; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.atendimento_veterinario (id_atendimento, data_atendimento, procedimento, diagnostico, observacoes, id_animal, id_veterinario) FROM stdin;
1	2025-04-23	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	14	96
2	2025-04-19	Curativo	Diagnóstico Clínico	Sem complicações	29	105
3	2026-04-17	Curativo	Diagnóstico Clínico	Sem complicações	87	2
4	2025-12-12	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	105	85
5	2025-04-02	Curativo	Diagnóstico Clínico	Sem complicações	14	58
6	2025-09-03	Curativo	Diagnóstico Clínico	Sem complicações	101	92
7	2025-07-18	Curativo	Diagnóstico Clínico	Sem complicações	80	35
8	2025-07-15	Curativo	Diagnóstico Clínico	Sem complicações	109	85
9	2026-07-12	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	74	35
10	2026-05-24	Castração	Diagnóstico Clínico	Sem complicações	93	101
11	2025-02-13	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	65	107
12	2026-12-21	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	41	55
13	2026-05-19	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	99	20
14	2025-08-30	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	124	81
15	2026-10-11	Curativo	Diagnóstico Clínico	Sem complicações	20	12
16	2025-09-27	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	66	31
17	2026-07-14	Castração	Diagnóstico Clínico	Sem complicações	126	96
18	2025-12-12	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	36	86
19	2025-07-12	Castração	Diagnóstico Clínico	Sem complicações	51	47
20	2025-05-24	Curativo	Diagnóstico Clínico	Sem complicações	55	27
21	2025-02-23	Castração	Diagnóstico Clínico	Sem complicações	26	18
22	2026-03-31	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	36	117
23	2026-05-13	Castração	Diagnóstico Clínico	Sem complicações	37	22
24	2026-02-26	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	24	70
25	2025-09-26	Curativo	Diagnóstico Clínico	Sem complicações	26	60
26	2025-10-15	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	82	98
27	2025-12-13	Castração	Diagnóstico Clínico	Sem complicações	108	39
28	2025-02-02	Castração	Diagnóstico Clínico	Sem complicações	84	72
29	2026-07-18	Castração	Diagnóstico Clínico	Sem complicações	129	107
30	2025-10-01	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	34	57
31	2026-10-12	Curativo	Diagnóstico Clínico	Sem complicações	26	106
32	2026-11-21	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	85	98
33	2026-01-26	Castração	Diagnóstico Clínico	Sem complicações	81	3
34	2026-04-13	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	53	93
35	2025-09-04	Castração	Diagnóstico Clínico	Sem complicações	64	100
36	2026-07-14	Curativo	Diagnóstico Clínico	Sem complicações	60	103
37	2026-04-12	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	13	109
38	2025-11-15	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	119	62
39	2026-10-21	Castração	Diagnóstico Clínico	Sem complicações	111	80
40	2026-06-08	Castração	Diagnóstico Clínico	Sem complicações	38	100
41	2026-12-27	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	130	22
42	2025-05-21	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	110	69
43	2025-03-18	Curativo	Diagnóstico Clínico	Sem complicações	23	27
44	2025-01-27	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	84	38
45	2025-10-05	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	12	120
46	2025-11-30	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	67	40
47	2026-09-08	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	8	46
48	2025-10-19	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	3	4
49	2025-11-14	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	84	126
50	2025-10-17	Castração	Diagnóstico Clínico	Sem complicações	73	99
51	2025-01-20	Curativo	Diagnóstico Clínico	Sem complicações	21	99
52	2025-10-04	Curativo	Diagnóstico Clínico	Sem complicações	117	58
53	2025-04-21	Castração	Diagnóstico Clínico	Sem complicações	93	64
54	2026-12-10	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	70	83
55	2025-08-21	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	40	88
56	2025-11-07	Castração	Diagnóstico Clínico	Sem complicações	21	48
57	2025-03-28	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	121	73
58	2025-01-13	Castração	Diagnóstico Clínico	Sem complicações	82	71
59	2025-12-10	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	3	73
60	2025-06-20	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	70	108
61	2026-07-01	Curativo	Diagnóstico Clínico	Sem complicações	4	20
62	2025-05-05	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	81	28
63	2026-12-05	Castração	Diagnóstico Clínico	Sem complicações	123	119
64	2026-10-18	Castração	Diagnóstico Clínico	Sem complicações	129	97
65	2025-09-23	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	46	103
66	2026-05-01	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	107	67
67	2025-04-01	Curativo	Diagnóstico Clínico	Sem complicações	96	110
68	2026-08-22	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	59	12
69	2026-04-23	Castração	Diagnóstico Clínico	Sem complicações	22	126
70	2026-08-23	Castração	Diagnóstico Clínico	Sem complicações	24	11
71	2025-01-23	Castração	Diagnóstico Clínico	Sem complicações	72	106
72	2025-11-30	Curativo	Diagnóstico Clínico	Sem complicações	86	79
73	2026-11-21	Curativo	Diagnóstico Clínico	Sem complicações	22	89
74	2026-05-27	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	65	28
75	2025-07-22	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	119	84
76	2025-07-24	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	43	104
77	2025-09-04	Castração	Diagnóstico Clínico	Sem complicações	117	104
78	2026-10-29	Curativo	Diagnóstico Clínico	Sem complicações	6	70
79	2025-03-03	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	67	106
80	2025-03-29	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	70	17
81	2026-01-08	Curativo	Diagnóstico Clínico	Sem complicações	70	63
82	2026-06-19	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	55	47
83	2026-05-22	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	105	129
84	2025-08-22	Castração	Diagnóstico Clínico	Sem complicações	30	10
85	2025-08-30	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	128	22
86	2026-08-22	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	122	42
87	2025-09-25	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	44	101
88	2026-10-17	Curativo	Diagnóstico Clínico	Sem complicações	121	10
89	2025-08-29	Curativo	Diagnóstico Clínico	Sem complicações	68	34
90	2026-05-06	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	94	126
91	2025-11-19	Castração	Diagnóstico Clínico	Sem complicações	71	6
92	2026-07-01	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	87	1
93	2026-05-23	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	45	37
94	2025-08-25	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	30	53
95	2025-03-14	Curativo	Diagnóstico Clínico	Sem complicações	11	13
96	2025-12-31	Curativo	Diagnóstico Clínico	Sem complicações	68	125
97	2025-04-17	Curativo	Diagnóstico Clínico	Sem complicações	107	51
98	2025-05-02	Castração	Diagnóstico Clínico	Sem complicações	89	1
99	2026-09-18	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	66	45
100	2025-08-09	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	73	5
101	2025-11-27	Castração	Diagnóstico Clínico	Sem complicações	17	116
102	2026-11-21	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	92	44
103	2026-07-06	Castração	Diagnóstico Clínico	Sem complicações	108	54
104	2025-03-24	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	19	38
105	2026-04-07	Curativo	Diagnóstico Clínico	Sem complicações	46	109
106	2025-06-29	Curativo	Diagnóstico Clínico	Sem complicações	13	24
107	2025-03-29	Curativo	Diagnóstico Clínico	Sem complicações	122	71
108	2025-09-16	Curativo	Diagnóstico Clínico	Sem complicações	95	27
109	2025-06-23	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	41	96
110	2026-05-17	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	22	119
111	2025-08-19	Curativo	Diagnóstico Clínico	Sem complicações	45	24
112	2026-05-28	Castração	Diagnóstico Clínico	Sem complicações	26	88
113	2025-11-27	Castração	Diagnóstico Clínico	Sem complicações	110	7
114	2026-07-03	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	39	45
115	2026-10-24	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	51	48
116	2026-12-11	Castração	Diagnóstico Clínico	Sem complicações	81	108
117	2025-11-29	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	81	67
118	2025-08-14	Castração	Diagnóstico Clínico	Sem complicações	79	39
119	2025-11-28	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	25	45
120	2025-01-08	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	78	28
121	2025-05-25	Castração	Diagnóstico Clínico	Sem complicações	55	42
122	2026-12-06	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	76	72
123	2025-11-22	Curativo	Diagnóstico Clínico	Sem complicações	88	50
124	2026-10-31	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	37	53
125	2026-10-10	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	57	126
126	2026-05-03	Castração	Diagnóstico Clínico	Sem complicações	129	96
127	2025-02-20	Consulta de Triagem	Diagnóstico Clínico	Sem complicações	45	46
128	2026-05-30	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	36	43
129	2026-06-02	Castração	Diagnóstico Clínico	Sem complicações	14	118
130	2026-11-05	Vacinação Antirrábica	Diagnóstico Clínico	Sem complicações	5	66
\.


--
-- Data for Name: devolucao; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.devolucao (id_devolucao, data_devolucao, motivo, situacao_pos_retorno, id_adocao) FROM stdin;
1	2026-02-03	Alergia na família	Reintegrado ao abrigo	1
2	2026-01-22	Alergia na família	Reintegrado ao abrigo	2
3	2026-12-03	Problemas financeiros	Reintegrado ao abrigo	3
4	2026-03-05	Incompatibilidade com outro animal	Reintegrado ao abrigo	4
5	2026-10-06	Incompatibilidade com outro animal	Reintegrado ao abrigo	5
6	2026-12-12	Problemas financeiros	Reintegrado ao abrigo	6
7	2026-09-22	Mudança de imóvel	Reintegrado ao abrigo	7
8	2026-07-02	Alergia na família	Reintegrado ao abrigo	8
9	2026-06-09	Alergia na família	Reintegrado ao abrigo	9
10	2026-12-12	Problemas financeiros	Reintegrado ao abrigo	10
\.


--
-- Data for Name: permanencia_abrigo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.permanencia_abrigo (id_permanencia, data_entrada, data_saida, id_animal, id_abrigo) FROM stdin;
2	2025-01-19	2025-03-03	56	127
3	2025-05-10	2025-06-22	4	39
4	2025-06-29	2025-07-25	26	109
5	2025-01-24	2025-03-31	112	63
6	2025-10-01	2025-11-29	81	56
7	2025-06-28	2025-07-17	12	75
8	2025-08-30	2025-09-10	116	105
9	2025-02-14	2025-03-21	124	87
10	2025-01-23	2025-03-01	125	28
11	2025-07-23	2025-08-18	35	100
12	2025-12-25	2026-01-22	74	47
13	2025-02-28	2025-05-28	115	7
14	2025-08-20	2025-11-03	130	127
15	2025-06-02	2025-07-20	68	34
16	2025-10-08	2026-01-05	68	83
17	2025-03-07	2025-03-29	43	88
18	2025-01-13	2025-04-08	66	60
19	2025-06-17	2025-07-02	113	109
20	2025-01-23	2025-03-03	51	74
21	2025-04-17	2025-07-01	23	114
22	2025-03-21	2025-04-05	104	50
23	2025-11-03	2026-01-26	87	99
24	2025-09-21	2025-10-08	112	46
25	2025-02-09	2025-02-16	67	130
26	2025-02-27	2025-03-11	61	84
27	2025-04-06	2025-05-17	123	116
28	2025-07-07	2025-08-06	10	9
29	2025-06-30	2025-07-10	47	126
30	2025-11-18	2026-01-20	96	116
31	2025-06-07	2025-08-15	124	22
32	2025-01-19	2025-02-02	4	130
33	2025-02-21	2025-03-03	35	52
34	2025-03-10	2025-03-19	53	16
35	2025-08-09	2025-09-30	69	128
36	2025-09-13	2025-09-28	33	61
37	2025-09-12	2025-11-10	41	126
38	2025-11-28	2025-12-25	10	69
39	2025-06-29	2025-08-04	52	18
40	2025-07-25	2025-08-13	25	68
41	2025-06-09	2025-07-09	49	114
42	2025-07-23	2025-07-30	9	24
43	2025-03-24	2025-04-08	47	13
44	2025-12-22	2026-02-13	99	110
45	2025-02-28	2025-03-23	3	84
46	2025-06-21	2025-09-06	60	39
47	2025-10-08	2025-10-29	85	6
48	2025-09-10	2025-09-21	23	65
49	2025-07-29	2025-09-18	115	107
50	2025-02-02	2025-02-23	109	91
51	2025-12-25	2026-01-16	65	23
52	2025-04-14	2025-07-13	26	32
53	2025-05-19	2025-07-12	45	12
54	2025-04-17	2025-05-13	87	130
55	2025-10-04	2025-11-09	35	122
56	2025-02-20	2025-04-14	49	53
57	2025-10-24	2025-11-15	85	28
58	2025-01-20	2025-01-31	44	76
59	2025-11-09	2025-12-07	73	78
60	2025-03-23	2025-04-12	72	64
61	2025-03-03	2025-04-06	82	121
62	2025-08-30	2025-09-23	27	4
63	2025-10-09	2025-11-14	86	116
64	2025-10-16	2026-01-02	102	32
65	2025-11-10	2025-12-26	50	14
66	2025-11-03	2025-12-21	93	37
67	2025-03-02	2025-05-29	27	22
68	2025-02-27	2025-04-25	125	36
69	2025-10-10	2026-01-04	84	68
70	2025-01-18	2025-02-05	83	105
71	2025-08-25	2025-09-22	28	109
72	2025-02-26	2025-03-12	48	26
73	2025-03-01	2025-04-25	68	73
74	2025-06-29	2025-08-17	66	18
75	2025-11-16	2026-01-02	126	14
76	2025-09-24	2025-10-23	71	8
77	2025-11-13	2026-01-25	57	78
78	2025-04-23	2025-07-18	79	17
79	2025-11-20	2025-12-08	1	126
80	2025-01-13	2025-01-26	68	123
81	2025-10-07	2025-11-14	33	9
82	2025-05-30	2025-06-07	73	17
83	2025-09-26	2025-10-03	89	60
84	2025-06-23	2025-07-02	17	27
85	2025-10-27	2025-12-20	81	37
86	2025-01-31	2025-02-10	64	76
87	2025-07-24	2025-10-04	71	40
88	2025-01-02	2025-02-01	80	9
89	2025-08-24	2025-10-16	74	26
90	2025-07-06	2025-07-27	77	122
91	2025-08-21	2025-08-28	86	60
92	2025-04-29	2025-06-22	85	97
93	2025-03-16	2025-03-28	16	29
94	2025-02-19	2025-02-26	114	83
95	2025-04-26	2025-05-06	128	4
96	2025-12-20	2025-12-26	30	89
97	2025-12-20	2026-01-21	128	26
98	2025-01-07	2025-01-24	116	35
99	2025-09-03	2025-09-23	120	44
100	2025-03-09	2025-04-21	82	73
101	2025-10-16	2025-10-28	72	96
102	2025-03-14	2025-05-30	63	23
103	2025-04-07	2025-04-23	51	8
104	2025-01-03	2025-03-31	40	110
105	2025-05-18	2025-06-26	10	30
106	2025-09-25	2025-11-23	85	53
107	2025-07-21	2025-07-30	98	101
108	2025-03-02	2025-04-03	46	69
109	2025-11-05	2025-12-28	92	107
110	2025-12-07	2026-02-12	93	26
111	2025-08-24	2025-11-09	71	109
112	2025-05-31	2025-07-06	33	29
113	2025-01-21	2025-03-30	120	33
114	2025-12-26	2026-02-09	125	83
115	2025-07-07	2025-07-17	15	9
116	2025-10-09	2025-11-14	10	55
117	2025-05-29	2025-07-20	70	57
118	2025-06-18	2025-07-12	115	88
119	2025-01-22	2025-03-30	120	114
120	2025-04-11	2025-06-30	70	71
121	2025-01-09	2025-03-01	32	77
122	2025-04-21	2025-06-30	27	88
123	2025-10-23	2025-12-18	70	20
124	2025-01-19	2025-02-17	70	10
125	2025-08-30	2025-10-16	26	43
126	2025-03-20	2025-06-03	7	88
127	2025-08-09	2025-11-02	16	61
128	2025-07-13	2025-08-17	74	95
129	2025-05-29	2025-07-28	39	106
130	2025-09-14	2025-11-01	118	33
1	2025-07-30	2026-10-15	89	92
131	2026-12-05	\N	17	1
132	2026-12-05	\N	18	1
133	2026-12-05	\N	19	1
134	2026-12-05	\N	20	1
135	2026-12-05	\N	21	1
136	2026-12-05	\N	22	1
\.


--
-- Data for Name: resgate; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.resgate (id_resgate, data_resgate, local_resgate, situacao_encontrada, id_animal, id_responsavel) FROM stdin;
1	2024-09-24	Av. Plácido Castelo	Fuga	103	21
2	2024-08-09	Av. Bezerra de Menezes	Atropelamento	93	6
3	2025-02-24	Av. Washington Soares	Fuga	41	107
4	2025-10-26	Rua 13 de Maio	Maus tratos	79	54
5	2024-09-09	Av. Plácido Castelo	Atropelamento	21	70
6	2024-08-15	Rua Tenente Cravo	Maus tratos	126	71
7	2025-04-16	Rua 13 de Maio	Atropelamento	99	50
8	2025-11-20	Av. Washington Soares	Atropelamento	19	3
9	2024-11-11	Rua Tenente Cravo	Fuga	20	111
10	2024-03-10	Rua José de Alencar	Fuga	12	110
11	2025-09-21	Rua Tenente Cravo	Fuga	109	59
12	2024-04-17	Av. Bezerra de Menezes	Abandono em via pública	93	71
13	2025-02-16	Av. Plácido Castelo	Maus tratos	115	90
14	2025-01-26	Rua 13 de Maio	Maus tratos	127	38
15	2025-12-07	Av. Bezerra de Menezes	Atropelamento	103	76
16	2024-03-20	Rua José de Alencar	Abandono em via pública	4	48
17	2025-05-27	Av. Bezerra de Menezes	Fuga	33	86
18	2025-07-20	Av. Plácido Castelo	Abandono em via pública	95	120
19	2025-09-21	Rua Tenente Cravo	Atropelamento	17	125
20	2025-01-22	Av. Washington Soares	Atropelamento	65	104
21	2025-11-13	Av. Plácido Castelo	Atropelamento	118	89
22	2024-11-20	Rua 13 de Maio	Fuga	106	110
23	2024-01-12	Rua Tenente Cravo	Fuga	93	75
24	2025-10-18	Av. Washington Soares	Abandono em via pública	106	126
25	2024-03-01	Av. Washington Soares	Atropelamento	129	87
26	2024-07-11	Av. Plácido Castelo	Atropelamento	48	67
27	2024-11-07	Av. Washington Soares	Atropelamento	18	126
28	2025-04-08	Av. Bezerra de Menezes	Abandono em via pública	105	72
29	2024-02-13	Rua José de Alencar	Abandono em via pública	4	19
30	2025-08-03	Av. Plácido Castelo	Atropelamento	44	36
31	2025-09-23	Av. Plácido Castelo	Abandono em via pública	84	117
32	2024-12-14	Av. Plácido Castelo	Fuga	11	122
33	2025-05-18	Rua 13 de Maio	Fuga	78	91
34	2025-05-01	Av. Washington Soares	Maus tratos	8	29
35	2025-01-29	Av. Washington Soares	Abandono em via pública	55	49
36	2024-05-23	Rua 13 de Maio	Maus tratos	124	72
37	2024-11-17	Av. Plácido Castelo	Fuga	55	82
38	2024-05-02	Av. Plácido Castelo	Fuga	54	128
39	2025-10-12	Av. Washington Soares	Atropelamento	49	104
40	2025-02-18	Rua 13 de Maio	Fuga	124	20
41	2024-11-10	Rua 13 de Maio	Abandono em via pública	36	58
42	2024-04-03	Rua José de Alencar	Fuga	95	35
43	2025-07-17	Rua 13 de Maio	Atropelamento	30	58
44	2024-06-26	Rua Tenente Cravo	Atropelamento	70	65
45	2024-01-14	Av. Bezerra de Menezes	Abandono em via pública	11	107
46	2024-10-12	Rua José de Alencar	Abandono em via pública	80	53
47	2024-05-05	Av. Bezerra de Menezes	Abandono em via pública	51	87
48	2025-08-13	Av. Plácido Castelo	Abandono em via pública	26	75
49	2025-12-13	Av. Washington Soares	Fuga	122	73
50	2024-10-26	Av. Plácido Castelo	Fuga	98	102
51	2024-06-22	Rua Tenente Cravo	Atropelamento	20	35
52	2025-01-07	Rua Tenente Cravo	Abandono em via pública	7	77
53	2025-10-12	Rua José de Alencar	Atropelamento	95	18
54	2024-03-21	Rua Tenente Cravo	Atropelamento	47	101
55	2025-10-01	Av. Bezerra de Menezes	Abandono em via pública	92	16
56	2024-06-30	Rua 13 de Maio	Maus tratos	13	93
57	2024-05-29	Av. Washington Soares	Atropelamento	91	79
58	2025-03-15	Av. Plácido Castelo	Fuga	89	24
59	2025-10-07	Av. Washington Soares	Abandono em via pública	14	5
60	2025-10-04	Av. Plácido Castelo	Atropelamento	18	80
61	2025-01-29	Av. Bezerra de Menezes	Fuga	85	116
62	2024-07-01	Rua Tenente Cravo	Abandono em via pública	53	69
63	2025-06-18	Av. Washington Soares	Abandono em via pública	13	44
64	2024-06-01	Rua 13 de Maio	Fuga	66	9
65	2025-06-15	Av. Washington Soares	Abandono em via pública	57	61
66	2025-05-29	Av. Bezerra de Menezes	Abandono em via pública	1	88
67	2025-08-29	Rua Tenente Cravo	Maus tratos	109	30
68	2025-09-23	Rua José de Alencar	Abandono em via pública	113	95
69	2024-11-28	Rua José de Alencar	Fuga	80	62
70	2024-09-26	Av. Bezerra de Menezes	Atropelamento	69	79
71	2025-11-08	Av. Bezerra de Menezes	Maus tratos	82	93
72	2025-09-27	Rua Tenente Cravo	Abandono em via pública	43	23
73	2025-04-20	Av. Plácido Castelo	Abandono em via pública	105	24
74	2025-10-09	Rua José de Alencar	Atropelamento	55	3
75	2025-11-01	Rua José de Alencar	Atropelamento	94	37
76	2025-02-27	Av. Washington Soares	Maus tratos	81	127
77	2025-06-18	Rua 13 de Maio	Maus tratos	84	30
78	2025-11-29	Rua Tenente Cravo	Abandono em via pública	122	104
79	2024-04-26	Rua José de Alencar	Fuga	62	48
80	2024-12-17	Rua 13 de Maio	Fuga	61	117
81	2024-02-06	Rua Tenente Cravo	Atropelamento	50	7
82	2025-05-27	Av. Plácido Castelo	Maus tratos	99	41
83	2025-04-02	Rua 13 de Maio	Abandono em via pública	34	108
84	2024-10-07	Av. Bezerra de Menezes	Fuga	41	127
85	2024-10-28	Rua José de Alencar	Atropelamento	3	69
86	2024-07-29	Av. Plácido Castelo	Maus tratos	75	27
87	2025-05-16	Rua José de Alencar	Atropelamento	23	71
88	2025-12-03	Rua Tenente Cravo	Abandono em via pública	44	86
89	2024-04-14	Av. Bezerra de Menezes	Abandono em via pública	20	102
90	2025-10-23	Av. Bezerra de Menezes	Atropelamento	103	115
91	2025-01-02	Rua Tenente Cravo	Abandono em via pública	105	6
92	2025-01-07	Av. Washington Soares	Maus tratos	89	50
93	2025-06-15	Rua José de Alencar	Abandono em via pública	8	115
94	2025-05-02	Av. Plácido Castelo	Maus tratos	58	23
95	2025-04-04	Av. Bezerra de Menezes	Atropelamento	8	100
96	2024-02-18	Av. Plácido Castelo	Atropelamento	97	124
97	2025-01-29	Av. Bezerra de Menezes	Fuga	115	116
98	2025-06-07	Rua José de Alencar	Atropelamento	111	130
99	2025-08-17	Rua Tenente Cravo	Maus tratos	120	117
100	2025-12-25	Rua 13 de Maio	Maus tratos	49	75
101	2024-05-08	Rua José de Alencar	Atropelamento	81	108
102	2025-12-20	Rua 13 de Maio	Maus tratos	47	112
103	2025-11-19	Av. Washington Soares	Abandono em via pública	113	86
104	2024-09-30	Rua Tenente Cravo	Atropelamento	72	26
105	2024-12-03	Av. Bezerra de Menezes	Atropelamento	122	49
106	2024-08-11	Rua Tenente Cravo	Abandono em via pública	118	73
107	2025-11-14	Rua José de Alencar	Atropelamento	100	49
108	2024-01-15	Av. Bezerra de Menezes	Fuga	101	25
109	2025-07-26	Av. Plácido Castelo	Maus tratos	130	61
110	2024-08-04	Av. Plácido Castelo	Atropelamento	48	14
111	2024-11-22	Av. Bezerra de Menezes	Maus tratos	80	29
112	2025-01-16	Rua José de Alencar	Abandono em via pública	27	107
113	2025-11-14	Av. Washington Soares	Atropelamento	6	120
114	2025-05-29	Rua Tenente Cravo	Fuga	68	52
115	2025-10-23	Rua Tenente Cravo	Maus tratos	117	60
116	2025-03-05	Rua 13 de Maio	Fuga	23	48
117	2025-05-23	Rua Tenente Cravo	Abandono em via pública	96	90
118	2025-10-06	Av. Bezerra de Menezes	Atropelamento	84	29
119	2025-03-26	Av. Bezerra de Menezes	Atropelamento	33	107
120	2024-02-11	Av. Plácido Castelo	Maus tratos	36	16
121	2025-11-03	Rua José de Alencar	Atropelamento	100	48
122	2025-03-29	Av. Washington Soares	Atropelamento	54	108
123	2025-04-02	Rua Tenente Cravo	Atropelamento	101	110
124	2025-09-17	Rua 13 de Maio	Maus tratos	97	124
125	2024-07-20	Av. Plácido Castelo	Atropelamento	70	26
126	2025-08-03	Av. Washington Soares	Fuga	8	54
127	2025-04-27	Av. Washington Soares	Atropelamento	75	97
128	2024-06-13	Rua José de Alencar	Fuga	92	3
129	2024-02-16	Av. Bezerra de Menezes	Atropelamento	30	80
130	2025-10-22	Rua Tenente Cravo	Maus tratos	128	42
\.


--
-- Data for Name: responsavel; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.responsavel (id_responsavel, cpf, nome, email) FROM stdin;
1	958.154.356-27	Yan Guerra	costaluiz-felipe@example.org
2	690.864.606-82	Valentim Carvalho	marcelogomes@example.com
3	440.332.474-67	Emanuelly Duarte	hmacedo@example.net
4	778.829.864-61	Emilly Alves	levi58@example.net
5	551.755.222-64	Caroline Brito	gael62@example.org
6	677.165.282-38	Sr. José Pedro da Cunha	albuquerquejuliana@example.com
7	400.016.593-32	Ana Carolina Guerra	pedro97@example.com
8	986.869.393-41	Dra. Maya Alves	bianca41@example.com
9	739.535.716-72	Arthur Miguel Cardoso	ana-julia06@example.net
10	143.767.107-17	Maria Laura da Cunha	rafaelalmeida@example.org
11	242.395.856-00	Julia Fernandes	daniel03@example.com
12	025.178.737-04	Kamilly Fernandes	evelynfogaca@example.com
13	654.751.618-01	Dr. Arthur Miguel Porto	enzo-gabrielda-rosa@example.com
14	527.195.863-90	Matteo Garcia	nicolecaldeira@example.org
15	135.376.182-71	Luiz Henrique Carvalho	vcorreia@example.net
16	064.489.991-32	Ana Cavalcanti	valentina22@example.org
17	858.603.321-90	Isadora Cardoso	duartemaria-vitoria@example.org
18	873.663.915-06	Dr. Luiz Felipe Barros	vasconceloserick@example.com
19	726.145.386-20	Maria Luiza Dias	matteomartins@example.org
20	897.385.245-04	Srta. Marina da Mata	isaac54@example.com
21	252.317.256-92	Alícia Novaes	julia51@example.net
22	746.687.546-76	Murilo Silveira	antonioda-mata@example.net
23	715.688.840-44	Dante Ribeiro	beatriz03@example.com
24	563.517.919-36	Gabrielly Pereira	ana-luizabarros@example.net
25	455.109.055-73	Ravy Ribeiro	caroline55@example.net
26	443.261.438-27	Fernanda Freitas	olivia64@example.org
27	588.765.589-50	Ayla Moraes	mariana55@example.com
28	198.129.853-36	Heitor Alves	nda-costa@example.com
29	555.728.458-33	Dr. Matteo Nascimento	kevinpereira@example.net
30	711.775.882-18	Felipe Carvalho	valentina52@example.com
31	167.646.993-13	Maria Clara Nogueira	martinsjoana@example.org
32	915.403.868-56	Sr. Enrico Montenegro	fernandolima@example.net
33	481.292.194-50	Natália Fonseca	ana-luizapires@example.net
34	496.087.107-58	Eduarda Camargo	nicolasramos@example.com
35	199.096.972-03	Dr. Anthony Mendes	wda-mata@example.com
36	911.233.606-85	Lunna Sá	emanuel77@example.com
37	578.982.005-00	Bianca Gomes	epimenta@example.net
38	081.105.297-47	Vicente Campos	leandro47@example.org
39	386.458.445-08	Esther Vargas	pastormaria-laura@example.net
40	354.275.728-48	Dr. Pedro Sousa	fogacaraquel@example.org
41	913.201.411-29	Maria Liz Abreu	matteoaragao@example.com
42	712.329.076-34	Dra. Bruna Machado	fogacamaria-helena@example.net
43	609.816.421-52	João Lucas Costela	da-pazcaio@example.com
44	907.555.540-78	Sr. Vitor Gabriel Gonçalves	pborges@example.org
45	030.612.553-62	Enzo Gabriel Martins	almeidacatarina@example.org
46	719.878.466-64	Sr. Thales Novaes	carvalhoalexandre@example.com
47	066.639.060-62	Isaac Camargo	tda-cruz@example.net
48	665.359.377-04	Aylla da Cruz	ksa@example.net
49	994.005.190-52	Laís Cassiano	oporto@example.org
50	412.388.944-10	José Machado	smelo@example.com
51	815.292.992-17	Dra. Lunna Cavalcante	da-conceicaohelena@example.org
52	663.635.963-35	Isabelly Cavalcanti	breno93@example.com
53	145.434.030-45	Sophie Fernandes	julia38@example.net
54	269.583.324-58	Maria Julia Pinto	ryan89@example.com
55	378.124.391-51	Esther Freitas	nogueiraenzo-gabriel@example.org
56	134.358.023-40	Calebe Azevedo	kevin76@example.org
57	681.783.102-44	Nina Brito	isa@example.org
58	048.044.300-91	Paulo Porto	da-cunhazoe@example.net
59	219.016.374-92	Henry Gabriel Fonseca	jesusenzo@example.net
60	724.652.855-56	Arthur Gabriel Novais	sara74@example.com
61	782.974.359-20	Daniel Pereira	alexandrecosta@example.net
62	567.913.666-05	Bianca Freitas	rsa@example.com
63	553.733.243-45	Ana Clara Pereira	santosana-beatriz@example.net
64	971.323.870-22	Benjamin Barbosa	luiz-gustavoaragao@example.net
65	386.465.601-04	Heloísa Camargo	caldeiradiego@example.net
66	870.487.784-58	Dr. Gabriel Aragão	jdas-neves@example.com
67	691.304.584-04	Clara Viana	da-pazgabriel@example.org
68	427.513.760-45	Gael Martins	xbarbosa@example.com
69	980.505.123-47	Brenda Nogueira	salesrael@example.com
70	578.112.126-92	Sr. Gabriel Teixeira	eloahmelo@example.org
71	956.295.939-27	Sra. Olívia Porto	das-neveskevin@example.com
72	489.721.980-99	Dr. Kaique Cardoso	azevedoana@example.com
73	022.503.080-20	Stephany Jesus	valentina93@example.org
74	367.944.633-00	Jade Novais	isis81@example.net
75	670.466.016-07	Bárbara Silva	joaquim41@example.org
76	462.290.094-71	Matteo Ramos	miguelsampaio@example.net
77	334.444.033-05	Yago Sousa	xda-luz@example.com
78	928.775.871-93	Emanuelly Câmara	ana-luizapinto@example.com
79	449.878.662-93	Maitê Sampaio	teixeirahellena@example.net
80	574.161.082-09	Dr. Henry Gabriel da Luz	apollo42@example.net
81	972.979.052-32	Miguel Albuquerque	heloisaborges@example.net
82	376.700.076-80	Caroline Almeida	mendoncacaua@example.org
83	517.181.223-30	Guilherme Andrade	sabrina87@example.com
84	660.478.832-65	Bruno Abreu	benjaminda-cruz@example.net
85	208.029.337-00	Pedro Monteiro	fernandesclara@example.org
86	820.814.501-78	Milena Melo	fernandesmelina@example.net
87	756.280.814-77	Ryan Rodrigues	moraeslarissa@example.org
88	381.585.999-90	Maria Luiza Melo	ana-sophia48@example.com
89	039.804.759-64	Dr. Gael Henrique da Cunha	carvalhovitor@example.org
90	496.612.874-90	Valentim Cavalcante	ribeiroluiz-fernando@example.org
91	589.736.024-38	Heloisa Martins	vianaemanuella@example.org
92	386.556.423-20	Zoe Aragão	da-conceicaoravi@example.net
93	631.584.994-60	Ravi Lucca Gonçalves	ramosnina@example.org
94	084.105.300-66	Davi Lucas Cunha	steixeira@example.net
95	392.247.880-84	Luiz Miguel Campos	siqueiracaue@example.com
96	184.078.491-11	Henry Gabriel da Costa	diogo65@example.net
97	355.457.323-06	Gael Pires	casa-grandeluiz-gustavo@example.com
98	018.091.286-09	Danilo Moraes	aliciacamargo@example.net
99	058.946.831-65	Davi Lucca Cirino	pedrosampaio@example.net
100	862.795.407-07	Dr. Enzo Gabriel da Paz	smoreira@example.com
101	211.429.618-00	Rebeca das Neves	livia66@example.org
102	297.063.030-30	Maria Júlia Fonseca	kalbuquerque@example.com
103	046.259.863-20	Nicole Caldeira	pintoisadora@example.com
104	235.802.135-04	Otto Gomes	mendescamila@example.com
105	593.430.516-62	Pedro Cavalcante	bernardopacheco@example.net
106	545.297.410-52	Stella Peixoto	qjesus@example.org
107	078.104.968-75	Clara Pinto	ana-livia27@example.net
108	177.822.044-45	Maria Isis da Mata	lucaspires@example.org
109	169.412.682-04	Kaique Macedo	imacedo@example.net
110	315.502.114-47	Sophia Leão	lucas-gabrielmartins@example.org
111	217.157.430-59	Carolina Porto	kaique92@example.org
112	413.351.062-35	Sr. Pedro Vieira	santosleticia@example.net
113	208.039.209-38	Maria Cecília Porto	bella00@example.com
114	673.959.180-61	Dr. Asafe da Luz	novaesmiguel@example.com
115	596.879.490-90	Danilo Oliveira	allana44@example.com
116	013.472.610-36	Eloá Ferreira	breno92@example.net
117	855.872.620-57	Felipe Câmara	opires@example.org
118	667.580.582-71	Ravi da Rosa	nicole05@example.net
119	260.338.977-73	Sr. Vitor da Mata	luara18@example.com
120	726.324.347-42	Oliver Rezende	nramos@example.net
121	666.249.026-12	Kamilly Marques	ymacedo@example.org
122	675.455.376-61	Vicente Lopes	da-conceicaothiago@example.org
123	986.391.286-77	Dr. Nathan Teixeira	moraesdante@example.net
124	473.591.663-65	Enzo Gabriel Casa Grande	cirinomelissa@example.com
125	519.801.367-69	Melina Nascimento	mendoncagabriela@example.net
126	555.546.448-72	Manuella Dias	afernandes@example.com
127	039.259.766-71	Dra. Maria Sophia Mendonça	nogueirazoe@example.net
128	430.823.504-96	Gabriela Jesus	bryan32@example.org
129	001.107.405-13	Rebeca Martins	ana-julia57@example.net
130	019.381.679-29	Davi Miguel Machado	mendesalana@example.com
\.


--
-- Data for Name: telefone_abrigo; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.telefone_abrigo (id_abrigo, numero) FROM stdin;
1	+55 75 93440-7968
2	+55 81 94134-2977
3	+55 85 91047-2841
4	+55 12 97794-4762
5	+55 67 96642-1768
6	+55 21 98585-4941
7	69 99128-3729
8	+55 32 94698-9863
9	66 96990-2499
10	17 94404-9313
11	34 92764-5043
12	+55 69 98661-8488
13	94 95138-1108
14	67 99235-9928
15	+55 69 91183-7755
16	+55 65 98925-1473
17	+55 67 97320-9655
18	+55 19 93781-5626
19	+55 47 95773-8720
20	87 96199-4674
21	+55 88 96930-4842
22	+55 71 93205-9217
23	34 98343-0134
24	82 97530-0294
25	53 98650-7027
26	+55 28 91973-3769
27	+55 65 99540-0772
28	+55 37 91918-9953
29	+55 89 95421-3978
30	12 93594-4452
31	77 97907-0940
32	95 93931-8783
33	38 93940-5512
34	+55 71 94389-4579
35	+55 51 95872-8640
36	22 98654-7208
37	85 96686-5068
38	+55 55 96006-8630
39	+55 51 93435-4456
40	89 92688-1703
41	71 96123-8391
42	+55 12 96431-3293
43	92 90483-9970
44	+55 84 97496-4199
45	43 99310-6442
46	45 90627-5821
47	+55 92 91004-6787
48	+55 42 90934-7681
49	+55 15 91700-1333
50	+55 35 95633-8250
51	+55 22 91008-2183
52	16 98045-3418
53	+55 96 90401-6429
54	+55 84 98641-3776
55	87 98641-2799
56	+55 15 92962-7611
57	+55 18 94358-9070
58	24 96321-9045
59	+55 99 92418-3164
60	+55 48 94011-5748
61	15 99807-6468
62	55 91524-1874
63	66 94939-1590
64	37 97946-7342
65	+55 84 99782-5171
66	+55 63 97308-0669
67	+55 64 97890-0144
68	18 98812-8136
69	+55 22 97470-5728
70	+55 55 90744-2224
71	+55 19 92182-9846
72	+55 46 97945-1697
73	34 98937-1361
74	18 92232-3955
75	+55 34 91638-9373
76	+55 41 96832-6901
77	89 92355-1438
78	61 96832-6337
79	+55 97 97182-4520
80	93 97763-8936
81	+55 82 95705-9738
82	12 91338-5402
83	51 98590-5276
84	+55 75 95617-3458
85	+55 21 95154-4940
86	+55 73 90126-8118
87	34 93582-5922
88	87 95080-2361
89	+55 41 93523-1870
90	35 93623-3742
91	28 92802-9136
92	+55 31 97402-3940
93	+55 37 97706-6095
94	+55 48 92525-6262
95	+55 84 94330-7973
96	68 92509-1426
97	41 97638-6973
98	+55 96 91438-2303
99	93 96524-6221
100	17 95015-3026
101	+55 18 96612-0683
102	55 96800-5550
103	+55 86 92035-1421
104	66 95704-5739
105	51 91438-7986
106	46 91551-1015
107	22 92917-4351
108	+55 99 90695-5370
109	77 94317-0246
110	+55 13 90296-0140
111	+55 44 99030-2051
112	33 99853-4331
113	69 91969-3414
114	54 91130-8482
115	+55 41 94423-6003
116	+55 46 92119-5643
117	+55 64 99203-4238
118	37 98977-5697
119	+55 17 94701-6648
120	95 91939-7567
121	35 97161-2039
122	79 90769-4305
123	+55 45 95421-3269
124	+55 48 91754-8121
125	+55 93 97583-2447
126	18 98554-2608
127	82 91951-5382
128	81 96204-7532
129	+55 28 95238-7160
130	+55 22 94628-0980
\.


--
-- Data for Name: telefone_adotante; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.telefone_adotante (id_adotante, numero) FROM stdin;
1	75 97433-6808
2	+55 51 99202-2583
3	97 91922-0754
4	51 93046-8703
5	66 94984-9296
6	53 97794-3273
7	69 97651-4496
8	83 90892-5947
9	+55 95 95490-6513
10	77 95201-3626
11	+55 61 95960-0574
12	+55 38 96429-4724
13	+55 74 96925-3710
14	+55 24 95367-2847
15	77 93316-9341
16	21 92539-1844
17	+55 12 94127-8324
18	94 95596-1374
19	62 96321-7263
20	71 97885-2468
21	54 97533-4679
22	+55 15 91463-6979
23	+55 19 90939-5817
24	45 99426-5539
25	85 92021-7376
26	83 93968-4610
27	13 98298-8132
28	+55 53 96369-0091
29	62 98184-4555
30	+55 46 90803-3438
31	22 98907-1931
32	16 90818-3691
33	88 94034-7534
34	+55 53 93789-7742
35	11 92624-8476
36	+55 84 92032-3454
37	32 98775-2462
38	+55 62 91855-5064
39	44 93142-9013
40	21 97966-0073
41	+55 86 94527-9468
42	96 98160-4179
43	+55 45 90363-8517
44	+55 41 91270-9299
45	53 92754-6148
46	+55 22 92211-4532
47	+55 98 92215-9393
48	33 91561-2040
49	+55 38 92441-7420
50	64 91863-4485
51	18 90688-8202
52	+55 96 91985-1832
53	11 98871-0251
54	+55 71 99497-0820
55	+55 46 97629-8250
56	+55 66 97527-1397
57	+55 98 92129-4273
58	62 93399-5086
59	48 93019-3752
60	79 91526-3984
61	+55 62 97999-8934
62	86 90944-6177
63	+55 34 99454-4867
64	+55 83 93796-6184
65	+55 77 92445-6651
66	28 95256-3539
67	+55 38 93547-8863
68	43 96577-6450
69	+55 83 98236-6082
70	73 99637-4155
71	+55 89 95652-5569
72	24 96957-9718
73	+55 77 99028-6115
74	+55 88 95044-5126
75	+55 53 94443-0136
76	+55 42 93241-1641
77	73 90953-7959
78	+55 98 97875-5850
79	27 92942-7056
80	31 93918-6033
81	+55 12 94086-4303
82	99 97903-8348
83	+55 41 92305-0362
84	97 91216-5162
85	+55 96 96546-0396
86	+55 21 94433-7664
87	88 95532-2638
88	41 97720-5113
89	94 96831-3246
90	17 97500-9147
91	+55 32 94335-4545
92	93 94697-5844
93	+55 96 94096-0674
94	+55 49 96746-6135
95	+55 31 99893-7220
96	93 92443-2436
97	53 90220-3711
98	54 90795-6555
99	+55 62 96415-5745
100	24 97728-3842
101	+55 92 93084-3817
102	+55 38 95254-9881
103	47 98943-2614
104	+55 99 95032-9639
105	+55 64 94986-3391
106	53 93994-3333
107	+55 96 95771-2495
108	+55 75 91814-8779
109	+55 88 91368-9585
110	+55 51 91060-7314
111	89 98410-8931
112	+55 14 94427-3453
113	+55 75 97944-0612
114	+55 37 99558-5557
115	+55 84 96592-6484
116	68 94107-6577
117	67 97632-1145
118	+55 62 96820-9224
119	+55 45 98591-2311
120	63 91270-5740
121	38 99514-3479
122	62 92794-7221
123	37 99431-5624
124	+55 28 90017-8606
125	+55 88 98247-0760
126	86 96026-1399
127	82 95027-9216
128	53 94297-9484
129	+55 62 99166-0355
130	+55 77 90972-5148
\.


--
-- Data for Name: telefone_responsavel; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.telefone_responsavel (id_responsavel, numero) FROM stdin;
1	13 92780-6557
2	95 94744-5929
3	16 95671-8035
4	95 94692-0647
5	+55 62 93481-1613
6	18 94611-9822
7	+55 69 97662-8185
8	27 95807-1699
9	+55 62 99536-3376
10	97 98810-4438
11	66 99784-3869
12	+55 82 96753-6712
13	+55 95 94091-2597
14	28 98088-0187
15	+55 14 93868-8821
16	+55 98 99804-8107
17	14 90967-0960
18	46 94820-1820
19	+55 66 90290-1720
20	41 96783-2405
21	92 95277-6057
22	53 96946-7533
23	+55 51 95703-3592
24	92 97028-1409
25	53 98039-8720
26	+55 98 91019-3365
27	41 93185-9916
28	45 98611-8151
29	53 99099-4706
30	+55 63 90579-6335
31	+55 49 95269-0656
32	+55 98 93714-3790
33	+55 16 90954-1727
34	+55 13 92776-6316
35	+55 14 93887-1357
36	+55 12 99891-8158
37	+55 33 98176-3555
38	+55 37 94192-4464
39	+55 69 96004-5837
40	48 93133-3844
41	+55 35 99484-1598
42	96 92676-8011
43	+55 65 93279-4568
44	65 95836-1257
45	+55 96 98536-1698
46	15 97571-4744
47	+55 35 97127-5579
48	+55 19 95917-3260
49	+55 46 91152-1933
50	+55 22 99584-0069
51	21 96747-5946
52	+55 55 97385-9275
53	+55 37 96374-5611
54	+55 48 90992-4342
55	68 92466-3932
56	+55 13 97735-4051
57	67 90298-1516
58	+55 22 95052-4343
59	+55 22 92864-8156
60	+55 47 99325-1991
61	+55 98 90430-9618
62	+55 94 99879-9778
63	73 96026-6238
64	74 95123-1174
65	+55 73 96040-7753
66	+55 84 97207-6402
67	43 96414-3492
68	64 99747-4391
69	67 95989-2901
70	19 96277-8696
71	53 91768-6445
72	62 99127-9611
73	96 93827-7204
74	+55 27 95713-8605
75	+55 38 94731-8366
76	44 98782-0507
77	66 90596-7277
78	+55 63 97765-7706
79	17 97779-7403
80	+55 63 98767-2021
81	45 98956-5922
82	+55 98 99576-7943
83	+55 88 93131-4450
84	+55 69 96040-9821
85	+55 44 93911-2876
86	75 93536-6232
87	+55 55 97402-0733
88	+55 68 98956-4510
89	69 94760-1233
90	+55 71 99311-7396
91	92 91395-6848
92	43 93334-2042
93	+55 47 97026-4528
94	+55 82 96333-7065
95	49 91861-3980
96	+55 71 96664-8463
97	44 94323-1744
98	+55 51 92955-6168
99	+55 21 93794-3450
100	+55 43 99764-6545
101	+55 86 98030-7466
102	+55 27 94538-5387
103	83 93845-7360
104	19 94539-2475
105	77 93171-6218
106	94 97391-9585
107	+55 85 99821-7435
108	+55 87 97451-5510
109	+55 55 92619-5099
110	68 95502-1970
111	+55 73 91442-3563
112	+55 93 90678-8466
113	31 95474-9248
114	47 97853-7164
115	+55 22 94826-0619
116	+55 17 96780-9993
117	+55 88 92477-0866
118	31 92960-1119
119	+55 97 91930-4287
120	+55 31 90537-5914
121	79 97001-5223
122	88 90731-6616
123	31 98664-3715
124	46 94771-2270
125	65 91256-5318
126	41 92573-6997
127	94 91140-9827
128	+55 33 90903-4818
129	98 90597-1853
130	37 96774-2722
\.


--
-- Data for Name: telefone_veterinario; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.telefone_veterinario (id_veterinario, numero) FROM stdin;
1	+55 18 93177-9862
2	+55 95 91151-2077
3	+55 32 94468-6487
4	+55 14 90486-2402
5	+55 28 97515-4903
6	+55 94 93557-3867
7	95 99815-3135
8	17 98738-8775
9	+55 64 96652-6663
10	+55 41 92802-2088
11	+55 22 99265-4879
12	+55 42 97518-5694
13	95 97928-0228
14	14 95392-4849
15	+55 28 99082-0862
16	47 91256-7585
17	+55 35 94515-1258
18	+55 92 93084-8515
19	+55 18 97077-8140
20	+55 71 90311-5359
21	+55 24 99163-4320
22	67 93639-8957
23	+55 12 97867-9988
24	+55 82 96766-3834
25	97 91894-3284
26	+55 63 90274-6582
27	31 99209-4481
28	+55 17 90384-0858
29	+55 98 94803-9716
30	+55 83 94805-9097
31	+55 12 92921-5968
32	+55 95 91691-8784
33	51 92464-4937
34	+55 83 94258-6012
35	96 93718-7194
36	+55 16 91688-6616
37	75 94249-1238
38	+55 22 99119-8903
39	+55 97 95307-4649
40	+55 43 91432-4302
41	+55 85 90187-2079
42	+55 73 93816-2798
43	+55 61 94751-8390
44	38 99346-8330
45	13 92886-6683
46	35 91336-2162
47	97 97637-7597
48	44 94580-8556
49	+55 28 98432-8516
50	+55 85 98164-1455
51	43 97903-5647
52	93 97481-0397
53	+55 66 92219-3461
54	45 92428-3341
55	+55 24 99204-2013
56	84 93046-7205
57	64 90062-1279
58	98 99825-6459
59	+55 98 93029-1287
60	+55 19 95075-6339
61	+55 83 93498-9183
62	+55 16 90685-7591
63	45 98567-8315
64	+55 53 96094-1765
65	+55 86 90643-5683
66	12 94869-3005
67	+55 67 96317-2873
68	+55 68 91979-6578
69	69 96691-2414
70	+55 88 95422-1621
71	77 90070-6298
72	64 96795-0387
73	66 93040-1708
74	+55 73 91934-3395
75	+55 16 94343-7979
76	+55 53 98308-7035
77	24 96349-5400
78	94 99072-2197
79	+55 88 95380-0332
80	+55 71 97429-8356
81	33 93071-8301
82	54 90996-0220
83	82 96392-1270
84	+55 62 90003-7516
85	91 91624-2757
86	+55 14 97211-5716
87	+55 67 98668-4125
88	+55 66 93301-0361
89	89 93352-7002
90	42 97851-1561
91	+55 97 90019-3723
92	16 93502-3282
93	+55 46 97732-3067
94	33 95523-7359
95	21 98754-6886
96	+55 94 99675-4721
97	+55 17 92209-0479
98	+55 95 99373-6979
99	96 95608-6891
100	+55 31 99688-5310
101	61 99511-1307
102	+55 49 95805-4797
103	67 98338-8161
104	98 93985-2963
105	+55 94 94532-2783
106	17 93758-3594
107	22 99526-7458
108	+55 51 97758-8225
109	24 98984-1114
110	+55 64 94687-3650
111	+55 91 93892-6266
112	+55 11 90363-1125
113	85 92339-8641
114	+55 89 99031-0046
115	+55 82 91199-2226
116	49 91734-5709
117	+55 86 95396-7430
118	+55 81 94252-2923
119	+55 53 99378-1137
120	+55 81 98886-1875
121	43 98191-8092
122	55 91329-9135
123	13 93728-5001
124	+55 18 95626-4378
125	42 96369-6988
126	46 98664-9989
127	+55 75 95665-5601
128	14 94507-7024
129	+55 84 99685-1776
130	89 90890-8700
\.


--
-- Data for Name: veterinario; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.veterinario (id_veterinario, crmv, nome, email) FROM stdin;
1	57474-CE	Danilo Ferreira	maysapereira@example.org
2	65558-CE	Calebe Machado	maria-luizacampos@example.com
3	13921-CE	Davi Lucca da Rosa	alice90@example.com
4	45198-CE	Sr. Joaquim Rezende	vianamarcos-vinicius@example.org
5	47068-CE	Arthur Abreu	leticiada-mata@example.net
6	24368-CE	Arthur Miguel Pires	moreiralavinia@example.net
7	78539-CE	Sr. Matteo Andrade	xgoncalves@example.org
8	33088-CE	Felipe da Mata	wpires@example.net
9	6883-CE	Raquel Oliveira	gael-henrique79@example.com
10	11710-CE	Laís da Cruz	henrysilveira@example.org
11	19127-CE	Nina Cardoso	maria-vitoria55@example.net
12	55876-CE	Benjamin Andrade	brenocunha@example.com
13	58723-CE	Dr. Henry Farias	maitefernandes@example.org
14	6537-CE	Nina Macedo	vitor-hugoda-mota@example.org
15	68002-CE	Sr. Kaique Sousa	oliviacaldeira@example.com
16	93331-CE	Maria Luiza da Mata	andrademarcos-vinicius@example.net
17	13264-CE	Arthur Miguel Melo	guilherme22@example.net
18	20628-CE	Amanda Moura	lorena90@example.org
19	79942-CE	Isabela da Paz	amanda62@example.net
20	59884-CE	Sarah Fernandes	hcardoso@example.org
21	63196-CE	Marcelo Caldeira	pvieira@example.org
22	3669-CE	Natália Garcia	anthony-gabriel52@example.com
23	45457-CE	Sr. Pedro Lucas Aragão	rhavirezende@example.net
24	66389-CE	Maria Júlia Fogaça	rafaelagoncalves@example.com
25	80108-CE	Catarina Correia	hlima@example.com
26	95666-CE	Helena da Paz	maysafernandes@example.com
27	23711-CE	Ana Cecília Vargas	thiagopastor@example.com
28	77621-CE	Srta. Eduarda Cunha	ucassiano@example.net
29	94147-CE	Maria Isis Rocha	da-costagustavo@example.com
30	82133-CE	Luara Porto	cbarbosa@example.com
31	23223-CE	José Miguel Pinto	nogueiraolivia@example.com
32	27709-CE	Vitória Freitas	luigi28@example.com
33	78941-CE	Lucas Gabriel Pacheco	luiz-miguelcarvalho@example.com
34	67629-CE	Hadassa Caldeira	pimentacarolina@example.org
35	9852-CE	Ana Lívia Macedo	silvajoao-lucas@example.com
36	97303-CE	Marcela Casa Grande	jesuslorenzo@example.org
37	25939-CE	João Silveira	obrito@example.com
38	26774-CE	Liam Santos	qfernandes@example.net
39	65393-CE	Clarice Andrade	aylla48@example.net
40	9049-CE	Dr. João Felipe Porto	joaocamara@example.net
41	17895-CE	Dra. Maria Julia Brito	zrocha@example.org
42	64789-CE	Dr. Mateus da Rosa	antonio71@example.org
43	90689-CE	Sr. Leonardo Nunes	hellenanogueira@example.com
44	14206-CE	Murilo Souza	isantos@example.org
45	68135-CE	Otávio das Neves	martinsrhavi@example.net
46	55984-CE	Dr. Leonardo Moraes	juan68@example.org
47	17122-CE	Sofia Novaes	carvalhobento@example.com
48	49209-CE	Juliana Barbosa	xborges@example.org
49	74144-CE	Anthony Gabriel Duarte	vitor-hugonunes@example.org
50	16721-CE	Ravi Lucca Duarte	da-luzleonardo@example.net
51	18739-CE	Arthur Rezende	aliceborges@example.org
52	77538-CE	Alice das Neves	duartemariana@example.com
53	78906-CE	João Miguel Rios	falmeida@example.org
54	79519-CE	Maria Isis da Mata	xmarques@example.net
55	14919-CE	Cauê Moreira	eloah31@example.com
56	39272-CE	Sr. André Cassiano	ana-julia41@example.net
57	65088-CE	Bryan Vieira	meloalexia@example.org
58	4034-CE	Dr. João Guilherme Farias	antonyda-paz@example.org
59	88188-CE	Ana Cecília da Mata	fnascimento@example.net
60	53770-CE	Alice Barbosa	carvalhoana-vitoria@example.org
61	62708-CE	Maitê Mendes	rporto@example.net
62	45670-CE	Joana Montenegro	qsa@example.org
63	42160-CE	Murilo Melo	novaislara@example.net
64	35050-CE	Caio Porto	xmoreira@example.net
65	72420-CE	Amanda da Conceição	martinsalana@example.net
66	42166-CE	Antonella Peixoto	vpacheco@example.org
67	8409-CE	Antônio Siqueira	alana65@example.net
68	56452-CE	Maria Luiza Farias	heloisa19@example.com
69	52808-CE	Fernanda da Cunha	costajoao-miguel@example.com
70	31121-CE	Lunna Costa	cavalcantejade@example.org
71	44224-CE	Rafael Guerra	ralmeida@example.org
72	13635-CE	Dra. Bruna da Luz	fsouza@example.net
73	52729-CE	João Gabriel Teixeira	fonsecamaria-flor@example.com
74	66318-CE	Vicente Santos	cunhaluiz-miguel@example.com
75	55382-CE	Nicolas Pinto	vitorcamargo@example.net
76	68922-CE	Isaac Sousa	melinabarros@example.net
77	20211-CE	Renan Castro	ravi-lucca29@example.net
78	42492-CE	Dra. Maria Júlia Porto	cmelo@example.org
79	77254-CE	Maria Julia da Luz	maria-luizaandrade@example.com
80	61796-CE	Luara Duarte	asafe81@example.net
81	26683-CE	Sra. Agatha Monteiro	luiz-fernandonunes@example.org
82	34397-CE	Davi Camargo	diegomonteiro@example.org
83	72935-CE	Ana Julia Silveira	maria-vitoria47@example.org
84	96009-CE	Mariah Ribeiro	mnovaes@example.org
85	12940-CE	Yan Ferreira	pimentaotto@example.com
86	19105-CE	Emanuella Cunha	da-pazarthur-miguel@example.com
87	35895-CE	Benício Moura	trocha@example.org
88	16552-CE	Sr. Vitor Gabriel Silveira	laura31@example.org
89	60662-CE	Diogo Machado	lpastor@example.com
90	90607-CE	Rodrigo Aragão	barrosmariane@example.com
91	90305-CE	Dra. Kamilly da Cunha	xvasconcelos@example.org
92	93568-CE	Francisco Pimenta	evelynsilveira@example.com
93	22107-CE	Ana Laura Moura	martinsrael@example.com
94	50290-CE	Caleb Montenegro	gael-henrique55@example.com
95	35809-CE	Mariane Alves	rezendekaique@example.net
96	30384-CE	Enrico Costa	vitor-hugodias@example.com
97	99217-CE	Sr. Levi da Luz	viniciusdas-neves@example.org
98	54307-CE	Sr. Calebe Teixeira	anthony-gabrielcamargo@example.net
99	52847-CE	Cauê Casa Grande	otavio21@example.com
100	20851-CE	Liam Viana	mfernandes@example.net
101	68754-CE	Vinícius Casa Grande	lorenzomoraes@example.org
102	23275-CE	Olívia da Rosa	carlos-eduardo12@example.org
103	76046-CE	Clara Carvalho	mirellada-paz@example.net
104	4257-CE	Ana Júlia Marques	arthur-miguelda-cunha@example.com
105	87399-CE	Luna Castro	brunosa@example.org
106	81182-CE	Sr. Yago Fernandes	yago79@example.org
107	23784-CE	Lorena Fogaça	samuel38@example.net
108	2944-CE	Arthur Moraes	gael-henrique64@example.com
109	70137-CE	Heitor Cavalcanti	macedoliz@example.com
110	96779-CE	Isadora Gomes	isabel04@example.net
111	94722-CE	Maria Sophia Viana	mendesvinicius@example.org
112	18580-CE	Bruno Pimenta	gabrielly06@example.com
113	93297-CE	Davi Miguel Leão	santosmaya@example.org
114	95495-CE	Sr. Cauê Viana	gsa@example.com
115	41648-CE	Sr. Dante Sá	caua60@example.org
116	21229-CE	Henry Cunha	azevedohenrique@example.com
117	83750-CE	Dr. Kevin Sá	maria-vitoria18@example.org
118	21284-CE	Lavínia Machado	pedro-miguelalbuquerque@example.net
119	4540-CE	Isis Costela	ninada-rocha@example.com
120	98919-CE	Mateus Farias	maria-vitoriaabreu@example.com
121	39546-CE	Anthony Garcia	alexandrebrito@example.org
122	18830-CE	Bianca das Neves	cardosorodrigo@example.org
123	53884-CE	Manuella Araújo	sousamaria-isis@example.net
124	22382-CE	Eduardo Gomes	mathiassantos@example.net
125	69362-CE	Mirella Porto	tsouza@example.net
126	30317-CE	Ravy Vieira	usiqueira@example.org
127	62220-CE	Leonardo Castro	monteiroluna@example.net
128	91731-CE	Julia Campos	uferreira@example.com
129	4308-CE	Thiago Ferreira	maria-liz66@example.net
130	90483-CE	Maysa Garcia	agathada-luz@example.net
\.


--
-- Name: abrigo abrigo_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.abrigo
    ADD CONSTRAINT abrigo_pkey PRIMARY KEY (id_abrigo);


--
-- Name: adocao adocao_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.adocao
    ADD CONSTRAINT adocao_pkey PRIMARY KEY (id_adocao);


--
-- Name: adotante adotante_cpf_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.adotante
    ADD CONSTRAINT adotante_cpf_key UNIQUE (cpf);


--
-- Name: adotante adotante_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.adotante
    ADD CONSTRAINT adotante_pkey PRIMARY KEY (id_adotante);


--
-- Name: animal animal_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.animal
    ADD CONSTRAINT animal_pkey PRIMARY KEY (id_animal);


--
-- Name: atendimento_veterinario atendimento_veterinario_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.atendimento_veterinario
    ADD CONSTRAINT atendimento_veterinario_pkey PRIMARY KEY (id_atendimento);


--
-- Name: devolucao devolucao_id_adocao_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.devolucao
    ADD CONSTRAINT devolucao_id_adocao_key UNIQUE (id_adocao);


--
-- Name: devolucao devolucao_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.devolucao
    ADD CONSTRAINT devolucao_pkey PRIMARY KEY (id_devolucao);


--
-- Name: permanencia_abrigo permanencia_abrigo_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permanencia_abrigo
    ADD CONSTRAINT permanencia_abrigo_pkey PRIMARY KEY (id_permanencia);


--
-- Name: resgate resgate_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resgate
    ADD CONSTRAINT resgate_pkey PRIMARY KEY (id_resgate);


--
-- Name: responsavel responsavel_cpf_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.responsavel
    ADD CONSTRAINT responsavel_cpf_key UNIQUE (cpf);


--
-- Name: responsavel responsavel_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.responsavel
    ADD CONSTRAINT responsavel_pkey PRIMARY KEY (id_responsavel);


--
-- Name: telefone_abrigo telefone_abrigo_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone_abrigo
    ADD CONSTRAINT telefone_abrigo_pkey PRIMARY KEY (id_abrigo, numero);


--
-- Name: telefone_adotante telefone_adotante_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone_adotante
    ADD CONSTRAINT telefone_adotante_pkey PRIMARY KEY (id_adotante, numero);


--
-- Name: telefone_responsavel telefone_responsavel_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone_responsavel
    ADD CONSTRAINT telefone_responsavel_pkey PRIMARY KEY (id_responsavel, numero);


--
-- Name: telefone_veterinario telefone_veterinario_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone_veterinario
    ADD CONSTRAINT telefone_veterinario_pkey PRIMARY KEY (id_veterinario, numero);


--
-- Name: veterinario veterinario_crmv_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.veterinario
    ADD CONSTRAINT veterinario_crmv_key UNIQUE (crmv);


--
-- Name: veterinario veterinario_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.veterinario
    ADD CONSTRAINT veterinario_pkey PRIMARY KEY (id_veterinario);


--
-- Name: adocao adocao_id_adotante_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.adocao
    ADD CONSTRAINT adocao_id_adotante_fkey FOREIGN KEY (id_adotante) REFERENCES public.adotante(id_adotante) ON DELETE RESTRICT;


--
-- Name: adocao adocao_id_animal_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.adocao
    ADD CONSTRAINT adocao_id_animal_fkey FOREIGN KEY (id_animal) REFERENCES public.animal(id_animal) ON DELETE CASCADE;


--
-- Name: atendimento_veterinario atendimento_veterinario_id_animal_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.atendimento_veterinario
    ADD CONSTRAINT atendimento_veterinario_id_animal_fkey FOREIGN KEY (id_animal) REFERENCES public.animal(id_animal) ON DELETE CASCADE;


--
-- Name: atendimento_veterinario atendimento_veterinario_id_veterinario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.atendimento_veterinario
    ADD CONSTRAINT atendimento_veterinario_id_veterinario_fkey FOREIGN KEY (id_veterinario) REFERENCES public.veterinario(id_veterinario) ON DELETE RESTRICT;


--
-- Name: devolucao devolucao_id_adocao_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.devolucao
    ADD CONSTRAINT devolucao_id_adocao_fkey FOREIGN KEY (id_adocao) REFERENCES public.adocao(id_adocao) ON DELETE CASCADE;


--
-- Name: permanencia_abrigo permanencia_abrigo_id_abrigo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permanencia_abrigo
    ADD CONSTRAINT permanencia_abrigo_id_abrigo_fkey FOREIGN KEY (id_abrigo) REFERENCES public.abrigo(id_abrigo) ON DELETE CASCADE;


--
-- Name: permanencia_abrigo permanencia_abrigo_id_animal_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permanencia_abrigo
    ADD CONSTRAINT permanencia_abrigo_id_animal_fkey FOREIGN KEY (id_animal) REFERENCES public.animal(id_animal) ON DELETE CASCADE;


--
-- Name: resgate resgate_id_animal_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resgate
    ADD CONSTRAINT resgate_id_animal_fkey FOREIGN KEY (id_animal) REFERENCES public.animal(id_animal) ON DELETE CASCADE;


--
-- Name: resgate resgate_id_responsavel_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resgate
    ADD CONSTRAINT resgate_id_responsavel_fkey FOREIGN KEY (id_responsavel) REFERENCES public.responsavel(id_responsavel) ON DELETE RESTRICT;


--
-- Name: telefone_abrigo telefone_abrigo_id_abrigo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone_abrigo
    ADD CONSTRAINT telefone_abrigo_id_abrigo_fkey FOREIGN KEY (id_abrigo) REFERENCES public.abrigo(id_abrigo) ON DELETE CASCADE;


--
-- Name: telefone_adotante telefone_adotante_id_adotante_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone_adotante
    ADD CONSTRAINT telefone_adotante_id_adotante_fkey FOREIGN KEY (id_adotante) REFERENCES public.adotante(id_adotante) ON DELETE CASCADE;


--
-- Name: telefone_responsavel telefone_responsavel_id_responsavel_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone_responsavel
    ADD CONSTRAINT telefone_responsavel_id_responsavel_fkey FOREIGN KEY (id_responsavel) REFERENCES public.responsavel(id_responsavel) ON DELETE CASCADE;


--
-- Name: telefone_veterinario telefone_veterinario_id_veterinario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.telefone_veterinario
    ADD CONSTRAINT telefone_veterinario_id_veterinario_fkey FOREIGN KEY (id_veterinario) REFERENCES public.veterinario(id_veterinario) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict Cu0c9txfvuIXtLmzVjSFN8B1SkPRRbnlJAidHEUYkjQTLj1AQxbR9cILr8ks0t7

