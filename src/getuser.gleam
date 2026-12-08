import argv
import envoy
import gleam/result
import gleam/io

pub fn main() -> Nil {
  io.println("Hello from getuser!")
}

fn format_pair(name: String, value: String) -> String {
    name <> "=" <> value
}