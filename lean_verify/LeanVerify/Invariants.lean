import LeanVerify.Transitions
namespace LeanVerify
def struthio_anchor_nodeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= struthio_anchor_nodeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
