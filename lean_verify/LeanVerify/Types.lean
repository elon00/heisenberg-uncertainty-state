-- Grounded in heisenberg-uncertainty-state (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def heisenberg_uncertainty_stateUnitCostWei : Nat := 100000
def heisenberg_uncertainty_stateMaxCap : Nat := 10000
def heisenberg_uncertainty_stateDecimals : Nat := 18
inductive HeisenbergUncertaintyStateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
