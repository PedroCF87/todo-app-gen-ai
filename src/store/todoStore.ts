"use client";
import { create } from 'zustand';
import type { Todo } from '@/types';
import { 
  addTodo as addTodoToFirestore,
  updateTodoCompletion,
  deleteTodo as deleteTodoFromFirestore,
  subscribeTodos,
  checkRateLimit,
  validateAndSanitizeTodoText
} from '@/lib/todoService';

interface TodoState {
  todos: Todo[];
  loading: boolean;
  error: string | null;
  addTodo: (text: string) => Promise<void>;
  toggleTodo: (id: string) => Promise<void>;
  removeTodo: (id: string) => Promise<void>;
  clearCompleted: () => Promise<void>;
  initializeTodos: () => Promise<void>;
  setError: (error: string | null) => void;
}

interface UIState {
  theme: 'light' | 'dark';
  setTheme: (theme: 'light' | 'dark') => void;
}

// Fallback data for when Firebase is not available
const fallbackTodos: Todo[] = [];

let unsubscribeFromTodos: (() => void) | null = null;

export const useTodoStore = create<TodoState>((set, get) => ({
  todos: fallbackTodos,
  loading: false,
  error: null,
  
  initializeTodos: async () => {
    set({ loading: true, error: null });
    try {
      // Subscribe to real-time updates from Firestore
      unsubscribeFromTodos = await subscribeTodos((todos: Todo[]) => {
        set({ 
          todos, 
          loading: false, 
          error: null 
        });
      });
    } catch (error) {
      console.error('Failed to initialize todos from Firebase:', error);
      set({ 
        loading: false, 
        error: 'Failed to connect to database. Using offline mode.',
        todos: fallbackTodos
      });
    }
  },
  
  addTodo: async (text: string) => {
    try {
      // Client-side validation and rate limiting
      const sanitizedText = validateAndSanitizeTodoText(text);
      checkRateLimit();
      
      // Check if we're at the maximum number of todos
      const { todos } = get();
      if (todos.length >= 100) {
        throw new Error('Maximum number of todos (100) reached');
      }
      
      set({ loading: true, error: null });
      
      // Add to Firestore (real-time listener will update the store)
      await addTodoToFirestore(sanitizedText);
      
      set({ loading: false });
    } catch (error) {
      const errorMessage = error instanceof Error ? error.message : 'Failed to add todo';
      console.error('Error adding todo:', error);
      set({ 
        loading: false, 
        error: errorMessage 
      });
      throw error;
    }
  },
  
  toggleTodo: async (id: string) => {
    try {
      const { todos } = get();
      const todo = todos.find(t => t.id === id);
      if (!todo) {
        throw new Error('Todo not found');
      }
      
      set({ loading: true, error: null });
      
      // Update in Firestore (real-time listener will update the store)
      await updateTodoCompletion(id, !todo.completed);
      
      set({ loading: false });
    } catch (error) {
      const errorMessage = error instanceof Error ? error.message : 'Failed to update todo';
      console.error('Error toggling todo:', error);
      set({ 
        loading: false, 
        error: errorMessage 
      });
    }
  },
  
  removeTodo: async (id: string) => {
    try {
      set({ loading: true, error: null });
      
      // Delete from Firestore (real-time listener will update the store)
      await deleteTodoFromFirestore(id);
      
      set({ loading: false });
    } catch (error) {
      const errorMessage = error instanceof Error ? error.message : 'Failed to delete todo';
      console.error('Error removing todo:', error);
      set({ 
        loading: false, 
        error: errorMessage 
      });
    }
  },
  
  clearCompleted: async () => {
    try {
      const { todos } = get();
      const completedTodos = todos.filter(todo => todo.completed);
      
      if (completedTodos.length === 0) {
        return;
      }
      
      set({ loading: true, error: null });
      
      // Delete all completed todos
      await Promise.all(
        completedTodos.map(todo => deleteTodoFromFirestore(todo.id))
      );
      
      set({ loading: false });
    } catch (error) {
      const errorMessage = error instanceof Error ? error.message : 'Failed to clear completed todos';
      console.error('Error clearing completed todos:', error);
      set({ 
        loading: false, 
        error: errorMessage 
      });
    }
  },

  setError: (error: string | null) => {
    set({ error });
  },
}));

export const useUIStore = create<UIState>((set) => ({
  theme: 'light',
  setTheme: (theme) => set({ theme }),
}));

// Cleanup function for when the app unmounts
export const cleanupTodoStore = () => {
  if (unsubscribeFromTodos) {
    unsubscribeFromTodos();
    unsubscribeFromTodos = null;
  }
};
