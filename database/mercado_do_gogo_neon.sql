DROP TABLE IF EXISTS "fotos", "produtos", "categorias", "_prisma_migrations" CASCADE;

CREATE TABLE "categorias" (
    "id" SERIAL NOT NULL,
    "nome" VARCHAR(30) NOT NULL,
    "icone" VARCHAR(10) NOT NULL,

    CONSTRAINT "categorias_pkey" PRIMARY KEY ("id")
);

CREATE TABLE "produtos" (
    "id" SERIAL NOT NULL,
    "nome" VARCHAR(60) NOT NULL,
    "marca" VARCHAR(30) NOT NULL,
    "unidade" VARCHAR(10) NOT NULL,
    "preco" DECIMAL(10,2) NOT NULL,
    "estoque" INTEGER NOT NULL DEFAULT 0,
    "destaque" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "categoriaId" INTEGER NOT NULL,

    CONSTRAINT "produtos_pkey" PRIMARY KEY ("id")
);

CREATE TABLE "fotos" (
    "id" SERIAL NOT NULL,
    "descricao" VARCHAR(40) NOT NULL,
    "url" TEXT NOT NULL,
    "produtoId" INTEGER NOT NULL,

    CONSTRAINT "fotos_pkey" PRIMARY KEY ("id")
);

CREATE UNIQUE INDEX "categorias_nome_key" ON "categorias"("nome");

ALTER TABLE "produtos" ADD CONSTRAINT "produtos_categoriaId_fkey" FOREIGN KEY ("categoriaId") REFERENCES "categorias"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE "fotos" ADD CONSTRAINT "fotos_produtoId_fkey" FOREIGN KEY ("produtoId") REFERENCES "produtos"("id") ON DELETE CASCADE ON UPDATE CASCADE;

CREATE TABLE "_prisma_migrations" (
    "id" VARCHAR(36) PRIMARY KEY NOT NULL,
    "checksum" VARCHAR(64) NOT NULL,
    "finished_at" TIMESTAMPTZ,
    "migration_name" VARCHAR(255) NOT NULL,
    "logs" TEXT,
    "rolled_back_at" TIMESTAMPTZ,
    "started_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
    "applied_steps_count" INTEGER NOT NULL DEFAULT 0
);
INSERT INTO "_prisma_migrations" ("id", "checksum", "finished_at", "migration_name", "applied_steps_count")
VALUES ('3ab7885d-fd81-400a-897d-cb0d46197761', '94ac27093e18469f9789cdced73b48b6e5ccca08f8006e9cebbe884ad0670913', now(), '20261022120000_init', 1);

INSERT INTO public.categorias (id, nome, icone) VALUES (1, 'Alimentação', '🥫');
INSERT INTO public.categorias (id, nome, icone) VALUES (2, 'Hortifruti', '🥬');
INSERT INTO public.categorias (id, nome, icone) VALUES (3, 'Limpeza', '🧽');
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (1, 'Arroz Branco Tipo 1 5kg', 'Tio João', 'pct', 27.90, 80, true, '2026-11-26 20:33:49.615', '2026-11-26 20:33:49.615', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (2, 'Feijão Preto 1kg', 'Camil', 'pct', 8.49, 120, false, '2026-11-26 20:33:49.62', '2026-11-26 20:33:49.62', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (3, 'Macarrão Espaguete 500g', 'Renata', 'pct', 4.79, 150, false, '2026-11-26 20:33:49.623', '2026-11-26 20:33:49.623', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (4, 'Óleo de Soja 900ml', 'Soya', 'un', 7.99, 90, false, '2026-11-26 20:33:49.625', '2026-11-26 20:33:49.625', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (5, 'Café Torrado e Moído 500g', 'Melitta', 'pct', 21.90, 60, true, '2026-11-26 20:33:49.628', '2026-11-26 20:33:49.628', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (6, 'Leite Integral 1L', 'Piracanjuba', 'L', 5.49, 200, false, '2026-11-26 20:33:49.631', '2026-11-26 20:33:49.631', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (7, 'Açúcar Refinado 1kg', 'União', 'pct', 4.99, 110, false, '2026-11-26 20:33:49.634', '2026-11-26 20:33:49.634', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (8, 'Pão de Forma 500g', 'Pullman', 'pct', 9.90, 40, false, '2026-11-26 20:33:49.636', '2026-11-26 20:33:49.636', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (9, 'Ovos Brancos', 'Granja Mantiqueira', 'dz', 12.90, 50, true, '2026-11-26 20:33:49.639', '2026-11-26 20:33:49.639', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (10, 'Biscoito Recheado 130g', 'Oreo', 'pct', 3.99, 8, false, '2026-11-26 20:33:49.642', '2026-11-26 20:33:49.642', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (11, 'Molho de Tomate 340g', 'Pomarola', 'un', 3.29, 95, false, '2026-11-26 20:33:49.647', '2026-11-26 20:33:49.647', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (12, 'Queijo Mussarela', 'Tirolez', 'kg', 44.90, 15, false, '2026-11-26 20:33:49.65', '2026-11-26 20:33:49.65', 1);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (13, 'Banana Prata', 'Hortifruti Local', 'kg', 6.99, 70, true, '2026-11-26 20:33:49.658', '2026-11-26 20:33:49.658', 2);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (14, 'Maçã Gala', 'Fischer', 'kg', 9.98, 55, false, '2026-11-26 20:33:49.661', '2026-11-26 20:33:49.661', 2);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (15, 'Tomate Italiano', 'Hortifruti Local', 'kg', 8.49, 40, true, '2026-11-26 20:33:49.663', '2026-11-26 20:33:49.663', 2);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (16, 'Alface Crespa', 'Horta Orgânica', 'un', 3.49, 30, false, '2026-11-26 20:33:49.666', '2026-11-26 20:33:49.666', 2);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (17, 'Cenoura', 'Hortifruti Local', 'kg', 4.99, 45, false, '2026-11-26 20:33:49.67', '2026-11-26 20:33:49.67', 2);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (18, 'Batata Inglesa', 'Hortifruti Local', 'kg', 5.79, 100, false, '2026-11-26 20:33:49.673', '2026-11-26 20:33:49.673', 2);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (19, 'Cebola', 'Hortifruti Local', 'kg', 4.49, 85, false, '2026-11-26 20:33:49.675', '2026-11-26 20:33:49.675', 2);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (20, 'Laranja Pera', 'Citrus Sul', 'kg', 3.99, 120, false, '2026-11-26 20:33:49.677', '2026-11-26 20:33:49.677', 2);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (21, 'Morango 250g', 'Vale do Caí', 'bdj', 9.90, 6, false, '2026-11-26 20:33:49.678', '2026-11-26 20:33:49.678', 2);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (22, 'Abacate', 'Hortifruti Local', 'kg', 8.90, 25, false, '2026-11-26 20:33:49.68', '2026-11-26 20:33:49.68', 2);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (23, 'Detergente Líquido 500ml', 'Ypê', 'un', 2.69, 160, true, '2026-11-26 20:33:49.684', '2026-11-26 20:33:49.684', 3);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (24, 'Sabão em Pó 1,6kg', 'Omo', 'pct', 24.90, 35, false, '2026-11-26 20:33:49.688', '2026-11-26 20:33:49.688', 3);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (25, 'Água Sanitária 2L', 'Qboa', 'L', 7.49, 70, false, '2026-11-26 20:33:49.689', '2026-11-26 20:33:49.689', 3);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (26, 'Desinfetante 2L Lavanda', 'Pinho Sol', 'L', 12.90, 45, false, '2026-11-26 20:33:49.691', '2026-11-26 20:33:49.691', 3);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (27, 'Esponja Multiuso c/ 4', 'Scotch-Brite', 'pct', 8.99, 60, false, '2026-11-26 20:33:49.698', '2026-11-26 20:33:49.698', 3);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (28, 'Papel Higiênico 12 rolos', 'Neve', 'pct', 22.90, 5, true, '2026-11-26 20:33:49.7', '2026-11-26 20:33:49.7', 3);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (29, 'Amaciante 2L', 'Comfort', 'L', 19.90, 28, false, '2026-11-26 20:33:49.702', '2026-11-26 20:33:49.702', 3);
INSERT INTO public.produtos (id, nome, marca, unidade, preco, estoque, destaque, "createdAt", "updatedAt", "categoriaId") VALUES (30, 'Saco de Lixo 50L c/ 30', 'Dover Roll', 'pct', 11.50, 4, false, '2026-11-26 20:33:49.704', '2026-11-26 20:33:49.704', 3);
SELECT pg_catalog.setval('public.categorias_id_seq', 3, true);
SELECT pg_catalog.setval('public.produtos_id_seq', 30, true);
SELECT pg_catalog.setval('public.fotos_id_seq', 1, false);
