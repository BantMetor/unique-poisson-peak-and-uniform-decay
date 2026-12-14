import Init

/- Discrete identities underlying the Poisson-clock formula. The variables
   j and n are the threshold and number of contacts, respectively. -/
namespace Peak

def g (j n : Nat) : Int :=
  if j ≤ n ∧ 0 < n then 1 + (j : Int) - n else 0

theorem clock_decomposition (j n : Nat) :
    g j n = (if 0 < j ∧ j ≤ n then (1 : Int) else 0)
      - ((n - max 1 j : Nat) : Int) := by
  unfold g
  split <;> split <;> omega

theorem time_increment (j n : Nat) :
    g j (n+1) - g j n =
      (if j = n+1 then (1 : Int) else 0)
      - (if j ≤ n ∧ 0 < n then (1 : Int) else 0) := by
  unfold g
  repeat' split
  all_goals omega

theorem parameter_increment (j n : Nat) :
    g (j+1) n - g j n =
      (if j < n then (1 : Int) else 0)
      - (if j = n ∧ 0 < n then (1 : Int) else 0) := by
  unfold g
  repeat' split
  all_goals omega

-- Number of unit contributions to the death term for a uniform threshold.
def deaths (k n : Nat) : Nat := if n = 0 then 0 else min (n+1) (k+1)

theorem uniform_coefficient (k n : Nat) (hn : 0 < n) :
    (if n+1 ≤ k then (1 : Int) else 0) - (deaths k n : Int) =
      if n < k then -(n : Int) else -((k : Int)+1) := by
  unfold deaths
  split <;> split <;> split <;> omega

-- In the next two statements the argument j of j/(j+1)^2 is n+1.
theorem weight_bounds (n : Nat) :
    4*(n+1) ≤ (n+2)*(n+2) ∧
    3*((n+2)*(n+2)) ≤ 12*(n+1)+n*((n+2)*(n+2)) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul, Nat.mul_assoc,
    Nat.mul_left_comm, Nat.mul_comm]
  simp only [← Nat.mul_assoc, Nat.reduceMul] at *
  omega

theorem weight_decreases (n : Nat) :
    (n+2)*((n+2)*(n+2)) < (n+1)*((n+3)*(n+3)) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul, Nat.mul_assoc,
    Nat.mul_left_comm, Nat.mul_comm]
  simp only [← Nat.mul_assoc, Nat.reduceMul] at *
  omega

-- Cleared numerators for the bounds at z=p/q. No analytic assumptions
-- on real power series or Poisson limits are encoded here.
theorem small_region (p q : Nat) (hq : 0 < q) (hu : 3*p ≤ 4*q) :
    1296*(p*q) < (135*q+14*p)*(9*q+2*p) := by
  have h := Nat.mul_le_mul_right q hu
  have hh := Nat.mul_pos hq hq
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] at h hh ⊢
  simp only [← Nat.mul_assoc, Nat.reduceMul] at *
  omega

theorem middle_region (p q : Nat) (hl : 4*q ≤ 3*p) (hu : p ≤ 2*q) :
    16*(q*q)+3*(p*p) ≤ 16*(p*q) := by
  have h := Nat.mul_le_mul_right (4*q-p) hl
  have eqn : 4*q-p+p = 4*q := by omega
  have a := congrArg (fun x => 4*q*x) eqn
  have b := congrArg (fun x => 3*p*x) eqn
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] at h a b ⊢
  simp only [← Nat.mul_assoc, Nat.reduceMul] at *
  omega

#print axioms clock_decomposition
#print axioms time_increment
#print axioms parameter_increment
#print axioms uniform_coefficient
#print axioms weight_bounds
#print axioms weight_decreases
#print axioms small_region
#print axioms middle_region

end Peak
