// Dados de exemplo do Mercado do Gogó (usados pelo seed)
// [nome, marca, unidade, preço, estoque, arquivo da imagem em prisma/imagens, destaque?]
export type ProdutoSeed = [nome: string, marca: string, unidade: string, preco: number, estoque: number, imagem: string, destaque?: boolean]

export const categorias = [
  { nome: 'Alimentação', icone: '🥫' },
  { nome: 'Hortifruti', icone: '🥬' },
  { nome: 'Limpeza', icone: '🧽' },
]

export const produtos: Record<string, ProdutoSeed[]> = {
  'Alimentação': [
    ['Arroz Branco Tipo 1 5kg', 'Tio João', 'pct', 27.9, 80, 'arroz.jpg', true],
    ['Feijão Preto 1kg', 'Camil', 'pct', 8.49, 120, 'feijao.jpg'],
    ['Macarrão Espaguete 500g', 'Renata', 'pct', 4.79, 150, 'macarrao.jpg'],
    ['Óleo de Soja 900ml', 'Soya', 'un', 7.99, 90, 'oleo.jpg'],
    ['Café Torrado e Moído 500g', 'Melitta', 'pct', 21.9, 60, 'cafe.jpg', true],
    ['Leite Integral 1L', 'Piracanjuba', 'L', 5.49, 200, 'leite.jpg'],
    ['Açúcar Refinado 1kg', 'União', 'pct', 4.99, 110, 'acucar.jpg'],
    ['Pão de Forma 500g', 'Pullman', 'pct', 9.9, 40, 'pao.jpg'],
    ['Ovos Brancos', 'Granja Mantiqueira', 'dz', 12.9, 50, 'ovos.jpg', true],
    ['Biscoito Recheado 130g', 'Oreo', 'pct', 3.99, 8, 'biscoito.jpg'],
    ['Molho de Tomate 340g', 'Pomarola', 'un', 3.29, 95, 'molho.jpg'],
    ['Queijo Mussarela', 'Tirolez', 'kg', 44.9, 15, 'queijo.jpg'],
  ],
  'Hortifruti': [
    ['Banana Prata', 'Hortifruti Local', 'kg', 6.99, 70, 'banana.jpg', true],
    ['Maçã Gala', 'Fischer', 'kg', 9.98, 55, 'maca.jpg'],
    ['Tomate Italiano', 'Hortifruti Local', 'kg', 8.49, 40, 'tomate.jpg', true],
    ['Alface Crespa', 'Horta Orgânica', 'un', 3.49, 30, 'alface.jpg'],
    ['Cenoura', 'Hortifruti Local', 'kg', 4.99, 45, 'cenoura.jpg'],
    ['Batata Inglesa', 'Hortifruti Local', 'kg', 5.79, 100, 'batata.jpg'],
    ['Cebola', 'Hortifruti Local', 'kg', 4.49, 85, 'cebola.jpg'],
    ['Laranja Pera', 'Citrus Sul', 'kg', 3.99, 120, 'laranja.jpg'],
    ['Morango 250g', 'Vale do Caí', 'bdj', 9.9, 6, 'morango.jpg'],
    ['Abacate', 'Hortifruti Local', 'kg', 8.9, 25, 'abacate.jpg'],
  ],
  'Limpeza': [
    ['Detergente Líquido 500ml', 'Ypê', 'un', 2.69, 160, 'detergente.jpg', true],
    ['Sabão em Pó 1,6kg', 'Omo', 'pct', 24.9, 35, 'sabao.jpg'],
    ['Água Sanitária 2L', 'Qboa', 'L', 7.49, 70, 'agua-sanitaria.jpg'],
    ['Desinfetante 2L Lavanda', 'Pinho Sol', 'L', 12.9, 45, 'desinfetante.jpg'],
    ['Esponja Multiuso c/ 4', 'Scotch-Brite', 'pct', 8.99, 60, 'esponja.jpg'],
    ['Papel Higiênico 12 rolos', 'Neve', 'pct', 22.9, 5, 'papel-higienico.jpg', true],
    ['Amaciante 2L', 'Comfort', 'L', 19.9, 28, 'amaciante.jpg'],
    ['Saco de Lixo 50L c/ 30', 'Dover Roll', 'pct', 11.5, 4, 'saco-lixo.jpg'],
  ],
}
