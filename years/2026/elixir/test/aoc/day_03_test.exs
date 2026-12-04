defmodule AoC.Day03.Test do
  @moduledoc false

  use ExUnit.Case, async: false
  doctest AoC.Day03
  alias AoC.Day03

  # comment this out to always log to the console
  @moduletag :capture_log

  @test_data_part_1 [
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
  @test_data_part_2 [
    {~S"""
      #...#
      .....
      .....
      .....
      #...#
     """, 1},
    {~S"""
     .#...
     ....#
     .....
     #....
     ...#.
     """, 1},
    {~S"""
     ..#..
     .....
     #...#
     .....
     ..#..
     """, 1},
    {~S"""
     ....#..
     .......
     #......
     .......
     ......#
     .......
     ..#....
     """, 1},
    {~S"""
     #..#..#
     .......
     .......
     #..#..#
     .......
     .......
     #..#..#
     """, 6},
    {~S"""
     ..#....
     ....#..
     .#....#
     ...#...
     #....#.
     ..#....
     ....#..
     """, 6},
    {~S"""
     #.###
     .##.#
     ##.##
     .#.#.
     .##.#
     """, 5},
    {~S"""
     #######
     #######
     #######
     #######
     #######
     #######
     #######
     """, 196}
  ]

  describe "part 1" do
    test "with sample data" do
      Enum.each(@test_data_part_1, fn {data_as_string, expected} ->
        data = String.split(data_as_string, "\n", trim: true)
        got = Day03.part_1(data)

        assert got == expected
      end)
    end
  end

  describe "part 2" do
    test "with sample data" do
      Enum.each(@test_data_part_2, fn {data_as_string, expected} ->
        data = String.split(data_as_string, "\n", trim: true)
        got = Day03.part_2(data)

        assert got == expected
      end)
    end
  end

  describe "diagonal?/3" do
    test "with sample data" do
      Enum.each(@test_data_part_1, fn {data_as_string, expected} ->
        data = String.split(data_as_string, "\n", trim: true)
        points = Day03.load_points(data)
        points_set = MapSet.new(points)

        got =
          points
          |> SComb.combinations(2)
          |> Stream.filter(fn [{row1, col1}, {row2, col2}] ->
            Day03.diagonal?({row1, col1}, {row2, col2})
          end)
          |> Stream.filter(fn [{row1, col1}, {row2, col2}] ->
            Day03.square?(points_set, {row1, col1}, {row2, col2})
          end)
          |> Enum.count()

        assert got == expected
      end)
    end
  end
end
