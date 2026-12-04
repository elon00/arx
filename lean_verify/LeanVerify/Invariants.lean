import LeanVerify.Transitions
namespace LeanVerify
def arxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= arxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
