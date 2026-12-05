import LeanVerify.Invariants
namespace LeanVerify
theorem chronos_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chronos_lensMint st amt val = none := by
  simp [chronos_lensMint, hLock]

theorem chronos_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chronos_lensUnitCostWei) : chronos_lensMint st amt val = none := by
  unfold chronos_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem chronos_lens_zero_owner_rejected (st : ContractState) :
    chronos_lensAcceptOwner st 0 = none := by
  simp [chronos_lensAcceptOwner]
end LeanVerify
