import LeanVerify.Invariants
namespace LeanVerify
theorem struthio_anchor_node_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : struthio_anchor_nodeMint st amt val = none := by
  simp [struthio_anchor_nodeMint, hLock]

theorem struthio_anchor_node_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * struthio_anchor_nodeUnitCostWei) : struthio_anchor_nodeMint st amt val = none := by
  unfold struthio_anchor_nodeMint
  simp [Nat.not_le_of_lt hUnder]

theorem struthio_anchor_node_zero_owner_rejected (st : ContractState) :
    struthio_anchor_nodeAcceptOwner st 0 = none := by
  simp [struthio_anchor_nodeAcceptOwner]
end LeanVerify
