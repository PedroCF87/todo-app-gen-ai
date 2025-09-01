import Link from 'next/link';
import type { Metadata } from 'next';

export const metadata: Metadata = {
  title: 'Welcome',
  description: 'Welcome to TodoApp - your simple and effective task management solution.',
};

export default function HomePage() {
  return (
    <div className="text-center max-w-2xl mx-auto py-12">
      <h1 className="text-4xl font-bold mb-6 text-gray-900">
        Welcome to TodoApp
      </h1>
      <p className="text-lg text-gray-600 mb-8">
        Simple, fast, and accessible task management for everyone.
        Keep track of your daily tasks and boost your productivity.
      </p>
      <div className="space-y-4 sm:space-y-0 sm:space-x-4 sm:flex sm:justify-center">
        <Link 
          href="/dashboard" 
          className="inline-block px-6 py-3 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 transition-colors"
        >
          Go to Dashboard
        </Link>
        <Link 
          href="/about" 
          className="inline-block px-6 py-3 border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50 focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 transition-colors"
        >
          Learn More
        </Link>
      </div>
    </div>
  );
}
