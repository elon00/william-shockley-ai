import LeanVerify.Invariants
namespace LeanVerify
theorem william_shockley_ai_curve_price_nonzero (supply : Nat) :
    william_shockley_aiCurvePrice supply > 0 := by
  unfold william_shockley_aiCurvePrice william_shockley_aiInitialPrice
  omega

theorem william_shockley_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : william_shockley_aiDisburse st caller amt = none := by
  simp [william_shockley_aiDisburse, hAuth]

theorem william_shockley_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : william_shockley_aiDisburse st caller amt = none := by
  unfold william_shockley_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
