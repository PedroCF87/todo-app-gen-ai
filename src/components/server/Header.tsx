
import Link from 'next/link';
import { MobileMenu } from '@/components/client/MobileMenu';

export function Header() {
  return (
    <header className="bg-gray-800 text-white p-4 sticky top-0 z-50">
      <nav className="container mx-auto flex justify-between items-center" aria-label="Main navigation">
        <Link 
          href="/" 
          className="font-bold text-xl hover:text-gray-300 focus:ring-2 focus:ring-white focus:ring-offset-2 focus:ring-offset-gray-800 rounded px-2 py-1"
        >
          TodoApp
        </Link>
        
        {/* Desktop Navigation */}
        <div className="hidden md:flex space-x-4">
          <Link 
            href="/dashboard" 
            className="hover:text-gray-300 focus:ring-2 focus:ring-white focus:ring-offset-2 focus:ring-offset-gray-800 rounded px-3 py-1 transition-colors"
          >
            Dashboard
          </Link>
          <Link 
            href="/about"
            className="hover:text-gray-300 focus:ring-2 focus:ring-white focus:ring-offset-2 focus:ring-offset-gray-800 rounded px-3 py-1 transition-colors"
          >
            About
          </Link>
        </div>

        {/* Mobile Navigation */}
        <div className="md:hidden">
          <MobileMenu />
        </div>
      </nav>
    </header>
  );
}
