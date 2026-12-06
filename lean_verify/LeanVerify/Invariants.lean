import LeanVerify.Transitions
namespace LeanVerify
def heisenberg_uncertainty_stateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= heisenberg_uncertainty_stateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
