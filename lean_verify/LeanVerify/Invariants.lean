import LeanVerify.Transitions
namespace LeanVerify
def rockzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rockzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
