import LeanVerify.Transitions
namespace LeanVerify
def deviceslash_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= deviceslash_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
