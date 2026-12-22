defmodule Aoc.Y2021.D6 do
  @old_fish 6
  @new_fish 8

  def parse(input) do
    input
    |> String.split(",")
    |> Enum.frequencies_by(&String.to_integer/1)
  end

  def part1(input) do
    count_fish(input, 80)
  end

  def part2(input) do
    count_fish(input, 256)
  end

  defp simulate(input, 0), do: input

  defp simulate(input, gen) do
    {spawning, rest} = Map.pop(input, 0, 0)

    rest
    |> Map.new(fn {k, v} -> {k - 1, v} end)
    |> Map.update(@old_fish, spawning, &(&1 + spawning))
    |> Map.put(@new_fish, spawning)
    |> simulate(gen - 1)
  end

  defp count_fish(input, days) do
    input
    |> simulate(days)
    |> Map.values()
    |> Enum.sum()
  end
end
