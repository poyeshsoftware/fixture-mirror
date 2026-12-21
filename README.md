# FixtureMirror for Lean 4

Look up one scheduled opponent without building a complete tournament table.
For n rotating seats, assign pair (a,b) to round (a+b) modulo n. In a given
round subtract the seat from the round key modulo n to get its opponent.
The functions and proofs use Lean's standard library only.

## Build

Run lake build in the checkout with Lean 4.37.1. The build checks the
theorems and evaluates example guards. In another Lake project add this
dependency to lakefile.toml and run lake update:

~~~toml
[[require]]
name = "FixtureMirror"
git = "https://github.com/poyeshsoftware/fixture-mirror.git"
rev = "v0.1.0"
~~~

## Three lookups

~~~lean
import FixtureMirror
open FixtureMirror
#eval fixtures 5 0        -- [(1,4),(2,3)]
#eval fixtures 5 0 true   -- [(0,5),(1,4),(2,3)]
#eval roundKey 5 3 4      -- 2
#eval opponent 5 2 3      -- 4
~~~

For five [chess](https://boardgammon.com/chess/) players, rotate seats
0 through 4 and let the self-paired player rest. For a six-player
[backgammon](https://boardgammon.com/) event, keep the same ring and
seat player 5 permanently outside it. Each round the player otherwise
resting meets that extra player. Both sites are maintained by Poyesh Software.

## What the proof covers

For positive ring size and in-range seats, inside proves the result stays
in the ring. symmetric shows the order of the pair does not affect its key.
meets reconstructs the second seat from the first and the key. uniqueKey
recovers a valid key from the generated opponent. Thus two rotating seats
cannot be assigned a second distinct key.

The proof concerns the arithmetic core. The rendering of the extra seat
is covered by executable examples only. Use an odd positive ring: an even
ring can have two fixed points in one round, which would double-book the
extra participant. Round keys run from 0 to n−1. For an even field use
n = field size minus one. Fixture order does not assign colors or starting
rights. No venue, absence or fairness constraints are modeled.

MIT licensed. The source includes examples requiring no network access.
