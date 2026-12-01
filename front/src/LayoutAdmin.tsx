import { Outlet } from 'react-router-dom'
import { Toaster } from 'sonner'
import TituloAdmin from './components/TituloAdmin.tsx'

// Layout da área do administrador: gestão de produtos (TanStack Table), cadastro e edição
export default function LayoutAdmin() {
  return (
    <div className="min-h-screen flex flex-col bg-stone-100">
      <TituloAdmin />
      <main className="flex-1 pb-16">
        <Outlet />
      </main>
      <footer className="border-t border-stone-200 py-4 text-center text-xs text-stone-500">
        Mercado do Gogó · Área do administrador
      </footer>
      <Toaster richColors position="top-center" />
    </div>
  )
}
