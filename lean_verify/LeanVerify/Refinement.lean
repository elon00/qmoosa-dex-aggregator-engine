import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_dex_aggregator_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_dex_aggregator_engineMint qmoosa_dex_aggregator_engineInit 2 (2 * qmoosa_dex_aggregator_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_dex_aggregator_engineMint { qmoosa_dex_aggregator_engineInit with locked := 2 } 1 qmoosa_dex_aggregator_engineUnitCostWei = none := by decide
example : qmoosa_dex_aggregator_engineAcceptOwner qmoosa_dex_aggregator_engineInit 0 = none := by decide
end LeanVerify
