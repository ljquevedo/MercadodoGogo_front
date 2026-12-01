import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { createBrowserRouter, Navigate, RouterProvider } from 'react-router-dom'
import './index.css'

import Layout from './Layout.tsx'
import LayoutAdmin from './LayoutAdmin.tsx'
import Home from './pages/Home.tsx'
import Detalhes from './pages/Detalhes.tsx'
import TabelaProdutos from './pages/TabelaProdutos.tsx'
import FormProduto from './pages/FormProduto.tsx'

const rotas = createBrowserRouter([
  // ---------- Área do cliente (loja) ----------
  {
    path: '/',
    element: <Layout />,
    children: [
      { index: true, element: <Home /> },
      { path: 'detalhes/:produtoId', element: <Detalhes /> },
    ],
  },

  // ---------- Área do administrador ----------
  {
    path: '/admin',
    element: <LayoutAdmin />,
    children: [
      { index: true, element: <TabelaProdutos /> },          // TanStack Table
      { path: 'produtos/novo', element: <FormProduto /> },
      { path: 'produtos/:produtoId/editar', element: <FormProduto /> },
    ],
  },

  // Endereços antigos continuam funcionando
  { path: '/produtos', element: <Navigate to="/admin" replace /> },
  { path: '/produtos/novo', element: <Navigate to="/admin/produtos/novo" replace /> },
])

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <RouterProvider router={rotas} />
  </StrictMode>,
)
