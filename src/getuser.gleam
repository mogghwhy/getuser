import argv
import envoy
import gleam/result
import gleam/io

pub fn main() -> Nil {
  io.println("Hello from getuser!")
}

fn get(name: String) -> Nil {
    let value = envoy.get(name) |> result.unwrap("")
    io.println(format_pair(name, value))
}

fn format_pair(name: String, value: String) -> String {
    name <> "=" <> value
}