# Lesson 5: Control Structures

Elixir uses expressions for control, not statements. Everything returns a value.

## If/Unless

if condition do ... else ... end

unless is like if not.

## Cond

Like if-else chain: cond do true -> ... end

## Case

Pattern matching on value: case value do pattern -> ... end

Fun fact: In Elixir, 'if' is actually a macro! It's not built-in, but defined in Kernel module. Mind blown?
