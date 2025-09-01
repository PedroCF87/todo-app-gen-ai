"use client";
import { 
  collection, 
  addDoc, 
  updateDoc, 
  deleteDoc, 
  doc, 
  onSnapshot, 
  query, 
  orderBy, 
  Timestamp,
  serverTimestamp,
  QuerySnapshot,
  DocumentData
} from 'firebase/firestore';
import { getFirebaseDb } from './firebase';
import type { Todo } from '@/types';
import DOMPurify from 'dompurify';

const COLLECTION_NAME = 'todos';

// Validation constants
const MAX_TODO_TEXT_LENGTH = 280;
const MIN_TODO_TEXT_LENGTH = 1;
const MAX_TODOS_PER_SESSION = 100;

// Input validation and sanitization
export function validateAndSanitizeTodoText(text: string): string {
  if (typeof text !== 'string') {
    throw new Error('Todo text must be a string');
  }

  const trimmedText = text.trim();
  
  if (trimmedText.length < MIN_TODO_TEXT_LENGTH) {
    throw new Error('Todo text cannot be empty');
  }
  
  if (trimmedText.length > MAX_TODO_TEXT_LENGTH) {
    throw new Error(`Todo text cannot exceed ${MAX_TODO_TEXT_LENGTH} characters`);
  }

  // Sanitize the input to prevent XSS
  const sanitizedText = DOMPurify.sanitize(trimmedText, { 
    ALLOWED_TAGS: [],
    ALLOWED_ATTR: []
  });

  if (!sanitizedText || sanitizedText.length === 0) {
    throw new Error('Todo text contains invalid content');
  }

  return sanitizedText;
}

// Convert Firestore document to Todo type
function convertFirestoreDocToTodo(doc: any): Todo {
  const data = doc.data();
  return {
    id: doc.id,
    text: data.text,
    completed: data.completed,
    createdAt: data.createdAt?.toDate(),
    updatedAt: data.updatedAt?.toDate(),
  };
}

// Add a new todo
export async function addTodo(text: string): Promise<string> {
  try {
    const sanitizedText = validateAndSanitizeTodoText(text);
    const db = await getFirebaseDb();
    const todoData = {
      text: sanitizedText,
      completed: false,
      createdAt: serverTimestamp(),
      updatedAt: serverTimestamp(),
    };
    const docRef = await addDoc(collection(db, COLLECTION_NAME), todoData);
    return docRef.id;
  } catch (error) {
    console.error('Error adding todo:', error);
    throw error;
  }
}

// Update todo completion status
export async function updateTodoCompletion(id: string, completed: boolean): Promise<void> {
  try {
    if (typeof completed !== 'boolean') {
      throw new Error('Completed status must be a boolean');
    }
    const db = await getFirebaseDb();
    const todoRef = doc(db, COLLECTION_NAME, id);
    await updateDoc(todoRef, {
      completed,
      updatedAt: serverTimestamp(),
    });
  } catch (error) {
    console.error('Error updating todo:', error);
    throw error;
  }
}

// Delete a todo
export async function deleteTodo(id: string): Promise<void> {
  try {
    const db = await getFirebaseDb();
    const todoRef = doc(db, COLLECTION_NAME, id);
    await deleteDoc(todoRef);
  } catch (error) {
    console.error('Error deleting todo:', error);
    throw error;
  }
}

// Subscribe to todos with real-time updates
export async function subscribeTodos(callback: (todos: Todo[]) => void): Promise<() => void> {
  const db = await getFirebaseDb();
  const q = query(
    collection(db, COLLECTION_NAME), 
    orderBy('createdAt', 'desc')
  );

  const unsubscribe = onSnapshot(
    q,
    (snapshot: QuerySnapshot<DocumentData>) => {
      const todos = snapshot.docs.map(convertFirestoreDocToTodo);
      callback(todos);
    },
    (error) => {
      console.error('Error in todos subscription:', error);
      // Call callback with empty array on error to prevent app crash
      callback([]);
    }
  );

  return unsubscribe;
}

// Rate limiting helper (client-side basic protection)
let todoCreationCount = 0;
let lastResetTime = Date.now();
const RATE_LIMIT_WINDOW = 60000; // 1 minute
const MAX_TODOS_PER_MINUTE = 10;

export function checkRateLimit(): void {
  const now = Date.now();
  
  // Reset counter if window has passed
  if (now - lastResetTime > RATE_LIMIT_WINDOW) {
    todoCreationCount = 0;
    lastResetTime = now;
  }
  
  if (todoCreationCount >= MAX_TODOS_PER_MINUTE) {
    throw new Error('Rate limit exceeded. Please wait before creating more todos.');
  }
  
  todoCreationCount++;
}
