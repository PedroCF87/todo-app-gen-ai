'use client';

import { useState, FormEvent, ChangeEvent } from 'react';
import { useTodoStore } from '@/store/todoStore';

export function AddTodoForm() {
  const [text, setText] = useState('');
  const [isSubmitting, setIsSubmitting] = useState(false);
  const { addTodo, error, setError } = useTodoStore();

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault();
    
    const trimmedText = text.trim();
    
    // Client-side validation
    if (!trimmedText) {
      setError('Task cannot be empty');
      return;
    }
    
    if (trimmedText.length > 280) {
      setError('Task is too long (maximum 280 characters)');
      return;
    }
    
    if (trimmedText.length < 1) {
      setError('Task is too short');
      return;
    }
    
    if (isSubmitting) {
      return;
    }
    
    setIsSubmitting(true);
    setError(null);
    
    try {
      await addTodo(trimmedText);
      setText('');
    } catch (error) {
      console.error('Failed to add todo:', error);
      // Error is already set in the store by addTodo
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleInputChange = (e: ChangeEvent<HTMLInputElement>) => {
    const newText = e.target.value;
    setText(newText);
    
    // Clear error when user starts typing
    if (error) {
      setError(null);
    }
    
    // Show character count warning
    if (newText.length > 250) {
      setError(`${280 - newText.length} characters remaining`);
    }
  };

  return (
    <div className="space-y-2">
      <form onSubmit={handleSubmit} className="flex gap-2" role="form" aria-label="Add new todo">
        <label htmlFor="todo-input" className="sr-only">
          Add a new task
        </label>
        <input
          id="todo-input"
          type="text"
          value={text}
          onChange={handleInputChange}
          placeholder="Add a new task (max 280 characters)"
          className={`
            flex-grow p-2 border rounded transition-colors
            focus:ring-2 focus:ring-blue-500 focus:border-blue-500
            ${error && !text.length ? 'border-red-500' : 'border-gray-300'}
            ${isSubmitting ? 'opacity-50' : ''}
          `}
          aria-describedby="todo-input-help todo-error"
          disabled={isSubmitting}
          maxLength={300} // Slightly higher than validation to allow user to see the error
          autoComplete="off"
        />
        <button 
          type="submit" 
          className="px-4 py-2 bg-blue-500 text-white rounded hover:bg-blue-600 focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
          disabled={isSubmitting || !text.trim()}
          aria-label="Add todo"
        >
          {isSubmitting ? 'Adding...' : 'Add'}
        </button>
      </form>
      
      <div className="text-sm">
        <div id="todo-input-help" className="sr-only">
          Enter a task description and press Add to create a new task
        </div>
        
        {/* Character count */}
        <div className={`text-right ${text.length > 250 ? 'text-orange-600' : 'text-gray-500'}`}>
          {text.length}/280
        </div>
        
        {/* Error message */}
        {error && (
          <div 
            id="todo-error" 
            className={`text-sm mt-1 ${
              error.includes('remaining') ? 'text-orange-600' : 'text-red-600'
            }`}
            role="alert"
            aria-live="polite"
          >
            {error}
          </div>
        )}
      </div>
    </div>
  );
}
