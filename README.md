# 🛒 Mercado do Gogó — Trabalho #2 (Pacotes Extras)

Site de um mercado com produtos de **Alimentação**, **Hortifruti** e **Limpeza**.
Pacote demonstrado: **TanStack Table** (`@tanstack/react-table` v8), na página **Gestão de Produtos** da área do administrador (`/admin`).

Programação Full Stack · Prof. Edécio Fernando Iepsen · ADS UniSenac Pelotas

## Estrutura

```
front/          React + Vite + Tailwind + React Router + React Hook Form + Sonner + TanStack Table
api/            Express + Prisma (PostgreSQL / Neon) + Zod + Multer + Cloudinary
database/       script do banco para o Neon (tabelas + 3 categorias + 30 produtos)
apresentacao/   slides do trabalho (TanStack_Table_Mercado_do_Gogo.pptx)
```

## Áreas do site

| Área | Endereço | Páginas |
|---|---|---|
| **Loja (cliente)** | `http://localhost:5173/` | Vitrine (ofertas, categorias, busca) e detalhes do produto |
| **Administração** | `http://localhost:5173/admin` | Gestão de Produtos (**TanStack Table**), novo produto, editar produto e fotos |

O link **"Área do administrador"** fica no rodapé da loja; na administração, **"Ver loja ↗"** abre a loja.

## Como rodar

Pré-requisito: **Node.js 20 ou mais** (https://nodejs.org).

### 1. Banco de dados no Neon
1. Crie um projeto em https://neon.tech (PostgreSQL).
2. Abra **SQL Editor**, apague o texto de exemplo (Ctrl+A, Delete), cole todo o conteúdo de
   `database/mercado_do_gogo_neon.sql` e clique em **Run**.
3. Em **Connect**, copie a *connection string*.

> Alternativa sem o script: com a `DATABASE_URL` no `.env`, rode `npx prisma migrate deploy`
> e depois `npm run seed` (cria os produtos **e** envia as fotos ao Cloudinary).

### 2. API (terminal 1)
Copie `api/exemplo.env` para `api/.env` e preencha a `DATABASE_URL` do Neon e as chaves do Cloudinary.

```bash
cd api
npm install
npx prisma generate         # gera o Prisma Client
npm run fotos               # envia as 30 imagens de exemplo (api/prisma/imagens) ao Cloudinary
npm run dev                 # http://localhost:3000
```

### 3. Front (terminal 2)
```bash
cd front
npm install
npm run dev                 # http://localhost:5173
```
O front procura a API em `http://localhost:3000`. Para outro endereço, crie `front/.env` com
`VITE_API_URL=http://endereco-da-api`.

## Upload de imagens (Multer + Cloudinary)
Fluxo, igual ao da aula:
1. **Front** envia o arquivo em `multipart/form-data` (campo `imagem`) pela tela *Editar produto*.
2. **Express + Multer** (`multer.memoryStorage()`) captura o arquivo em memória (`req.file.buffer`).
3. **Cloudinary** recebe o stream (`streamifier` + `upload_stream`), guarda na pasta `mercado_gogo/produtos` e devolve a `secure_url`.
4. **Prisma** grava a URL na tabela `fotos` (Neon).
5. **Front** recebe a URL e exibe a imagem.

Código: `api/lib/cloudinary.ts` (config + `uploadParaCloudinary`) e `api/src/routes/fotos.ts`
(rota com `upload.single('imagem')` e validação Zod).

Chaves: https://console.cloudinary.com → **Settings → API Keys** (Cloud name, API Key, API Secret).

## Rotas da API
| Método | Rota | Descrição |
|---|---|---|
| GET | /categorias | Categorias com a quantidade de produtos |
| GET | /produtos?categoriaId=&destaque=true | Lista (com filtros opcionais) |
| GET | /produtos/pesquisa/:termo | Busca por nome, marca ou categoria |
| GET | /produtos/:id | Detalhes |
| POST / PUT / DELETE | /produtos, /produtos/:id | Cadastro, alteração, exclusão |
| POST | /fotos (multipart: imagem, descricao, produtoId) | Upload para o Cloudinary |
| DELETE | /fotos/:id | Remove foto |

## TanStack Table — o que mostrar na apresentação
Arquivo: `front/src/pages/TabelaProdutos.tsx` (comentado por número).

1. **Headless**: a biblioteca calcula o estado; quem desenha o HTML somos nós (Tailwind).
2. **Colunas tipadas** com `createColumnHelper<ProdutoType>()`; `accessorFn` para dados aninhados (`categoria.nome`) e calculados (valor em estoque = preço × quantidade).
3. **Ordenação**: clique no cabeçalho (`getSortedRowModel`). O preço é convertido em número para ordenar certo.
4. **Filtro global sem acento**: "feijao" encontra "Feijão" (`globalFilterFn` personalizado).
5. **Filtros por coluna**: categoria (`filterFn: 'equals'`) e estoque baixo (`filterFn` próprio).
6. **Paginação** com 5/10/20/50 por página (`getPaginationRowModel`).
7. **Mostrar/ocultar colunas** (`columnVisibility`).
8. **Seleção de linhas** com soma do valor em estoque dos selecionados (`rowSelection`).
9. **Rodapé** com totais que respeitam os filtros (`getFilteredRowModel`).

Instalação: `npm install @tanstack/react-table@^8` · Documentação: https://tanstack.com/table/v8
