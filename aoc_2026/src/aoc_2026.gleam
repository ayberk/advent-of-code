import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(raw_input) = simplifile.read("inputs/day1.txt")

  // Trim trailing newline and split into lines
  let lines =
    raw_input
    |> string.trim
    |> string.split("\n")

  let assert Ok(numbers) = list.try_map(lines, int.parse)
  let counts =
    list.fold(numbers, dict.new(), fn(acc, num) {
      dict.upsert(acc, num, fn(existing) {
        case existing {
          Some(count) -> count + 1
          None -> 1
        }
      })
    })

  let pairs = dict.to_list(counts)
  let sorted = list.sort(pairs, by: fn(a, b) { int.compare(b.1, a.1) })
  echo sorted |> list.take(3) |> list.map(fn(pair) { pair.0 }) |> int.product

  // Part 2
  echo sorted
    |> list.reverse
    |> list.take(3)
    |> list.map(fn(pair) { pair.0 })
    |> int.product
}
