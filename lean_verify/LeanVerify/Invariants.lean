import LeanVerify.Transitions
namespace LeanVerify
def meshxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= meshxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
