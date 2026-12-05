import LeanVerify.Transitions
namespace LeanVerify
def honeypotx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= honeypotx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
