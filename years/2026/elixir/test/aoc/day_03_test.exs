defmodule AoC.Day03.Test do
  @moduledoc false

  use ExUnit.Case, async: false
  doctest AoC.Day03
  alias AoC.Day03

  # comment this out to always log to the console
  @moduletag :capture_log

  @test_data [
    {~S"""
     #...#
     .....
     .....
     .....
     #...#
     """, 1},
    {~S"""
     .#..#
     .....
     .....
     .#..#
     .....
     """, 1},
    {~S"""
     .....
     .....
     .##..
     .##..
     .....
     """, 1},
    {~S"""
     #.###
     .##.#
     ##.##
     .#.#.
     .##.#
     """, 1},
    {~S"""
     #..#
     .##.
     .##.
     #..#
     """, 2},
    {~S"""
     #...#
     .....
     ..#.#
     .....
     #.#.#
     """, 2},
    {~S"""
     #...#..
     .......
     ..#...#
     .......
     #...#..
     .......
     ..#...#
     """, 2},
    {~S"""
     .##..
     .##.#
     .....
     #.##.
     ..##.
     """, 2},
    {~S"""
     #.#.#
     .....
     #.#.#
     .....
     #.#.#
     """, 5},
    {~S"""
     #####
     #####
     #####
     #####
     #####
     """, 30}
  ]

  describe "part 1" do
    test "with sample data" do
      Enum.each(@test_data, fn {data_as_string, expected} ->
        data = String.split(data_as_string, "\n", trim: true)
        got = Day03.part_1(data)

        assert got == expected
      end)
    end
  end

  describe "part 2" do
    test "with sample data" do
      assert Day03.part_2(["../data/03.txt"]) == 1
    end
  end

  describe "square?" do
    test "with sample data" do
      Enum.each(@test_data, fn {data_as_string, expected} ->
        data = String.split(data_as_string, "\n", trim: true)
        points = Day03.load_points(data)

        got =
          points
          |> SComb.combinations(2)
          |> Enum.count(fn [{row1, col1}, {row2, col2}] ->
            Day03.square?(points, {row1, col1}, {row2, col2})
          end)

        assert got == expected
      end)
    end
  end
end
