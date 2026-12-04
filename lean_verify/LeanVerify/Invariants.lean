import LeanVerify.Transitions
namespace LeanVerify
def streamxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= streamxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
