--
-- PostgreSQL database dump
--

\restrict zZI0bUuT6CscOGS6VBlx3qE0roKVqMrb0jCCGZ2KAtsj7iOQMNF4bbvfdxDCtHo

-- Dumped from database version 14.20 (Homebrew)
-- Dumped by pg_dump version 14.20 (Homebrew)

-- Started on 2025-12-19 00:09:47 MSK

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

DROP DATABASE bobrov;
--
-- TOC entry 3890 (class 1262 OID 16396)
-- Name: bobrov; Type: DATABASE; Schema: -; Owner: bobrov
--

CREATE DATABASE bobrov WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE = 'en_US.UTF-8';


ALTER DATABASE bobrov OWNER TO bobrov;

\unrestrict zZI0bUuT6CscOGS6VBlx3qE0roKVqMrb0jCCGZ2KAtsj7iOQMNF4bbvfdxDCtHo
\connect bobrov
\restrict zZI0bUuT6CscOGS6VBlx3qE0roKVqMrb0jCCGZ2KAtsj7iOQMNF4bbvfdxDCtHo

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
-- TOC entry 4 (class 2615 OID 16758)
-- Name: shop; Type: SCHEMA; Schema: -; Owner: bobrov
--

CREATE SCHEMA shop;


ALTER SCHEMA shop OWNER TO bobrov;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 212 (class 1259 OID 17031)
-- Name: category; Type: TABLE; Schema: shop; Owner: bobrov
--

CREATE TABLE shop.category (
    category_id integer NOT NULL,
    name character varying(100) NOT NULL,
    parent_category_id integer
);


ALTER TABLE shop.category OWNER TO bobrov;

--
-- TOC entry 211 (class 1259 OID 17030)
-- Name: category_category_id_seq; Type: SEQUENCE; Schema: shop; Owner: bobrov
--

CREATE SEQUENCE shop.category_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE shop.category_category_id_seq OWNER TO bobrov;

--
-- TOC entry 3891 (class 0 OID 0)
-- Dependencies: 211
-- Name: category_category_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: bobrov
--

ALTER SEQUENCE shop.category_category_id_seq OWNED BY shop.category.category_id;


--
-- TOC entry 222 (class 1259 OID 17107)
-- Name: delivery; Type: TABLE; Schema: shop; Owner: bobrov
--

CREATE TABLE shop.delivery (
    delivery_id integer NOT NULL,
    order_id integer NOT NULL,
    address text NOT NULL,
    delivery_status character varying(30) NOT NULL,
    delivery_date timestamp without time zone
);


ALTER TABLE shop.delivery OWNER TO bobrov;

--
-- TOC entry 221 (class 1259 OID 17106)
-- Name: delivery_delivery_id_seq; Type: SEQUENCE; Schema: shop; Owner: bobrov
--

CREATE SEQUENCE shop.delivery_delivery_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE shop.delivery_delivery_id_seq OWNER TO bobrov;

--
-- TOC entry 3892 (class 0 OID 0)
-- Dependencies: 221
-- Name: delivery_delivery_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: bobrov
--

ALTER SEQUENCE shop.delivery_delivery_id_seq OWNED BY shop.delivery.delivery_id;


--
-- TOC entry 216 (class 1259 OID 17058)
-- Name: order; Type: TABLE; Schema: shop; Owner: bobrov
--

CREATE TABLE shop."order" (
    order_id integer NOT NULL,
    user_id integer NOT NULL,
    order_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status character varying(30) NOT NULL
);


ALTER TABLE shop."order" OWNER TO bobrov;

--
-- TOC entry 218 (class 1259 OID 17071)
-- Name: order_item; Type: TABLE; Schema: shop; Owner: bobrov
--

CREATE TABLE shop.order_item (
    order_item_id integer NOT NULL,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity integer NOT NULL,
    price_at_order numeric(10,2) NOT NULL,
    CONSTRAINT order_item_price_at_order_check CHECK ((price_at_order > (0)::numeric)),
    CONSTRAINT order_item_quantity_check CHECK ((quantity > 0))
);


ALTER TABLE shop.order_item OWNER TO bobrov;

--
-- TOC entry 217 (class 1259 OID 17070)
-- Name: order_item_order_item_id_seq; Type: SEQUENCE; Schema: shop; Owner: bobrov
--

CREATE SEQUENCE shop.order_item_order_item_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE shop.order_item_order_item_id_seq OWNER TO bobrov;

--
-- TOC entry 3893 (class 0 OID 0)
-- Dependencies: 217
-- Name: order_item_order_item_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: bobrov
--

ALTER SEQUENCE shop.order_item_order_item_id_seq OWNED BY shop.order_item.order_item_id;


--
-- TOC entry 215 (class 1259 OID 17057)
-- Name: order_order_id_seq; Type: SEQUENCE; Schema: shop; Owner: bobrov
--

CREATE SEQUENCE shop.order_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE shop.order_order_id_seq OWNER TO bobrov;

--
-- TOC entry 3894 (class 0 OID 0)
-- Dependencies: 215
-- Name: order_order_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: bobrov
--

ALTER SEQUENCE shop.order_order_id_seq OWNED BY shop."order".order_id;


--
-- TOC entry 220 (class 1259 OID 17092)
-- Name: payment; Type: TABLE; Schema: shop; Owner: bobrov
--

CREATE TABLE shop.payment (
    payment_id integer NOT NULL,
    order_id integer NOT NULL,
    amount numeric(10,2) NOT NULL,
    payment_status character varying(30) NOT NULL,
    payment_method character varying(30) NOT NULL,
    payment_date timestamp without time zone,
    CONSTRAINT payment_amount_check CHECK ((amount > (0)::numeric))
);


ALTER TABLE shop.payment OWNER TO bobrov;

--
-- TOC entry 219 (class 1259 OID 17091)
-- Name: payment_payment_id_seq; Type: SEQUENCE; Schema: shop; Owner: bobrov
--

CREATE SEQUENCE shop.payment_payment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE shop.payment_payment_id_seq OWNER TO bobrov;

--
-- TOC entry 3895 (class 0 OID 0)
-- Dependencies: 219
-- Name: payment_payment_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: bobrov
--

ALTER SEQUENCE shop.payment_payment_id_seq OWNED BY shop.payment.payment_id;


--
-- TOC entry 214 (class 1259 OID 17043)
-- Name: product; Type: TABLE; Schema: shop; Owner: bobrov
--

CREATE TABLE shop.product (
    product_id integer NOT NULL,
    name character varying(200) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    category_id integer NOT NULL,
    CONSTRAINT product_price_check CHECK ((price > (0)::numeric))
);


ALTER TABLE shop.product OWNER TO bobrov;

--
-- TOC entry 213 (class 1259 OID 17042)
-- Name: product_product_id_seq; Type: SEQUENCE; Schema: shop; Owner: bobrov
--

CREATE SEQUENCE shop.product_product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE shop.product_product_id_seq OWNER TO bobrov;

--
-- TOC entry 3896 (class 0 OID 0)
-- Dependencies: 213
-- Name: product_product_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: bobrov
--

ALTER SEQUENCE shop.product_product_id_seq OWNED BY shop.product.product_id;


--
-- TOC entry 210 (class 1259 OID 17021)
-- Name: user_account; Type: TABLE; Schema: shop; Owner: bobrov
--

CREATE TABLE shop.user_account (
    user_id integer NOT NULL,
    full_name character varying(200) NOT NULL,
    email character varying(150) NOT NULL,
    phone character varying(30),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE shop.user_account OWNER TO bobrov;

--
-- TOC entry 209 (class 1259 OID 17020)
-- Name: user_account_user_id_seq; Type: SEQUENCE; Schema: shop; Owner: bobrov
--

CREATE SEQUENCE shop.user_account_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE shop.user_account_user_id_seq OWNER TO bobrov;

--
-- TOC entry 3897 (class 0 OID 0)
-- Dependencies: 209
-- Name: user_account_user_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: bobrov
--

ALTER SEQUENCE shop.user_account_user_id_seq OWNED BY shop.user_account.user_id;


--
-- TOC entry 3692 (class 2604 OID 17034)
-- Name: category category_id; Type: DEFAULT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.category ALTER COLUMN category_id SET DEFAULT nextval('shop.category_category_id_seq'::regclass);


--
-- TOC entry 3702 (class 2604 OID 17110)
-- Name: delivery delivery_id; Type: DEFAULT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.delivery ALTER COLUMN delivery_id SET DEFAULT nextval('shop.delivery_delivery_id_seq'::regclass);


--
-- TOC entry 3695 (class 2604 OID 17061)
-- Name: order order_id; Type: DEFAULT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop."order" ALTER COLUMN order_id SET DEFAULT nextval('shop.order_order_id_seq'::regclass);


--
-- TOC entry 3697 (class 2604 OID 17074)
-- Name: order_item order_item_id; Type: DEFAULT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.order_item ALTER COLUMN order_item_id SET DEFAULT nextval('shop.order_item_order_item_id_seq'::regclass);


--
-- TOC entry 3700 (class 2604 OID 17095)
-- Name: payment payment_id; Type: DEFAULT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.payment ALTER COLUMN payment_id SET DEFAULT nextval('shop.payment_payment_id_seq'::regclass);


--
-- TOC entry 3693 (class 2604 OID 17046)
-- Name: product product_id; Type: DEFAULT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.product ALTER COLUMN product_id SET DEFAULT nextval('shop.product_product_id_seq'::regclass);


--
-- TOC entry 3690 (class 2604 OID 17024)
-- Name: user_account user_id; Type: DEFAULT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.user_account ALTER COLUMN user_id SET DEFAULT nextval('shop.user_account_user_id_seq'::regclass);


--
-- TOC entry 3874 (class 0 OID 17031)
-- Dependencies: 212
-- Data for Name: category; Type: TABLE DATA; Schema: shop; Owner: bobrov
--

COPY shop.category (category_id, name, parent_category_id) FROM stdin;
1	Электроника	\N
2	Смартфоны	1
3	Ноутбуки	1
4	Аксессуары	1
\.


--
-- TOC entry 3884 (class 0 OID 17107)
-- Dependencies: 222
-- Data for Name: delivery; Type: TABLE DATA; Schema: shop; Owner: bobrov
--

COPY shop.delivery (delivery_id, order_id, address, delivery_status, delivery_date) FROM stdin;
1	2	Москва, ул. Ленина, 10	IN_PROGRESS	\N
\.


--
-- TOC entry 3878 (class 0 OID 17058)
-- Dependencies: 216
-- Data for Name: order; Type: TABLE DATA; Schema: shop; Owner: bobrov
--

COPY shop."order" (order_id, user_id, order_date, status) FROM stdin;
1	1	2025-12-18 23:57:08.901722	CREATED
2	2	2025-12-18 23:57:08.901722	PAID
\.


--
-- TOC entry 3880 (class 0 OID 17071)
-- Dependencies: 218
-- Data for Name: order_item; Type: TABLE DATA; Schema: shop; Owner: bobrov
--

COPY shop.order_item (order_item_id, order_id, product_id, quantity, price_at_order) FROM stdin;
1	1	1	1	99990.00
2	1	2	1	89990.00
3	2	3	1	129990.00
\.


--
-- TOC entry 3882 (class 0 OID 17092)
-- Dependencies: 220
-- Data for Name: payment; Type: TABLE DATA; Schema: shop; Owner: bobrov
--

COPY shop.payment (payment_id, order_id, amount, payment_status, payment_method, payment_date) FROM stdin;
1	2	129990.00	SUCCESS	CARD	\N
\.


--
-- TOC entry 3876 (class 0 OID 17043)
-- Dependencies: 214
-- Data for Name: product; Type: TABLE DATA; Schema: shop; Owner: bobrov
--

COPY shop.product (product_id, name, description, price, category_id) FROM stdin;
1	iPhone 15	Смартфон Apple	99990.00	2
2	Samsung Galaxy S24	Смартфон Samsung	89990.00	2
3	MacBook Air M2	Ноутбук Apple	129990.00	3
\.


--
-- TOC entry 3872 (class 0 OID 17021)
-- Dependencies: 210
-- Data for Name: user_account; Type: TABLE DATA; Schema: shop; Owner: bobrov
--

COPY shop.user_account (user_id, full_name, email, phone, created_at) FROM stdin;
1	Иван Петров	ivan.petrov@mail.ru	+79990001122	2025-12-18 23:56:38.974496
2	Анна Смирнова	anna.smirnova@mail.ru	+79990002233	2025-12-18 23:56:38.974496
\.


--
-- TOC entry 3898 (class 0 OID 0)
-- Dependencies: 211
-- Name: category_category_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: bobrov
--

SELECT pg_catalog.setval('shop.category_category_id_seq', 4, true);


--
-- TOC entry 3899 (class 0 OID 0)
-- Dependencies: 221
-- Name: delivery_delivery_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: bobrov
--

SELECT pg_catalog.setval('shop.delivery_delivery_id_seq', 1, true);


--
-- TOC entry 3900 (class 0 OID 0)
-- Dependencies: 217
-- Name: order_item_order_item_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: bobrov
--

SELECT pg_catalog.setval('shop.order_item_order_item_id_seq', 3, true);


--
-- TOC entry 3901 (class 0 OID 0)
-- Dependencies: 215
-- Name: order_order_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: bobrov
--

SELECT pg_catalog.setval('shop.order_order_id_seq', 2, true);


--
-- TOC entry 3902 (class 0 OID 0)
-- Dependencies: 219
-- Name: payment_payment_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: bobrov
--

SELECT pg_catalog.setval('shop.payment_payment_id_seq', 1, true);


--
-- TOC entry 3903 (class 0 OID 0)
-- Dependencies: 213
-- Name: product_product_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: bobrov
--

SELECT pg_catalog.setval('shop.product_product_id_seq', 3, true);


--
-- TOC entry 3904 (class 0 OID 0)
-- Dependencies: 209
-- Name: user_account_user_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: bobrov
--

SELECT pg_catalog.setval('shop.user_account_user_id_seq', 2, true);


--
-- TOC entry 3708 (class 2606 OID 17036)
-- Name: category category_pkey; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (category_id);


--
-- TOC entry 3722 (class 2606 OID 17116)
-- Name: delivery delivery_order_id_key; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.delivery
    ADD CONSTRAINT delivery_order_id_key UNIQUE (order_id);


--
-- TOC entry 3724 (class 2606 OID 17114)
-- Name: delivery delivery_pkey; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.delivery
    ADD CONSTRAINT delivery_pkey PRIMARY KEY (delivery_id);


--
-- TOC entry 3714 (class 2606 OID 17078)
-- Name: order_item order_item_pkey; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.order_item
    ADD CONSTRAINT order_item_pkey PRIMARY KEY (order_item_id);


--
-- TOC entry 3712 (class 2606 OID 17064)
-- Name: order order_pkey; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop."order"
    ADD CONSTRAINT order_pkey PRIMARY KEY (order_id);


--
-- TOC entry 3718 (class 2606 OID 17100)
-- Name: payment payment_order_id_key; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.payment
    ADD CONSTRAINT payment_order_id_key UNIQUE (order_id);


--
-- TOC entry 3720 (class 2606 OID 17098)
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (payment_id);


--
-- TOC entry 3710 (class 2606 OID 17051)
-- Name: product product_pkey; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.product
    ADD CONSTRAINT product_pkey PRIMARY KEY (product_id);


--
-- TOC entry 3716 (class 2606 OID 17080)
-- Name: order_item uq_order_product; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.order_item
    ADD CONSTRAINT uq_order_product UNIQUE (order_id, product_id);


--
-- TOC entry 3704 (class 2606 OID 17029)
-- Name: user_account user_account_email_key; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.user_account
    ADD CONSTRAINT user_account_email_key UNIQUE (email);


--
-- TOC entry 3706 (class 2606 OID 17027)
-- Name: user_account user_account_pkey; Type: CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.user_account
    ADD CONSTRAINT user_account_pkey PRIMARY KEY (user_id);


--
-- TOC entry 3725 (class 2606 OID 17037)
-- Name: category fk_category_parent; Type: FK CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.category
    ADD CONSTRAINT fk_category_parent FOREIGN KEY (parent_category_id) REFERENCES shop.category(category_id);


--
-- TOC entry 3731 (class 2606 OID 17117)
-- Name: delivery fk_delivery_order; Type: FK CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.delivery
    ADD CONSTRAINT fk_delivery_order FOREIGN KEY (order_id) REFERENCES shop."order"(order_id);


--
-- TOC entry 3728 (class 2606 OID 17081)
-- Name: order_item fk_order_item_order; Type: FK CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.order_item
    ADD CONSTRAINT fk_order_item_order FOREIGN KEY (order_id) REFERENCES shop."order"(order_id);


--
-- TOC entry 3729 (class 2606 OID 17086)
-- Name: order_item fk_order_item_product; Type: FK CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.order_item
    ADD CONSTRAINT fk_order_item_product FOREIGN KEY (product_id) REFERENCES shop.product(product_id);


--
-- TOC entry 3727 (class 2606 OID 17065)
-- Name: order fk_order_user; Type: FK CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop."order"
    ADD CONSTRAINT fk_order_user FOREIGN KEY (user_id) REFERENCES shop.user_account(user_id);


--
-- TOC entry 3730 (class 2606 OID 17101)
-- Name: payment fk_payment_order; Type: FK CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.payment
    ADD CONSTRAINT fk_payment_order FOREIGN KEY (order_id) REFERENCES shop."order"(order_id);


--
-- TOC entry 3726 (class 2606 OID 17052)
-- Name: product fk_product_category; Type: FK CONSTRAINT; Schema: shop; Owner: bobrov
--

ALTER TABLE ONLY shop.product
    ADD CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES shop.category(category_id);


-- Completed on 2025-12-19 00:09:47 MSK

--
-- PostgreSQL database dump complete
--

\unrestrict zZI0bUuT6CscOGS6VBlx3qE0roKVqMrb0jCCGZ2KAtsj7iOQMNF4bbvfdxDCtHo

