import LeanVerify.State
namespace LeanVerify
def heisenberg_uncertainty_stateMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * heisenberg_uncertainty_stateUnitCostWei then none
  else if st.totalSupply + amount > heisenberg_uncertainty_stateMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def heisenberg_uncertainty_stateAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
