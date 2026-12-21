import Std
/-! Pair rotations for an odd number of seats.
Use the spare seat for a bye or a fixed extra participant. -/
namespace FixtureMirror

/-- Opponent in a reflection round, using the round key as a modular sum. -/
def opponent (size key seat : Nat) : Nat :=
  (key + size - seat) % size

/-- The unique round key for a pair of seats. -/
def roundKey (size a b : Nat) := (a + b) % size

/-- A valid seat always maps inside the ring. -/
theorem inside {n : Nat} (hn : 0 < n) (k a : Nat) : opponent n k a < n :=
  Nat.mod_lt _ hn

/-- Reversing the order of the pair gives the same round. -/
theorem symmetric (n a b : Nat) : roundKey n a b = roundKey n b a := by
  unfold roundKey
  rw [Nat.add_comm a b]

/-- Every pair is scheduled in the round computed by roundKey. -/
theorem meets {n a b : Nat} (ha : a < n) (hb : b < n) :
    opponent n (roundKey n a b) a = b := by
  unfold opponent roundKey
  by_cases h : a + b < n
  · rw [Nat.mod_eq_of_lt h, show a + b + n - a = b + n by omega,
        Nat.add_mod_right, Nat.mod_eq_of_lt hb]
  · have eq : a + b = (a + b - n) + n := by omega
    have r : (a + b) % n = a + b - n := by
      conv => lhs; rw [eq, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
    rw [r, show a + b - n + n - a = b by omega, Nat.mod_eq_of_lt hb]

/-- Recovering the key rules out a second meeting in a different round. -/
theorem uniqueKey {n k a : Nat} (ha : a < n) (hk : k < n) :
    roundKey n a (opponent n k a) = k := by
  unfold roundKey opponent
  rw [Nat.add_mod_mod, show a + (k + n - a) = k + n by omega,
      Nat.add_mod_right, Nat.mod_eq_of_lt hk]

/-- List the pairs once. Self matches become a bye or meet the extra seat. -/
def fixtures (size key : Nat) (extra : Bool := false) : List (Nat × Nat) :=
  (List.range size).filterMap fun a =>
    let b := opponent size key a
    if a < b then some (a,b)
    else if extra && a == b then some (a,size) else none

#guard fixtures 5 0 == [(1,4),(2,3)]
#guard fixtures 5 0 true == [(0,5),(1,4),(2,3)]
#guard roundKey 5 3 4 == 2
#guard fixtures 1 0 == []
end FixtureMirror
