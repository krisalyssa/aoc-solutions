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
    points_set = MapSet.new(points)

    points
    |> SComb.combinations(2)
    |> Stream.filter(fn [{row1, col1}, {row2, col2}] -> diagonal?({row1, col1}, {row2, col2}) end)
    |> Stream.filter(fn [{row1, col1}, {row2, col2}] -> square?(points_set, {row1, col1}, {row2, col2}) end)
    |> Enum.count()
  end

  @spec part_2(Enumerable.t()) :: integer()
  def part_2(data) do
    data
    |> Enum.count()
  end

  @doc ~S"""
  Load a list of points from a grid represented as a list of strings.
  Each point is represented as a tuple {row, col} where row and col are the
  coordinates of the point in the grid. The grid is represented as a list of
  strings, where each string represents a row in the grid. The character '#' is
  used to represent a point, and the character '.' is used to represent an empty space.
  """
  @spec load_points(Enumerable.t()) :: list({integer(), integer()})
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

      iex> AoC.Day03.diagonal?({1, 2}, {3, 4})
      true

      iex> AoC.Day03.diagonal?({1, 2}, {2, 3})
      true

      iex> AoC.Day03.diagonal?({1, 2}, {3, 5})
      false

      iex> AoC.Day03.diagonal?({0, 0}, {4, 4})
      true

      iex> AoC.Day03.diagonal?({0, 4}, {4, 0})
      false
  """
  @spec diagonal?({integer(), integer()}, {integer(), integer()}) :: boolean()
  def diagonal?({row1, col1}, {row2, col2}) when row1 >= row2 or col1 >= col2 do
    false
  end

  def diagonal?({row1, col1}, {row2, col2}) do
    row_diff = abs(row1 - row2)
    col_diff = abs(col1 - col2)
    row_diff == col_diff
  end

  def square?(points, {row1, col1}, {row2, col2}) do
    points_set = MapSet.new(points)
    MapSet.member?(points_set, {row1, col2}) && MapSet.member?(points_set, {row2, col1})
  end
end
