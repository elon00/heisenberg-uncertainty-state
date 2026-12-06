import LeanVerify.Correctness
namespace LeanVerify
def heisenberg_uncertainty_stateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (heisenberg_uncertainty_stateMint heisenberg_uncertainty_stateInit 2 (2 * heisenberg_uncertainty_stateUnitCostWei)).isSome = true := by decide
example : heisenberg_uncertainty_stateMint { heisenberg_uncertainty_stateInit with locked := 2 } 1 heisenberg_uncertainty_stateUnitCostWei = none := by decide
example : heisenberg_uncertainty_stateAcceptOwner heisenberg_uncertainty_stateInit 0 = none := by decide
end LeanVerify
