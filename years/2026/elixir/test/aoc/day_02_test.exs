defmodule AoC.Day02.Test do
  @moduledoc false

  use ExUnit.Case, async: false

  alias AoC.Day02

  # comment this out to always log to the console
  @moduletag :capture_log

  @test_data [
    %{program: ["obbvb"], distance: 16},
    %{program: ["roygbv"], distance: 11},
    %{program: ["vbgyor"], distance: 30},
    %{program: ["vvvvvv"], distance: 35}
  ]

  describe "part 1" do
    test "with sample data" do
      Enum.each(@test_data, fn %{program: program, distance: distance} ->
        assert Day02.part_1(program) == distance
      end)
    end
  end

  describe "part 2" do
    test "with sample data" do
      assert Day02.part_2(["../data/02.txt"]) == 1
    end
  end
end
