import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dex_aggregator_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dex_aggregator_engineMint st amt val = none := by
  simp [qmoosa_dex_aggregator_engineMint, hLock]

theorem qmoosa_dex_aggregator_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dex_aggregator_engineUnitCostWei) : qmoosa_dex_aggregator_engineMint st amt val = none := by
  unfold qmoosa_dex_aggregator_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dex_aggregator_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_dex_aggregator_engineAcceptOwner st 0 = none := by
  simp [qmoosa_dex_aggregator_engineAcceptOwner]
end LeanVerify
