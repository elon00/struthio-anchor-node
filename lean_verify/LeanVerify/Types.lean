-- Grounded in struthio-anchor-node (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def struthio_anchor_nodeUnitCostWei : Nat := 100000
def struthio_anchor_nodeMaxCap : Nat := 10000
def struthio_anchor_nodeDecimals : Nat := 18
inductive StruthioAnchorNodeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
