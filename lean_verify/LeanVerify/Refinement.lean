import LeanVerify.Correctness
namespace LeanVerify
def struthio_anchor_nodeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (struthio_anchor_nodeMint struthio_anchor_nodeInit 2 (2 * struthio_anchor_nodeUnitCostWei)).isSome = true := by decide
example : struthio_anchor_nodeMint { struthio_anchor_nodeInit with locked := 2 } 1 struthio_anchor_nodeUnitCostWei = none := by decide
example : struthio_anchor_nodeAcceptOwner struthio_anchor_nodeInit 0 = none := by decide
end LeanVerify
