import LeanVerify.Security
namespace LeanVerify
theorem struthio_anchor_node_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : struthio_anchor_nodeMint st amt val = some st') :
    st'.totalSupply <= struthio_anchor_nodeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold struthio_anchor_nodeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem struthio_anchor_node_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : struthio_anchor_nodeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold struthio_anchor_nodeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
