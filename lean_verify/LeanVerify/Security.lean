import LeanVerify.Invariants
namespace LeanVerify
theorem mikhail_lomonosov_ai_curve_price_nonzero (supply : Nat) :
    mikhail_lomonosov_aiCurvePrice supply > 0 := by
  unfold mikhail_lomonosov_aiCurvePrice mikhail_lomonosov_aiInitialPrice
  omega

theorem mikhail_lomonosov_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : mikhail_lomonosov_aiDisburse st caller amt = none := by
  simp [mikhail_lomonosov_aiDisburse, hAuth]

theorem mikhail_lomonosov_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : mikhail_lomonosov_aiDisburse st caller amt = none := by
  unfold mikhail_lomonosov_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
