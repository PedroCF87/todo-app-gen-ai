import type { Metadata } from 'next';

export const metadata: Metadata = {
  title: 'About',
  description: 'Learn about TodoApp - a modern, accessible todo list application showcasing Next.js 14 best practices.',
};

export default function AboutPage() {
  return (
    <div className="max-w-3xl mx-auto py-8">
      <h1 className="text-3xl font-bold mb-6">About TodoApp</h1>
      
      <div className="prose prose-gray max-w-none">
        <p className="text-lg text-gray-600 mb-6">
          TodoApp is a modern, accessible todo list application designed to showcase 
          Next.js 14 best practices and demonstrate clean, maintainable code.
        </p>

        <section className="mb-8">
          <h2 className="text-2xl font-semibold mb-4">Features</h2>
          <ul className="list-disc list-inside space-y-2 text-gray-700">
            <li>✅ Fully accessible with keyboard navigation and screen reader support</li>
            <li>📱 Mobile-first responsive design</li>
            <li>💾 Persistent storage using localStorage</li>
            <li>⚡ Optimized performance with proper server/client component separation</li>
            <li>🎨 Clean UI with Tailwind CSS</li>
            <li>🔧 State management with Zustand</li>
            <li>🛡️ Error boundaries for robust error handling</li>
            <li>🔍 SEO optimized with proper meta tags</li>
          </ul>
        </section>

        <section className="mb-8">
          <h2 className="text-2xl font-semibold mb-4">Technology Stack</h2>
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div className="bg-gray-50 p-4 rounded-lg">
              <h3 className="font-semibold mb-2">Frontend</h3>
              <ul className="text-sm text-gray-600 space-y-1">
                <li>Next.js 14 (App Router)</li>
                <li>React 18</li>
                <li>TypeScript</li>
                <li>Tailwind CSS</li>
              </ul>
            </div>
            <div className="bg-gray-50 p-4 rounded-lg">
              <h3 className="font-semibold mb-2">State & Storage</h3>
              <ul className="text-sm text-gray-600 space-y-1">
                <li>Zustand (State Management)</li>
                <li>localStorage (Persistence)</li>
                <li>Error Boundaries</li>
                <li>Accessibility First</li>
              </ul>
            </div>
          </div>
        </section>

        <section>
          <h2 className="text-2xl font-semibold mb-4">Purpose</h2>
          <p className="text-gray-700">
            This application was created to demonstrate modern web development practices,
            including accessibility, performance optimization, and clean code architecture.
            It serves as a portfolio piece showcasing expertise in Next.js 14 and React development.
          </p>
        </section>
      </div>
    </div>
  );
}
  