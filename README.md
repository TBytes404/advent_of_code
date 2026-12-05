# Advent of Code in Elixir

Solutions are organized by year and day. `Aoc` provides IEx helpers to fetch input, run a solution, compare answers, and save known results.

## Run a solution from IEx

```sh
iex -S mix
```

```elixir
Aoc.setup!(2023, 1) # creates lib/2023/1.ex and sets the current year/day
Aoc.run!()          # runs both parts and returns their answers
Aoc.test!()         # compares the answers with result/2023/1.txt
Aoc.lock!()         # asks for confirmation, then saves the current answers
```

A solution module implements `parse/1`, `part1/1`, and `part2/1`. `run!/2` loads `Aoc.Y<year>.D<day>`, parses the input, and runs both parts. You can also pass the year and day directly, e.g. `Aoc.run!(2023, 1)`.

Inputs are stored in `input/<year>/<day>.txt`; missing inputs are fetched from Advent of Code and cached. Set your Advent of Code session cookie before fetching, either in the shell with `AOC_SESSION_COOKIE` or in IEx with `Aoc.session_cookie!("your-cookie")`. Keep this cookie private.

## Check the solutions

Run the test suite with:

```sh
mix test
```

`test/aoc_test.exs` runs every solution file found for its configured year (currently `2015`) and compares both answers with the saved values in `result/<year>/<day>.txt`. Change the `year` in that test to check another year.

## Layout

- `lib/<year>/<day>.ex` — daily solutions
- `lib/aoc.ex` — input, run, compare, and result-saving helpers
- `input/<year>/<day>.txt` — cached puzzle inputs
- `result/<year>/<day>.txt` — saved answers for both parts
- `test/aoc_test.exs` — run and verify all solutions for the configured year
