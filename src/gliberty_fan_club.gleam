import gleam/int
import lustre
import lustre/effect.{type Effect}
import lustre/element.{text, type Element}
import lustre/element/html.{div, button, p, h1}
import lustre/event.{on_click}

type Model {
  Model(
  count: Int,
  )
}


pub fn main() {
  let app = lustre.application(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)

  Nil
}

fn init(_flags) -> #(Model, Effect(msg)) {
  #(Model(count: 0), effect.none())
}

type Msg {
  Incr
  Decr
}

fn update(model: Model, msg: Msg) -> #(Model, Effect(msg)){

  let count = model.count

  case msg {
    Incr -> #(Model(count + 1), effect.none())
    Decr -> #(Model(count - 1), effect.none())
  }
}

fn view(model: Model) -> Element(Msg) {
  let count = int.to_string(model.count)
  div([], [
  h1([],[html.text("Welcome to the Gliberty fan club page!")]),
  p([],[html.text("You are fan number: " <> count)]),
  button([on_click(Incr)], [text(" + ")]),
  p([], [text(count)]),
  button([on_click(Decr)], [text(" - ")]),
])
}
