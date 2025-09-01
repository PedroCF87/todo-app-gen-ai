import { render, screen, fireEvent, waitFor } from '@testing-library/react';
import { AddTodoForm } from '../AddTodoForm';

describe('AddTodoForm', () => {
  it('renders the form', () => {
    render(<AddTodoForm />);
    expect(screen.getByRole('form')).toBeInTheDocument();
    expect(screen.getByPlaceholderText('Add a new task')).toBeInTheDocument();
    expect(screen.getByRole('button', { name: /add todo/i })).toBeInTheDocument();
  });

  it('disables the button when the input is empty', () => {
    render(<AddTodoForm />);
    expect(screen.getByRole('button', { name: /add todo/i })).toBeDisabled();
  });

  it('enables the button when the input has text', () => {
    render(<AddTodoForm />);
    const input = screen.getByPlaceholderText('Add a new task');
    fireEvent.change(input, { target: { value: 'New Task' } });
    expect(screen.getByRole('button', { name: /add todo/i })).toBeEnabled();
  });

  it('calls onAddTodo with the input text on form submission', () => {
    const onAddTodo = jest.fn();
    render(<AddTodoForm onAddTodo={onAddTodo} />);
    const input = screen.getByPlaceholderText('Add a new task');
    fireEvent.change(input, { target: { value: 'New Task' } });
    fireEvent.click(screen.getByRole('button', { name: /add todo/i }));
    expect(onAddTodo).toHaveBeenCalledWith('New Task');
  });

  it('clears the input after form submission', async () => {
    const onAddTodo = jest.fn();
    render(<AddTodoForm onAddTodo={onAddTodo} />);
    const input = screen.getByPlaceholderText('Add a new task') as HTMLInputElement;
    fireEvent.change(input, { target: { value: 'New Task' } });
    fireEvent.click(screen.getByRole('button', { name: /add todo/i }));
    expect(input.value).toBe('');
  });

});
