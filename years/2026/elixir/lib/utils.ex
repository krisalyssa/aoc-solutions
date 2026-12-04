defmodule Utils do
  @moduledoc """
  Utility functions.
  Copied from 2024/elixir/lib/aoc.ex. It should be moved to a common location.
  """
  require Integer

  alias MatrixReloaded.Matrix

  @doc """
  Split something in half, if it makes sense to be able to split it.

  ## Examples

      iex> Utils.bisect("ABCDEF")
      {"ABC", "DEF"}

      iex> Utils.bisect("ABCDE")
      {"AB", "C", "DE"}

      iex> Utils.bisect("")
      {"", ""}

      iex> Utils.bisect([1, 2, 3, 4, 5, 6])
      {[1, 2, 3], [4, 5, 6]}

      iex> Utils.bisect([1, 2, 3, 4, 5])
      {[1, 2], [3], [4, 5]}

      iex> Utils.bisect([])
      {[], []}
  """
  def bisect(str) when is_binary(str) do
    len = String.length(str)
    {left, right} = String.split_at(str, Integer.floor_div(len, 2))

    if Integer.is_even(len) do
      {left, right}
    else
      {left, String.first(right), String.slice(right, 1..-1//1)}
    end
  end

  def bisect(list) when is_list(list) do
    len = Enum.count(list)
    half_len = Integer.floor_div(len, 2)

    if Integer.is_even(len) do
      {Enum.take(list, half_len), Enum.drop(list, half_len)}
    else
      {Enum.take(list, half_len), [Enum.at(list, half_len)], Enum.drop(list, half_len + 1)}
    end
  end

  @doc """
  Create a matrix from an array of Strings.

  The MatrixReloaded module only stores numbers, but characters can be stored as numbers.
  """
  @spec load_grid([String.t()]) :: Matrix.t()
  def load_grid(data), do: load_grid(data, &load_row/1)

  @spec load_grid([String.t()], (String.t() -> Matrix.t())) :: Matrix.t()
  def load_grid(data, load_row) do
    cols = data |> List.first() |> String.length()

    {:ok, first_row} = Matrix.new({1, cols})

    {:ok, grid} =
      data
      |> Enum.map(&load_row.(&1))
      |> Enum.reduce(first_row, fn r, acc ->
        {:ok, new_acc} = Matrix.concat_col(acc, r)
        new_acc
      end)
      |> Matrix.drop_row(0)

    grid
  end

  @doc """
  Create a 1xN matrix from a String.

  The MatrixReloaded module only stores numbers, but characters can be stored as numbers.
  """
  @spec load_row(String.t()) :: Matrix.t()
  def load_row(str) do
    {:ok, row} = Matrix.new({1, String.length(str)})

    str
    |> String.graphemes()
    |> Enum.with_index()
    |> Enum.reduce(row, fn {c, index}, acc ->
      value = c |> String.to_charlist() |> List.first()
      {:ok, new_acc} = Matrix.update_element(acc, value, {0, index})
      new_acc
    end)
  end

  @doc ~S"""
  Get the number of columns in a matrix.

  ## Examples

      iex> Utils.ncols(MatrixReloaded.Matrix.new({3, 4}))
      4

      iex> Utils.ncols(MatrixReloaded.Matrix.new({5, 2}))
      2
  """
  @spec ncols(Matrix.t()) :: integer()
  def ncols(matrix) do
    case Matrix.size(matrix) do
      {_rows, cols} -> cols
      _ -> 0
    end
  end

  @doc ~S"""
  Get the number of rows in a matrix.

  ## Examples

      iex> Utils.nrows(MatrixReloaded.Matrix.new({3, 4}))
      3

      iex> Utils.nrows(MatrixReloaded.Matrix.new({5, 2}))
      5
  """
  @spec nrows(Matrix.t()) :: integer()
  def nrows(matrix) do
    case Matrix.size(matrix) do
      {rows, _cols} -> rows
      _ -> 0
    end
  end

  @doc ~S"""
  Print the solution for a day, in JSON format.

  ## Examples

      iex> Utils.print(1, 234, 567)
      {
        "day_01": [
          234,
          567
        ]
      }
  """
  @spec print(number() | String.t(), number() | String.t(), number() | String.t()) :: String.t()
  def print(day, s1, s2) do
    """
    {
      "day_#{day_str(day)}": [
        #{s1},
        #{s2}
      ]
    }
    """
  end

  @doc ~S"""
  Convert a matrix to a list of lists.
  """
  @spec grid_to_list(Matrix.t()) :: [[any()]]
  def grid_to_list(matrix) do
    Enum.map(0..(Utils.nrows(matrix) - 1), fn row ->
      Enum.map(0..(Utils.ncols(matrix) - 1), fn col ->
        {:ok, value} = Matrix.get_element(matrix, {row, col})
        {row, col, value}
      end)
    end)
  end

  defp day_str(d) when is_binary(d), do: d
  defp day_str(d), do: String.pad_leading("#{d}", 2, "0")
end
