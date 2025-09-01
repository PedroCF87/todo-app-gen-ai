import { render, screen, fireEvent } from '@testing-library/react';
import { TodoItem } from '../TodoItem';
import type { Todo } from '@/types';

const mockTodo: Todo = {
  id: '1',
  text: 'Test Todo',
  completed: false,
};

describe('TodoItem', () => {
  it('renders the todo text', () => {
    render(<TodoItem todo={mockTodo} />);
    expect(screen.getByText('Test Todo')).toBeInTheDocument();
  });

  it('shows the todo as not completed', () => {
    render(<TodoItem todo={mockTodo} />);
    expect(screen.getByText('Test Todo')).not.toHaveClass('line-through');
  });

  it('shows the todo as completed', () => {
    const completedTodo = { ...mockTodo, completed: true };
    render(<TodoItem todo={completedTodo} />);
    expect(screen.getByText('Test Todo')).toHaveClass('line-through');
  });

  it('calls onToggle when the checkbox is clicked', () => {
    const onToggle = jest.fn();
    render(<TodoItem todo={mockTodo} onToggle={onToggle} />);
    fireEvent.click(screen.getByLabelText(/mark "test todo" as complete/i));
    expect(onToggle).toHaveBeenCalledWith('1');
  });

  it('calls onRemove when the remove button is clicked', () => {
    const onRemove = jest.fn();
    render(<TodoItem todo={mockTodo} onRemove={onRemove} />);
    fireEvent.click(screen.getByLabelText(/remove "test todo" from list/i));
    expect(onRemove).toHaveBeenCalledWith('1');
  });

  it('has accessible labels for buttons', () => {
    render(<TodoItem todo={mockTodo} />);
    expect(screen.getByLabelText('Mark "Test Todo" as complete')).toBeInTheDocument();
    expect(screen.getByLabelText('Remove "Test Todo" from list')).toBeInTheDocument();

    const completedTodo = { ...mockTodo, completed: true };
    render(<TodoItem todo={completedTodo} />);
    expect(screen.getByLabelText('Mark "Test Todo" as incomplete')).toBeInTheDocument();
  });
});
