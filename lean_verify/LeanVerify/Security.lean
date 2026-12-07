import LeanVerify.Invariants
namespace LeanVerify
theorem nigeria_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : nigeria_sovereign_aiExecute st n c sig = none := by
  simp [nigeria_sovereign_aiExecute, hP]

theorem nigeria_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    nigeria_sovereign_aiExecute st n c false = none := by
  simp [nigeria_sovereign_aiExecute]

theorem nigeria_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : nigeria_sovereign_aiExecute st n c sig = none := by
  unfold nigeria_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
