import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_omniverse_supremeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_omniverse_supremeMint qmoosa_omniverse_supremeInit 2 (2 * qmoosa_omniverse_supremeUnitCostWei)).isSome = true := by decide
example : qmoosa_omniverse_supremeMint { qmoosa_omniverse_supremeInit with locked := 2 } 1 qmoosa_omniverse_supremeUnitCostWei = none := by decide
example : qmoosa_omniverse_supremeAcceptOwner qmoosa_omniverse_supremeInit 0 = none := by decide
end LeanVerify
