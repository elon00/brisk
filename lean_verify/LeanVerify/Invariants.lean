import LeanVerify.Transitions
namespace LeanVerify
def briskSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= briskMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
