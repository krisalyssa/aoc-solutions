defmodule AoC.Day03.Test do
  @moduledoc false

  use ExUnit.Case, async: false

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
     """, 30},
  ]

  describe "part 1" do
    test "with sample data" do
      Enum.each(@test_data, fn {data_as_string, expected} ->
        data = String.split(data_as_string, "\n", trim: true)
        got = Day03.part_1(data)

        assert got == expected,
               "Failed for data:\n#{data_as_string}: expected #{expected}, got #{got}"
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
      matrix =
        Utils.load_grid([
          "#...#",
          ".....",
          ".....",
          ".....",
          "#...#"
        ])

      assert Day03.square?(matrix, {0, 0}, 4) == true
      assert Day03.square?(matrix, {1, 1}, 3) == false
      assert Day03.square?(matrix, {0, 0}, 5) == false
      assert Day03.square?(matrix, {0, 0}, -1) == false
      assert Day03.square?(matrix, {0, 0}, 0) == false
      assert Day03.square?(matrix, {-1, 0}, 1) == false
      assert Day03.square?(matrix, {0, -1}, 1) == false
    end
  end

  describe "four_corners" do
    test "with sample data" do
      matrix =
        Utils.load_grid([
          "#...#",
          ".....",
          ".....",
          ".....",
          "#...#"
        ])

      assert Day03.four_corners(matrix, {0, 0}, 4) == [
               {:ok, ?#},
               {:ok, ?#},
               {:ok, ?#},
               {:ok, ?#}
             ]

      assert Day03.four_corners(matrix, {1, 1}, 3) == [
               {:ok, ?.},
               {:ok, ?.},
               {:ok, ?.},
               {:ok, ?#}
             ]
    end
  end
end
