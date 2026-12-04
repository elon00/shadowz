import LeanVerify.Transitions
namespace LeanVerify
def shadowzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shadowzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
