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
    |> Stream.filter(fn [{row1, col1}, {row2, col2}] ->
      square?(points_set, {row1, col1}, {row2, col2})
    end)
    |> Enum.count()
  end

  @spec part_2(Enumerable.t()) :: integer()
  def part_2(data) do
    points = load_points(data)
    points_set = MapSet.new(points)

    count =
      points
      |> SComb.combinations(2)
      # |> Stream.filter(fn [{row1, col1}, {row2, col2}] -> diagonal?({row1, col1}, {row2, col2}) end)
      |> Stream.filter(fn [{row1, col1}, {row2, col2}] ->
        rotated_square?(points_set, {row1, col1}, {row2, col2})
      end)
      |> Enum.count()

    # because each square is counted twice, for the first two pairs clockwise around the square
    div(count, 2)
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

  @doc ~S"""
  Check if two coordinates form a square with the other two corners in a grid.
  """
  @spec square?(MapSet.t(), {integer(), integer()}, {integer(), integer()}) :: boolean()
  def square?(points_set, {row1, col1}, {row2, col2}) do
    MapSet.member?(points_set, {row1, col2}) && MapSet.member?(points_set, {row2, col1})
  end

  def rotated_square?(points_set, {row1, col1}, {row2, col2}) do
    # given A = {row1, col1} and B = {row2, col2}
    # given A = {0, 0} and B = {4, 0}

    # treat AB as a side of length d with ∆row = row2 - row1 and ∆col = col2 - col1
    d_row = row2 - row1
    d_col = col2 - col1
    # d_row = 4
    # d_col = 0

    # compute perpendicular offsets:
    #   rotate {∆row, ∆col} 90 degrees clockwise to get {-∆col, ∆row}
    #   {0, 4}
    #   rotate {∆row, ∆col} 90 degrees counterclockwise to get {∆col, -∆row}
    #   {0, -4}

    # check both possible squares:
    #   C1 = {row1 - ∆col, col1 + ∆row} and D1 = {row2 - ∆col, col2 + ∆row}
    #   C1 = {0 - 0 = 0, 0 + 4 = 4} and D1 = {4 - 0 = 4, 0 + 4 = 4} -> C1 = {0, 4} and D1 = {4, 4}
    #   C2 = {row1 + ∆col, col1 - ∆row} and D2 = {row2 + ∆col, col2 - ∆row}
    #   C2 = {0 + 0 = 0, 0 - 4 = -4} and D2 = {4 + 0 = 4, 0 - 4 = -4} -> C2 = {0, -4} and D2 = {4, -4}

    # then we can check
    #   if C1 and D1 are in the set
    #   if C2 and D2 are in the set
    # in each case, if both points are in the set, then we have a square

    MapSet.member?(points_set, {row1 - d_col, col1 + d_row}) &&
      MapSet.member?(points_set, {row2 - d_col, col2 + d_row})

    # MapSet.member?(points_set, {row1 + d_col, col1 - d_row}) && MapSet.member?(points_set, {row2 + d_col, col2 - d_row})
  end
end
