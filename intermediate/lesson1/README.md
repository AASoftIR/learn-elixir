# Lesson 1: Pattern Matching

Pattern matching is Elixir's superpower. The = operator matches patterns, not assigns.

## Basics

x = 1  # Assign
1 = x  # Match, ok
2 = x  # MatchError

## Destructuring

- Lists: [head | tail] = [1,2,3]  # head=1, tail=[2,3]
- Tuples: {status, msg} = {:ok, "Hi"}
- Maps: %{name: n} = %{name: "Alice"}

## Pins

^x to match existing value.

Fun fact: Pattern matching is like unpacking a gift – you get exactly what you expect, or it doesn't open!
