import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dex_aggregator_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dex_aggregator_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
