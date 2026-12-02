defmodule AoC.Day01.Test do
  @moduledoc false

  use ExUnit.Case, async: false

  alias AoC.Day01

  # comment this out to always log to the console
  @moduletag :capture_log

  @test_data ~w(57 57 55 57 76 78 57 45 43 78 43 76 43 78 57 45 57 76 43 43 76)

  describe "part 1" do
    test "with sample data" do
      assert Day01.part_1(@test_data) == 186_276
    end
  end

  describe "part 2" do
    test "with sample data" do
      assert Day01.part_2(@test_data) == 193_050
    end
  end
end
