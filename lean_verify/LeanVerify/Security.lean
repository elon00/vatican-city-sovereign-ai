import LeanVerify.Invariants
namespace LeanVerify
theorem vatican_city_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : vatican_city_sovereign_aiExecute st n c sig = none := by
  simp [vatican_city_sovereign_aiExecute, hP]

theorem vatican_city_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    vatican_city_sovereign_aiExecute st n c false = none := by
  simp [vatican_city_sovereign_aiExecute]

theorem vatican_city_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : vatican_city_sovereign_aiExecute st n c sig = none := by
  unfold vatican_city_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
