import LeanVerify.Transitions
namespace LeanVerify
def zeus_lightning_channelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zeus_lightning_channelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
