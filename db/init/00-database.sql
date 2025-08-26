/*Connecting to the database automatically creates it*/
\connect forum_example;

DROP TABLE IF EXISTS "public"."products";
CREATE TABLE "public"."products" (
  "id" int4 NOT NULL DEFAULT nextval('products_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" DEFAULT NULL::character varying,
  "description" text COLLATE "pg_catalog"."default",
  "price" numeric(10,2) DEFAULT NULL::numeric,
  "category" varchar(255) COLLATE "pg_catalog"."default" DEFAULT NULL::character varying,
  "image" varchar(255) COLLATE "pg_catalog"."default" DEFAULT NULL::character varying,
  "rate" numeric(10,2) DEFAULT 0,
  "count" int4 DEFAULT 0,
  "date_created" timestamp(0) DEFAULT now(),
  "date_updated" timestamp(0) DEFAULT now(),
  "model" varchar(255) COLLATE "pg_catalog"."default",
  "brand" varchar(255) COLLATE "pg_catalog"."default",
  "color" varchar(255) COLLATE "pg_catalog"."default",
  "sale" date
)
;