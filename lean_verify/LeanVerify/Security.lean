import LeanVerify.Invariants
namespace LeanVerify
theorem georgia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : georgia_sovereign_aiExecute st n c sig = none := by
  simp [georgia_sovereign_aiExecute, hP]

theorem georgia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    georgia_sovereign_aiExecute st n c false = none := by
  simp [georgia_sovereign_aiExecute]

theorem georgia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : georgia_sovereign_aiExecute st n c sig = none := by
  unfold georgia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
