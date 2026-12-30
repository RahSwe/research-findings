import Bridge

open Recovery
namespace Findings
/-- All risks have the common denominator N². Compare their numerators. -/
theorem strideOrder (N : Nat) (n s : Int) (hN : 5 ≤ N) (hn : 9 ≤ n) (hs : 6 ≤ s) :
    let v := fun d => variance (pad N (fun _ => 1)) N n d (N+5)
    v 1 = 48 ∧ v 2 = 20*(N:Int)+10 ∧ v s = 26*(N:Int) ∧
    v 1 < v 2 ∧ v 2 < v s := by
  obtain ⟨a,b,c⟩ := threeStrides N n s hn hs
  refine ⟨a hN, b (by omega), c, ?_⟩
  dsimp only
  rw [a hN, b (by omega), c]
  omega

#print axioms strideOrder
end Findings
