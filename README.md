# To-Do List Framework Comparison

A comparison of the same to-do list application built in four different frontend frameworks/approaches.

## Implementations

| Framework | Branch | Key Technologies |
|-----------|--------|------------------|
| React | `react-todo` | React 18, Vite, TypeScript, Hooks |
| Angular | `angular-todo` | Angular 19, Standalone Components, Signals |
| Vanilla JS | `vanilla-js-todo` | Pure JavaScript, ES6 Classes, No Dependencies |
| Gleam | `gleam-todo` | Gleam, Lustre, Functional Programming |

## Features (All Implementations)

- Add new to-do items
- Mark items as complete/incomplete
- Delete individual items
- Filter by All/Active/Completed
- Clear all completed items
- Display count of remaining items

## Quick Start

### React
```bash
cd react-todo
npm install
npm run dev
```

### Angular
```bash
cd angular-todo
npm install
npm start
```

### Vanilla JS
```bash
cd vanilla-js-todo
# Open index.html in browser, or use a local server:
npx serve .
```

### Gleam
```bash
cd todo_gleam
gleam build --target javascript
# Open index.html in browser, or use a local server:
npx serve .
```

## Framework Comparison

### React (react-todo)

**Approach:** Component-based with hooks for state management

**Pros:**
- Excellent TypeScript integration
- Large ecosystem and community
- Virtual DOM for efficient updates
- Declarative component model
- Fast development with hot reload

**Cons:**
- Requires build tooling
- Learning curve for hooks/state management
- Bundle size overhead

**Code Characteristics:**
- Uses `useState` for reactive state
- JSX for declarative templates
- Immutable state updates with spread operator

### Angular (angular-todo)

**Approach:** Full framework with standalone components and signals

**Pros:**
- Complete solution out of the box
- Strong typing with TypeScript
- Modern signals API for reactivity
- Built-in testing framework
- Good for large-scale applications

**Cons:**
- Steeper learning curve
- Larger bundle size
- More boilerplate

**Code Characteristics:**
- Uses signals for fine-grained reactivity
- Template syntax with `@for` and `@if` blocks
- Two-way binding with ngModel
- Computed signals for derived state

### Vanilla JS (vanilla-js-todo)

**Approach:** Pure JavaScript with ES6 classes

**Pros:**
- No dependencies
- Smallest bundle size
- Full control over implementation
- No build step required
- Direct DOM manipulation

**Cons:**
- Manual DOM updates
- No virtual DOM optimization
- More boilerplate for state management
- Less developer tooling

**Code Characteristics:**
- ES6 class for encapsulation
- Template literals for HTML generation
- Event delegation pattern
- Direct DOM manipulation

### Gleam (todo_gleam)

**Approach:** Functional programming with Lustre (Elm architecture)

**Pros:**
- Type-safe functional language
- Immutable by default
- Elm-like architecture (Model-Update-View)
- Compiles to JavaScript
- Pattern matching for clean code

**Cons:**
- Smaller ecosystem
- Newer language
- Requires learning functional patterns
- Build step required

**Code Characteristics:**
- Sum types for messages and state
- Pattern matching in case expressions
- Pure update function
- Declarative view functions

## Bundle Size Comparison

| Framework | Dev Dependencies | Production Bundle (approx) |
|-----------|------------------|---------------------------|
| Vanilla JS | 0 | ~5 KB |
| Gleam | Lustre runtime | ~50 KB |
| React | React, ReactDOM | ~150 KB |
| Angular | Angular core | ~180 KB |

*Sizes are approximate and vary based on configuration*

## Development Experience

| Aspect | React | Angular | Vanilla JS | Gleam |
|--------|-------|---------|------------|-------|
| Setup Time | Medium | Medium | None | Medium |
| Hot Reload | Yes | Yes | No | No |
| Type Safety | Good | Excellent | None | Excellent |
| Tooling | Excellent | Excellent | Basic | Good |
| Learning Curve | Medium | High | Low | Medium-High |

## Decision Summary

- **Choose React** if you want a balance of developer experience, ecosystem, and flexibility
- **Choose Angular** for large enterprise applications with complex requirements
- **Choose Vanilla JS** for maximum control and minimal bundle size
- **Choose Gleam** for type-safe functional programming with modern patterns

## Project Structure

```
.
├── react-todo/          # React implementation
├── angular-todo/        # Angular implementation
├── vanilla-js-todo/     # Vanilla JS implementation
├── todo_gleam/          # Gleam implementation
├── docs/                # Decision graph visualization
└── README.md            # This file
```

## Decision Graph

View the decision-making process at the `/docs` directory or run `deciduous serve` to see the live graph.

## License

MIT
