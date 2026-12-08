import argv
import envoy
import gleam/result
import gleam/io

pub fn main() -> Nil {
    case argv.load().arguments {
        ["get", name] -> get(name)
        _ -> io.println("Usage: getuser get <name>")
    }
}

fn get(name: String) -> Nil {
    let value = envoy.get(name) |> result.unwrap("")
    io.println(format_pair(name, value))
}

fn format_pair(name: String, value: String) -> String {
    name <> "=" <> value
}