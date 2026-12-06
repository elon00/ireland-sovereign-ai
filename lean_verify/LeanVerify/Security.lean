import LeanVerify.Invariants
namespace LeanVerify
theorem ireland_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : ireland_sovereign_aiExecute st n c sig = none := by
  simp [ireland_sovereign_aiExecute, hP]

theorem ireland_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    ireland_sovereign_aiExecute st n c false = none := by
  simp [ireland_sovereign_aiExecute]

theorem ireland_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : ireland_sovereign_aiExecute st n c sig = none := by
  unfold ireland_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
