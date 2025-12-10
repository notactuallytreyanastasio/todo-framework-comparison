import gleam/int
import gleam/list
import gleam/string
import lustre
import lustre/attribute.{class}
import lustre/element.{type Element, text}
import lustre/element/html.{button, div, h1, input, li, span, ul}
import lustre/event

// --- TYPES ---

pub type TodoItem {
  TodoItem(id: Int, text: String, completed: Bool)
}

pub type Filter {
  All
  Active
  Completed
}

pub type Model {
  Model(
    items: List(TodoItem),
    input_value: String,
    filter: Filter,
    next_id: Int,
  )
}

pub type Msg {
  UpdateInput(String)
  AddTodo
  ToggleTodo(Int)
  DeleteTodo(Int)
  SetFilter(Filter)
  ClearCompleted
}

// --- INIT ---

fn init(_flags) -> Model {
  Model(items: [], input_value: "", filter: All, next_id: 1)
}

// --- UPDATE ---

fn update(model: Model, msg: Msg) -> Model {
  case msg {
    UpdateInput(value) -> Model(..model, input_value: value)

    AddTodo -> {
      let trimmed = string.trim(model.input_value)
      case trimmed {
        "" -> model
        _ -> {
          let new_item = TodoItem(id: model.next_id, text: trimmed, completed: False)
          Model(
            ..model,
            items: list.append(model.items, [new_item]),
            input_value: "",
            next_id: model.next_id + 1,
          )
        }
      }
    }

    ToggleTodo(id) -> {
      let items =
        list.map(model.items, fn(item) {
          case item.id == id {
            True -> TodoItem(..item, completed: !item.completed)
            False -> item
          }
        })
      Model(..model, items: items)
    }

    DeleteTodo(id) -> {
      let items = list.filter(model.items, fn(item) { item.id != id })
      Model(..model, items: items)
    }

    SetFilter(filter) -> Model(..model, filter: filter)

    ClearCompleted -> {
      let items = list.filter(model.items, fn(item) { !item.completed })
      Model(..model, items: items)
    }
  }
}

// --- VIEW ---

fn view(model: Model) -> Element(Msg) {
  let filtered_items = filter_items(model.items, model.filter)
  let active_count =
    list.filter(model.items, fn(item) { !item.completed })
    |> list.length

  div([class("todo-app")], [
    h1([], [text("Gleam To-Do List")]),
    view_input(model.input_value),
    view_todo_list(filtered_items),
    case model.items != [] {
      True -> view_footer(active_count, model.filter)
      False -> element.none()
    },
  ])
}

fn view_input(value: String) -> Element(Msg) {
  div([class("input-section")], [
    input([
      class("todo-input"),
      attribute.type_("text"),
      attribute.placeholder("What needs to be done?"),
      attribute.value(value),
      event.on_input(UpdateInput),
    ]),
    button([class("add-button"), event.on_click(AddTodo)], [text("Add")]),
  ])
}

fn view_todo_list(items: List(TodoItem)) -> Element(Msg) {
  ul(
    [class("todo-list")],
    list.map(items, view_todo_item),
  )
}

fn view_todo_item(item: TodoItem) -> Element(Msg) {
  let item_class = case item.completed {
    True -> "todo-item completed"
    False -> "todo-item"
  }

  li([class(item_class)], [
    input([
      class("todo-checkbox"),
      attribute.type_("checkbox"),
      attribute.checked(item.completed),
      event.on_check(fn(_) { ToggleTodo(item.id) }),
    ]),
    span([class("todo-text")], [text(item.text)]),
    button([class("delete-button"), event.on_click(DeleteTodo(item.id))], [
      text("×"),
    ]),
  ])
}

fn view_footer(active_count: Int, current_filter: Filter) -> Element(Msg) {
  let count_text = case active_count {
    1 -> "1 item left"
    n -> int.to_string(n) <> " items left"
  }

  div([class("todo-footer")], [
    span([class("todo-count")], [text(count_text)]),
    div([class("filter-buttons")], [
      view_filter_button("All", All, current_filter),
      view_filter_button("Active", Active, current_filter),
      view_filter_button("Completed", Completed, current_filter),
    ]),
    button([class("clear-completed"), event.on_click(ClearCompleted)], [
      text("Clear completed"),
    ]),
  ])
}

fn view_filter_button(
  label: String,
  filter: Filter,
  current: Filter,
) -> Element(Msg) {
  let btn_class = case filter == current {
    True -> "active"
    False -> ""
  }
  button([class(btn_class), event.on_click(SetFilter(filter))], [text(label)])
}

// --- HELPERS ---

fn filter_items(items: List(TodoItem), filter: Filter) -> List(TodoItem) {
  case filter {
    All -> items
    Active -> list.filter(items, fn(item) { !item.completed })
    Completed -> list.filter(items, fn(item) { item.completed })
  }
}

// --- MAIN ---

pub fn main() {
  let app = lustre.simple(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)
  Nil
}
