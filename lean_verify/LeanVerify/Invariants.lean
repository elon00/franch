import LeanVerify.Transitions
namespace LeanVerify
def franchSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= franchMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
