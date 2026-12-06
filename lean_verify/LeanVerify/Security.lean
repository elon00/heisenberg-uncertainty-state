import LeanVerify.Invariants
namespace LeanVerify
theorem heisenberg_uncertainty_state_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : heisenberg_uncertainty_stateMint st amt val = none := by
  simp [heisenberg_uncertainty_stateMint, hLock]

theorem heisenberg_uncertainty_state_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * heisenberg_uncertainty_stateUnitCostWei) : heisenberg_uncertainty_stateMint st amt val = none := by
  unfold heisenberg_uncertainty_stateMint
  simp [Nat.not_le_of_lt hUnder]

theorem heisenberg_uncertainty_state_zero_owner_rejected (st : ContractState) :
    heisenberg_uncertainty_stateAcceptOwner st 0 = none := by
  simp [heisenberg_uncertainty_stateAcceptOwner]
end LeanVerify
