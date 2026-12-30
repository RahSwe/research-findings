import Stability

namespace Findings
/-- In the signed-shift model, all three first moments and pair moments
    vanish. The triple moment equals the unit second moment of T(1). -/
theorem threeWay (n : Int) (hn : 9 ≤ n) :
    M [1] = 0 ∧ M [n] = 0 ∧ M [n+1] = 0 ∧
    M [n,1] = 0 ∧ M [n+1,1] = 0 ∧ M [n,n+1] = 0 ∧
    M [n,n+1,1] = M [1,1] ∧ M [1,1] = 1 := by
  obtain ⟨a,b,c,d,e,f,g⟩ := Stable.dependence n hn
  exact ⟨a,b,c,d,e,f,g.trans base.1.symm,base.1⟩

#print axioms threeWay
end Findings
