# Lesson 1: Supervisors

Supervisors manage child processes, restart them if they crash.

## Strategies

- :one_for_one: Restart only crashed child.
- :one_for_all: Restart all if one crashes.
- :rest_for_one: Restart crashed and after.

## Starting

Supervisor.start_link(children, strategy: ...)

Fun fact: Supervisors are like parents – they watch over their kids and bring them back if they fall!
