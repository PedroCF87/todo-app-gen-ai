'use client';

import type { Todo } from '@/types';
import { useTodoStore } from '@/store/todoStore';

interface TodoItemProps {
  todo: Todo;
}

export function TodoItem({ todo }: TodoItemProps) {
  const { toggleTodo, removeTodo, loading } = useTodoStore();

  const handleToggle = async () => {
    try {
      await toggleTodo(todo.id);
    } catch (error) {
      console.error('Failed to toggle todo:', error);
    }
  };

  const handleRemove = async () => {
    try {
      await removeTodo(todo.id);
    } catch (error) {
      console.error('Failed to remove todo:', error);
    }
  };

  return (
    <div 
      className={`
        flex items-center justify-between p-3 bg-gray-100 rounded-md hover:bg-gray-200 transition-colors
        ${loading ? 'opacity-50' : ''}
      `}
      role="listitem"
    >
      <div className="flex items-center gap-3 flex-grow">
        <button
          onClick={handleToggle}
          className={`
            flex-shrink-0 w-5 h-5 rounded border-2 transition-colors focus:ring-2 focus:ring-blue-500 focus:ring-offset-2
            ${todo.completed 
              ? 'bg-blue-500 border-blue-500' 
              : 'border-gray-300 hover:border-blue-400'
            }
            ${loading ? 'cursor-not-allowed' : 'cursor-pointer'}
          `}
          aria-label={`Mark "${todo.text}" as ${todo.completed ? 'incomplete' : 'complete'}`}
          aria-pressed={todo.completed}
          type="button"
          disabled={loading}
        >
          {todo.completed && (
            <svg 
              className="w-3 h-3 text-white mx-auto" 
              fill="currentColor" 
              viewBox="0 0 20 20"
              aria-hidden="true"
            >
              <path 
                fillRule="evenodd" 
                d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" 
                clipRule="evenodd" 
              />
            </svg>
          )}
        </button>
        <span 
          className={`
            flex-grow text-gray-900
            ${todo.completed ? 'line-through text-gray-500' : ''}
          `}
        >
          {todo.text}
        </span>
        {todo.createdAt && (
          <span className="text-xs text-gray-400 flex-shrink-0">
            {todo.createdAt.toLocaleDateString()}
          </span>
        )}
      </div>
      <button
        onClick={handleRemove}
        className={`
          ml-3 px-3 py-1 text-sm text-red-600 hover:text-red-800 hover:bg-red-50 rounded transition-colors
          focus:ring-2 focus:ring-red-500 focus:ring-offset-2
          ${loading ? 'cursor-not-allowed opacity-50' : ''}
        `}
        aria-label={`Delete "${todo.text}"`}
        type="button"
        disabled={loading}
      >
        Delete
      </button>
    </div>
  );
}
