import fs from 'node:fs/promises'
import path from 'node:path'
import { prisma } from '../lib/prisma'
import { uploadParaCloudinary } from '../lib/cloudinary'
import { produtos } from './dados'

// Envia ao Cloudinary a imagem de cada produto que ainda NÃO tem foto
// e grava a URL (secure_url) na tabela fotos — mesmo fluxo do upload pelo site:
// arquivo (buffer) -> Cloudinary -> URL -> Prisma.
export async function enviaFotosDosProdutos() {
  const imagemPorNome = new Map(
    Object.values(produtos).flat().map(([nome, , , , , imagem]) => [nome, imagem])
  )

  const semFoto = await prisma.produto.findMany({
    where: { fotos: { none: {} } },
    orderBy: { id: 'asc' },
  })
  console.log(`Enviando ${semFoto.length} imagem(ns) ao Cloudinary...`)

  for (const produto of semFoto) {
    const arquivo = imagemPorNome.get(produto.nome)
    if (!arquivo) {
      console.log(`  - ${produto.nome}: sem imagem de exemplo, ignorado`)
      continue
    }
    const buffer = await fs.readFile(path.join(import.meta.dirname, 'imagens', arquivo))
    const url = await uploadParaCloudinary(buffer)
    await prisma.foto.create({
      data: { descricao: produto.nome.slice(0, 40), url, produtoId: produto.id },
    })
    console.log(`  ✔ ${produto.nome} -> ${url}`)
  }
}

// Executado direto com "npm run fotos"
if (process.argv[1]?.endsWith('fotos.ts')) {
  enviaFotosDosProdutos()
    .catch(e => { console.error('Erro ao enviar fotos:', e.message ?? e); process.exit(1) })
    .finally(() => prisma.$disconnect())
}
