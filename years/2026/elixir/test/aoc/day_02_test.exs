defmodule AoC.Day02.Test do
  @moduledoc false

  use ExUnit.Case, async: false

  alias AoC.Day02

  # comment this out to always log to the console
  @moduletag :capture_log

  @test_data_part_1 [
    %{program: ["obbvb"], distance: 16},
    %{program: ["roygbv"], distance: 11},
    %{program: ["vbgyor"], distance: 30},
    %{program: ["vvvvvv"], distance: 35}
  ]

  @test_data_part_2 [
    %{program: ["rybryb"], distance: 32},
    %{program: ["vrvbvg"], distance: 33},
    %{program: ["groovyyoyo"], distance: 55},
    %{program: ["roygbvroygbvroygbv"], distance: 103}
  ]

  describe "part 1" do
    test "with sample data" do
      Enum.each(@test_data_part_1, fn %{program: program, distance: distance} ->
        assert Day02.part_1(program) == distance
      end)
    end
  end

  describe "part 2" do
    test "with sample data" do
      Enum.each(@test_data_part_2, fn %{program: program, distance: distance} ->
        assert Day02.part_2(program) == distance
      end)
    end
  end
end
