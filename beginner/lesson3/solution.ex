defmodule Calculator do
  def area(length, width) do
    length * width
  end

  def describe_area(l, w) do
    a = area(l, w)
    if a > 0 do
      "Area is #{a}"
    else
      "Invalid dimensions"
    end
  end
end

triple = fn n -> n * 3 end

IO.puts Calculator.area(5, 10)  # 50
IO.puts triple.(4)  # 12
IO.puts Calculator.describe_area(3, 7)  # Area is 21
