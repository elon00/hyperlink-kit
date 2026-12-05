import LeanVerify.Transitions
namespace LeanVerify
def hyperlink_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hyperlink_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
