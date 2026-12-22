defmodule Aoc.Y2021.D6 do
  def parse(input) do
    input
    |> String.split(",", trim: true)
    |> Enum.map(&String.to_integer/1)
  end

  def part1(input) do
    input
    |> model(80)
    |> Enum.count()
  end

  defp model(input, 0), do: input

  defp model(input, gen) do
    new = List.duplicate(8, Enum.count(input, &(&1 == 0)))

    (Enum.map(input, &decr/1) ++ new)
    |> model(gen - 1)
  end

  defp decr(0), do: 6
  defp decr(x), do: x - 1

  def part2(_) do
    nil
  end
end
