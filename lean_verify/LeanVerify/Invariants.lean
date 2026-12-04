import LeanVerify.Transitions
namespace LeanVerify
def castzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= castzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
