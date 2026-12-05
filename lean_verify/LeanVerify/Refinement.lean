import LeanVerify.Correctness
namespace LeanVerify
def zeus_lightning_channelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zeus_lightning_channelMint zeus_lightning_channelInit 2 (2 * zeus_lightning_channelUnitCostWei)).isSome = true := by decide
example : zeus_lightning_channelMint { zeus_lightning_channelInit with locked := 2 } 1 zeus_lightning_channelUnitCostWei = none := by decide
example : zeus_lightning_channelAcceptOwner zeus_lightning_channelInit 0 = none := by decide
end LeanVerify
