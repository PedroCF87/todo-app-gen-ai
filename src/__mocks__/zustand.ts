export const useTodoStore = jest.fn(() => ({
  todos: [
    { 
      id: '1', 
      text: 'Test todo 1', 
      completed: false,
      createdAt: new Date('2025-01-01'),
      updatedAt: new Date('2025-01-01')
    },
    { 
      id: '2', 
      text: 'Test todo 2', 
      completed: true,
      createdAt: new Date('2025-01-01'),
      updatedAt: new Date('2025-01-01')
    }
  ],
  loading: false,
  error: null,
  addTodo: jest.fn(),
  toggleTodo: jest.fn(),
  removeTodo: jest.fn(),
  clearCompleted: jest.fn(),
  initializeTodos: jest.fn(),
  setError: jest.fn(),
}));
