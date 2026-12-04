import LeanVerify.Transitions
namespace LeanVerify
def treasurSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= treasurMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
