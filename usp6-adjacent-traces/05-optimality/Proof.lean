import Bridge

open Lean.Grind Std Recovery
namespace Findings
attribute [local instance] Semiring.natCast

/-- Finite bounds underlying the squeeze in the paper. The lower bound
    allows signed weights. The witness uses unnormalized integer weights. -/
theorem optimalityBounds {R : Type} [CommRing R] [LE R] [LT R]
    [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
    (w : Nat → R) (N : Nat) (n : Int) (hN : 5 ≤ N) (hn : 9 ≤ n)
    (support : ∀ i ≥ N, w i = 0) (unit : sum w N = 1) :
    840 ≤ (((N+5:Nat):R)^3 - ((N+5:Nat):R)) * risk w N ∧
    ∃ v : Nat → Int, (∀ i ≥ N, v i = 0) ∧
      6 * sum v N = (N:Int)*(N+1)*(N+2) ∧
      (N:Int)^3 * variance v N n 1 (N+5) ≤ 840 * (sum v N)^2 := by
  refine ⟨sharpLower w N support unit, pad N (parabola N), ?_,
    weightSum N, finiteUpper N n hn hN⟩
  intro i hi
  simp [pad, Nat.not_lt.mpr hi]

#print axioms optimalityBounds
end Findings
