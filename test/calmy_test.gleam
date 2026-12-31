import config
import gleam/list
import gleam/string
import gleeunit
import mug
import sysinfo

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn mug_dimensions_test() {
  let entries_length =
    config.entries(sysinfo.motd(config.quotes)) |> list.length()
  let lines = mug.build_mug("    #:#  ", "    :*   ", entries_length)
  assert list.length(lines) == entries_length
  assert list.all(lines, fn(line) { string.length(line) == 9 })
}

pub fn steam_row_length_test() {
  let row = mug.new_steam_row()
  assert string.length(row) == 9
}

pub fn new_year_dates_test() {
  assert config.quotes_for(1, 1) == config.new_year_quotes
  assert config.quotes_for(1, 2) == config.new_year_quotes
  assert config.quotes_for(1, 3) == config.quotes
  assert config.quotes_for(12, 31) == config.quotes
  assert config.quotes_for(2, 1) == config.quotes
}
