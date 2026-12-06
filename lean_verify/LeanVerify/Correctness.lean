import LeanVerify.Security
namespace LeanVerify
theorem heisenberg_uncertainty_state_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : heisenberg_uncertainty_stateMint st amt val = some st') :
    st'.totalSupply <= heisenberg_uncertainty_stateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold heisenberg_uncertainty_stateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem heisenberg_uncertainty_state_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : heisenberg_uncertainty_stateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold heisenberg_uncertainty_stateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
