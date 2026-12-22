defmodule Aoc.Y2026.D1 do
  def parse(input) do
    input
    |> String.split()
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1))
  end

  def part1(input) do
    input
    |> Enum.take(-3)
    |> product()
  end

  def part2(input) do
    input
    |> Enum.take(3)
    |> product()
  end

  defp product(input) do
    input
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end
end
