import { Router } from 'express'
import { z } from 'zod'
import { prisma } from '../../lib/prisma'
import { uploadParaCloudinary } from '../../lib/cloudinary'

import multer from 'multer'

const router = Router()

const fotoSchema = z.object({
  descricao: z.string()
    .min(1, 'Descrição não pode ser vazia.')
    .max(40, 'Descrição deve ter no máximo 40 caracteres.'),
  produtoId: z.coerce
    .number({ message: 'produtoId deve ser um número inteiro.' })
    .int('produtoId deve ser um número inteiro.')
    .positive('produtoId deve ser um número inteiro positivo.'),
})

// Tipo inferido automaticamente pelo Zod a partir do schema acima
type FotoInput = z.infer<typeof fotoSchema>

router.get('/', async (req, res) => {
  try {
    const fotos = await prisma.foto.findMany({ include: { produto: true } })
    res.status(200).json(fotos)
  } catch (error) {
    res.status(500).json({ erro: error })
  }
})

// Multer: guarda o arquivo em memória (buffer) para depois enviar ao Cloudinary
const upload = multer({ storage: multer.memoryStorage() })

router.post('/', upload.single('imagem'), async (req, res) => {
  try {
    // Valida se o arquivo foi enviado
    if (!req.file) {
      res.status(400).json({ erro: 'Imagem é obrigatória.' })
      return
    }

    // Valida os campos de texto com Zod
    const valida = fotoSchema.safeParse(req.body)
    if (!valida.success) {
      const erros = valida.error.issues.map(e => ({
        campo: e.path[0],
        mensagem: e.message,
      }))
      res.status(400).json({ erros })
      return
    }

    // Dados já validados
    const { descricao, produtoId }: FotoInput = valida.data

    // Faz o upload da imagem e recebe a URL do Cloudinary
    const url: string = await uploadParaCloudinary(req.file.buffer)

    // Salva os dados no banco de dados
    const foto = await prisma.foto.create({
      data: { descricao, url, produtoId },
    })

    res.status(201).json(foto)

  } catch (error) {
    // Erro P2003 = chave estrangeira inválida (produto não existe)
    if ((error as any).code == 'P2003') {
      res.status(404).json({ erro: 'Produto não encontrado.' })
      return
    }
    res.status(500).json({ erro: 'Erro interno no servidor.' })
  }
})

router.delete('/:id', async (req, res) => {
  try {
    const foto = await prisma.foto.delete({ where: { id: Number(req.params.id) } })
    res.status(200).json(foto)
  } catch (error) {
    res.status(404).json({ erro: 'Foto não encontrada.' })
  }
})

export default router
