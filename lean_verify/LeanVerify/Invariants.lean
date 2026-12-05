import LeanVerify.Transitions
namespace LeanVerify
def teleportSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= teleportMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
