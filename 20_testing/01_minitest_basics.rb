# frozen_string_literal: true

# Lesson 20.01 - Unit testing with Minitest
# Python twin: 01_minitest_basics.py (unittest)
# Run: ruby 20_testing/01_minitest_basics.rb          (runs the tests below)
#      ruby 20_testing/01_minitest_basics.rb -v       (verbose)

require 'minitest/autorun'

# --- Code under test ---
module Temperature
  ABSOLUTE_ZERO_C = -273.15

  module_function

  def c_to_f(celsius)
    raise ArgumentError, 'below absolute zero' if celsius < ABSOLUTE_ZERO_C

    (celsius * 9.0 / 5) + 32
  end

  def f_to_c(fahrenheit) = (fahrenheit - 32) * 5.0 / 9

  def describe(celsius)
    case celsius
    when ...0 then :freezing
    when 0...25 then :mild
    else :hot
    end
  end
end

# --- Tests: any method starting with test_ is a test ---
class TemperatureTest < Minitest::Test
  def test_boiling_point
    assert_equal 212.0, Temperature.c_to_f(100)
  end

  def test_round_trip
    assert_in_delta 37.0, Temperature.f_to_c(Temperature.c_to_f(37)), 1e-9
  end

  def test_describe
    assert_equal :freezing, Temperature.describe(-5)
    assert_equal :mild, Temperature.describe(20)
    assert_equal :hot, Temperature.describe(40)
  end

  def test_rejects_impossible_temperatures
    error = assert_raises(ArgumentError) { Temperature.c_to_f(-300) }
    assert_match(/absolute zero/, error.message)
  end

  def test_predicates
    assert_predicate 0.0, :zero?
    refute_includes %i[freezing mild], Temperature.describe(30)
  end
end
