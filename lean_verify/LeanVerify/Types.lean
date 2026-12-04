-- Grounded in qmoosa-dex-aggregator-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dex_aggregator_engineUnitCostWei : Nat := 100000
def qmoosa_dex_aggregator_engineMaxCap : Nat := 10000
def qmoosa_dex_aggregator_engineDecimals : Nat := 18
inductive QmoosaDexAggregatorEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
