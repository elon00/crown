import LeanVerify.Transitions
namespace LeanVerify
def crownSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crownMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
