defmodule AoC.Day02 do
  @moduledoc false

  # The trick to the solution for part 2 is tosort the colors so that for any element,
  # the successive element has the greatest distance from it. I could have processed
  # the colors according to distances in @distances, but for only six values it was
  # easier to do it by eye.
  @by_furthest %{
    :r => 1,
    :v => 2,
    :b => 3,
    :g => 4,
    :y => 5,
    :o => 6
  }

  # keys are tuples of the form {current_color, next_color}
  # values are the distances between the two colors
  @distances %{
    {:r, :r} => 6,
    {:r, :o} => 1,
    {:r, :y} => 2,
    {:r, :g} => 3,
    {:r, :b} => 4,
    {:r, :v} => 5,
    {:o, :r} => 5,
    {:o, :o} => 6,
    {:o, :y} => 1,
    {:o, :g} => 2,
    {:o, :b} => 3,
    {:o, :v} => 4,
    {:y, :r} => 4,
    {:y, :o} => 5,
    {:y, :y} => 6,
    {:y, :g} => 1,
    {:y, :b} => 2,
    {:y, :v} => 3,
    {:g, :r} => 3,
    {:g, :o} => 4,
    {:g, :y} => 5,
    {:g, :g} => 6,
    {:g, :b} => 1,
    {:g, :v} => 2,
    {:b, :r} => 2,
    {:b, :o} => 3,
    {:b, :y} => 4,
    {:b, :g} => 5,
    {:b, :b} => 6,
    {:b, :v} => 1,
    {:v, :r} => 1,
    {:v, :o} => 2,
    {:v, :y} => 3,
    {:v, :g} => 4,
    {:v, :b} => 5,
    {:v, :v} => 6
  }

  @spec run() :: :ok
  def run,
    do:
      IO.puts(
        AoC.print(
          2,
          AoC.Day02.run_part_1("../data/02.txt"),
          AoC.Day02.run_part_2("../data/02.txt")
        )
      )

  @spec run_part_1(String.t()) :: number()
  def run_part_1(filename) do
    filename
    |> File.stream!()
    |> Enum.take(1)
    |> part_1()
  end

  @spec run_part_2(String.t()) :: number()
  def run_part_2(filename) do
    filename
    |> File.stream!()
    |> Enum.take(1)
    |> part_2()
  end

  @spec part_1(Enumerable.t()) :: integer()
  def part_1(data) do
    data
    |> List.first()
    |> String.trim()
    |> String.split("", trim: true)
    |> Enum.map(&String.to_atom/1)
    |> Enum.reduce({:r, 0}, fn color, {prev_color, total_distance} ->
      distance = Map.get(@distances, {prev_color, color})
      {color, total_distance + distance}
    end)
    |> elem(1)
  end

  @spec part_2(Enumerable.t()) :: integer()
  def part_2(data) do
    data
    |> List.first()
    |> String.trim()
    |> String.split("", trim: true)
    |> Enum.map(&String.to_atom/1)
    |> Enum.sort_by(&Map.get(@by_furthest, &1), :asc)
    |> Enum.reduce({:r, 0}, fn color, {prev_color, total_distance} ->
      distance = Map.get(@distances, {prev_color, color})
      {color, total_distance + distance}
    end)
    |> elem(1)
  end
end
