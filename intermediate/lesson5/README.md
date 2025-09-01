# Lesson 5: ETS and DETS

ETS (Erlang Term Storage) for in-memory tables, DETS for disk.

## ETS

- :ets.new/2 to create
- :ets.insert/2, :ets.lookup/2
- Fast, shared across processes.

## DETS

- Similar, but persistent.
- :dets.open_file/1, etc.

Fun fact: ETS is like a super-fast dictionary that all processes can access. No more passing data around!
