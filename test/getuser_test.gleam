import getuser/internal
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn format_pair_test() {
  let greeting = internal.format_pair("hello", "world")
  assert greeting == "hello=world"
}

pub fn format_pair_another_test() {
  let greeting = internal.format_pair("holla", "mundo")
  assert greeting == "holla=mundo"
}

pub fn format_pair_another2_test() {
  let greeting = internal.format_pair("hallo", "verden")
  assert greeting == "hallo=verden"
}

pub fn format_pair_another3_test() {
  let greeting = internal.format_pair("привет", "мир")
  assert greeting == "привет=мир"
}
