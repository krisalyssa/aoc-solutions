defmodule AoC.Day03 do
  @moduledoc false

  alias MatrixReloaded.Matrix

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
    grid =
      data
      |> Enum.map(&String.trim/1)
      |> Enum.to_list()
      |> Utils.load_grid()

    # |> tap(fn e -> IO.puts(inspect(e)) end)
    # |> Enum.count()

    Enum.reduce(0..(Utils.ncols(grid) - 2), 0, fn col, acc ->
      Enum.reduce(0..(Utils.nrows(grid) - 2), acc, fn row, acc ->
        Enum.reduce(1..(min(Utils.nrows(grid) - row, Utils.ncols(grid) - col) - 1), acc, fn side,
                                                                                            acc ->
          if square?(grid, {row, col}, side) do
            acc + 1
          else
            acc
          end
        end)
      end)
    end)
  end

  @spec part_2(Enumerable.t()) :: integer()
  def part_2(data) do
    data
    |> Enum.count()
  end

  @spec square?(Matrix.t(), {integer, integer}, integer) :: boolean()
  def square?(matrix, {row, col}, side) do
    cond do
      side <= 0 ->
        # IO.puts("Side must be greater than 0")
        false

      row < 0 or col < 0 ->
        # IO.puts("Row and column must be greater than or equal to 0")
        false

      row + side >= Utils.nrows(matrix) or col + side >= Utils.ncols(matrix) ->
        # IO.puts("Square exceeds matrix bounds")
        false

      four_corners(matrix, {row, col}, side) == [
        {:ok, ?#},
        {:ok, ?#},
        {:ok, ?#},
        {:ok, ?#}
      ] ->
        true

      true ->
        # IO.puts("cond fallthrough")
        false
    end
  end

  @spec four_corners(Matrix.t(), {integer, integer}, integer) ::
          list({:ok, integer} | {:error, any})
  def four_corners(matrix, {row, col}, side) do
    [
      Matrix.get_element(matrix, {col, row}),
      Matrix.get_element(matrix, {col + side, row}),
      Matrix.get_element(matrix, {col, row + side}),
      Matrix.get_element(matrix, {col + side, row + side})
    ]
  end
end
