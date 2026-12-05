import LeanVerify.Invariants
namespace LeanVerify
theorem caroline_herschel_ai_curve_price_nonzero (supply : Nat) :
    caroline_herschel_aiCurvePrice supply > 0 := by
  unfold caroline_herschel_aiCurvePrice caroline_herschel_aiInitialPrice
  omega

theorem caroline_herschel_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : caroline_herschel_aiDisburse st caller amt = none := by
  simp [caroline_herschel_aiDisburse, hAuth]

theorem caroline_herschel_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : caroline_herschel_aiDisburse st caller amt = none := by
  unfold caroline_herschel_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
