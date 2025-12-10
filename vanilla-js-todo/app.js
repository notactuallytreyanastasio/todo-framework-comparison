class TodoApp {
  constructor() {
    this.todos = [];
    this.filter = 'all';
    this.nextId = 1;

    this.todoInput = document.getElementById('todo-input');
    this.addButton = document.getElementById('add-button');
    this.todoList = document.getElementById('todo-list');
    this.todoFooter = document.getElementById('todo-footer');
    this.todoCount = document.getElementById('todo-count');
    this.clearCompletedButton = document.getElementById('clear-completed');
    this.filterButtons = document.querySelectorAll('[data-filter]');

    this.bindEvents();
    this.render();
  }

  bindEvents() {
    this.addButton.addEventListener('click', () => this.addTodo());
    this.todoInput.addEventListener('keypress', (e) => {
      if (e.key === 'Enter') this.addTodo();
    });
    this.clearCompletedButton.addEventListener('click', () => this.clearCompleted());
    this.filterButtons.forEach(button => {
      button.addEventListener('click', () => this.setFilter(button.dataset.filter));
    });
  }

  addTodo() {
    const text = this.todoInput.value.trim();
    if (text) {
      this.todos.push({
        id: this.nextId++,
        text,
        completed: false,
        createdAt: new Date()
      });
      this.todoInput.value = '';
      this.render();
    }
  }

  toggleTodo(id) {
    const todo = this.todos.find(t => t.id === id);
    if (todo) {
      todo.completed = !todo.completed;
      this.render();
    }
  }

  deleteTodo(id) {
    this.todos = this.todos.filter(t => t.id !== id);
    this.render();
  }

  clearCompleted() {
    this.todos = this.todos.filter(t => !t.completed);
    this.render();
  }

  setFilter(filter) {
    this.filter = filter;
    this.filterButtons.forEach(button => {
      button.classList.toggle('active', button.dataset.filter === filter);
    });
    this.render();
  }

  getFilteredTodos() {
    switch (this.filter) {
      case 'active':
        return this.todos.filter(t => !t.completed);
      case 'completed':
        return this.todos.filter(t => t.completed);
      default:
        return this.todos;
    }
  }

  getActiveCount() {
    return this.todos.filter(t => !t.completed).length;
  }

  render() {
    const filteredTodos = this.getFilteredTodos();

    this.todoList.innerHTML = filteredTodos.map(todo => `
      <li class="todo-item ${todo.completed ? 'completed' : ''}" data-id="${todo.id}">
        <input
          type="checkbox"
          class="todo-checkbox"
          ${todo.completed ? 'checked' : ''}
        />
        <span class="todo-text">${this.escapeHtml(todo.text)}</span>
        <button class="delete-button">×</button>
      </li>
    `).join('');

    this.todoList.querySelectorAll('.todo-item').forEach(item => {
      const id = parseInt(item.dataset.id);
      const checkbox = item.querySelector('.todo-checkbox');
      const deleteButton = item.querySelector('.delete-button');

      checkbox.addEventListener('change', () => this.toggleTodo(id));
      deleteButton.addEventListener('click', () => this.deleteTodo(id));
    });

    const activeCount = this.getActiveCount();
    this.todoCount.textContent = `${activeCount} item${activeCount !== 1 ? 's' : ''} left`;

    this.todoFooter.style.display = this.todos.length > 0 ? 'flex' : 'none';
  }

  escapeHtml(text) {
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
  }
}

document.addEventListener('DOMContentLoaded', () => {
  new TodoApp();
});
