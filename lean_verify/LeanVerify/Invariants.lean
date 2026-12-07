import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_omniverse_supremeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_omniverse_supremeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
