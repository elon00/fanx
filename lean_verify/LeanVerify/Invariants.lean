import LeanVerify.Transitions
namespace LeanVerify
def fanxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fanxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
