defmodule AoC.Day03 do
  @moduledoc false

  @spec run() :: :ok
  def run,
    do:
      IO.puts(
        AoC.print(
          3,
          AoC.Day03.run_part_1("../data/03.txt"),
          AoC.Day03.run_part_2("../data/03.txt")
        )
      )

  @spec run_part_1(String.t()) :: number()
  def run_part_1(filename) do
    filename
    |> File.stream!()
    |> part_1()
  end

  @spec run_part_2(String.t()) :: number()
  def run_part_2(filename) do
    filename
    |> File.stream!()
    |> part_2()
  end

  @spec part_1(Enumerable.t()) :: integer()
  def part_1(data) do
    points = load_points(data)

    points
    |> SComb.combinations(2)
    |> Enum.count(fn [{row1, col1}, {row2, col2}] -> square?(points, {row1, col1}, {row2, col2}) end)
  end

  @spec part_2(Enumerable.t()) :: integer()
  def part_2(data) do
    data
    |> Enum.count()
  end

  def load_points(data) do
    data
    |> Enum.map(&String.trim/1)
    |> Enum.to_list()
    |> Utils.load_grid()
    |> Utils.grid_to_list()
    |> List.flatten()
    |> Enum.filter(fn e -> elem(e, 2) == ?# end)
    |> Enum.map(fn {row, col, _} -> {row, col} end)
  end

  @doc ~S"""
  Check if two coordinates are on the same diagonal in a grid.

  ## Examples

      iex> AoC.Day03.square?(MapSet.new([{1, 2}, {3, 4}, {1, 4}, {3, 2}]), {1, 2}, {3, 4})
      true

      iex> AoC.Day03.square?(MapSet.new([{1, 2}, {2, 3}, {1, 3}, {2, 2}]), {1, 2}, {2, 3})
      true

      iex> AoC.Day03.square?(MapSet.new([{1, 2}, {3, 5}, {1, 5}, {3, 2}]), {1, 2}, {3, 5})
      false

      iex> AoC.Day03.square?(MapSet.new([{0, 0}, {4, 4}, {0, 4}, {4, 0}]), {0, 0}, {4, 4})
      true

      iex> AoC.Day03.square?(MapSet.new([{0, 4}, {4, 0}, {0, 0}, {4, 4}]), {0, 4}, {4, 0})
      false
  """
  @spec square?(Enumerable.t(), {integer(), integer()}, {integer(), integer()}) :: boolean()
  def square?(_points, {row1, col1}, {row2, col2}) when row1 >= row2 or col1 >= col2 do
    false
  end

  def square?(points, {row1, col1}, {row2, col2}) do
    row_diff = abs(row1 - row2)
    col_diff = abs(col1 - col2)
    points_set = MapSet.new(points)
    (row_diff == col_diff) && MapSet.member?(points_set, {row1, col2}) && MapSet.member?(points_set, {row2, col1})
  end
end
