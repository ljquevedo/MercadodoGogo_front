import { Link, NavLink } from 'react-router-dom'

const linkClasse = ({ isActive }: { isActive: boolean }) =>
  `px-3 py-2 rounded-lg text-sm font-medium transition ${
    isActive ? 'bg-milho text-stone-900' : 'text-stone-200 hover:bg-stone-700'
  }`

// Cabeçalho da área do administrador (visual escuro, para não confundir com a loja)
export default function TituloAdmin() {
  return (
    <header className="bg-stone-900 text-white">
      <div className="max-w-7xl mx-auto px-4 py-3 flex flex-wrap items-center justify-between gap-3">
        <Link to="/admin" className="flex items-center gap-3">
          <span className="grid place-items-center w-10 h-10 rounded-lg bg-milho text-xl">🛠️</span>
          <span className="leading-tight">
            <span className="block font-display text-xl font-extrabold tracking-tight">Mercado do Gogó</span>
            <span className="block text-xs text-milho font-semibold uppercase tracking-wider">Administração</span>
          </span>
        </Link>
        <nav className="flex flex-wrap gap-1">
          <NavLink to="/admin" end className={linkClasse}>Gestão de Produtos</NavLink>
          <NavLink to="/admin/produtos/novo" className={linkClasse}>+ Novo Produto</NavLink>
          <a href="/" target="_blank" rel="noreferrer" className="px-3 py-2 rounded-lg text-sm font-medium text-stone-200 hover:bg-stone-700">
            Ver loja ↗
          </a>
        </nav>
      </div>
    </header>
  )
}
