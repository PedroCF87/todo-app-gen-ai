// src/app/layout.tsx
import type { Metadata } from 'next';
import { Inter } from 'next/font/google';
import './globals.css'; // Assuming you have global styles
import { Header } from '@/components/server/Header'; // Path alias example

const inter = Inter({ subsets: ['latin'] });

export const metadata: Metadata = {
  title: {
    default: 'TodoApp - Simple Task Management',
    template: '%s | TodoApp'
  },
  description: 'A modern, accessible todo list application built with Next.js 14, featuring responsive design and persistent storage.',
  keywords: ['todo', 'task management', 'productivity', 'next.js', 'react'],
  authors: [{ name: 'Pedro Delfos' }],
  creator: 'Pedro Delfos',
  openGraph: {
    type: 'website',
    locale: 'en_US',
    url: 'https://nextjs-todo-app.vercel.app',
    title: 'TodoApp - Simple Task Management',
    description: 'A modern, accessible todo list application built with Next.js 14.',
    siteName: 'TodoApp',
  },
  twitter: {
    card: 'summary_large_image',
    title: 'TodoApp - Simple Task Management',
    description: 'A modern, accessible todo list application built with Next.js 14.',
  },
  robots: {
    index: true,
    follow: true,
    googleBot: {
      index: true,
      follow: true,
      'max-video-preview': -1,
      'max-image-preview': 'large',
      'max-snippet': -1,
    },
  },
};

export const viewport = {
  width: 'device-width',
  initialScale: 1,
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en">
      <body className={inter.className}>
        <Header />
        <main className="container mx-auto p-4">
          {children}
        </main>
      </body>
    </html>
  );
}
