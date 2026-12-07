import LeanVerify.Invariants
namespace LeanVerify
theorem albania_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : albania_sovereign_aiExecute st n c sig = none := by
  simp [albania_sovereign_aiExecute, hP]

theorem albania_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    albania_sovereign_aiExecute st n c false = none := by
  simp [albania_sovereign_aiExecute]

theorem albania_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : albania_sovereign_aiExecute st n c sig = none := by
  unfold albania_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
