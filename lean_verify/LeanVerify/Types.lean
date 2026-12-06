-- Grounded in zeus-lightning-channel (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zeus_lightning_channelUnitCostWei : Nat := 100000
def zeus_lightning_channelMaxCap : Nat := 10000
def zeus_lightning_channelDecimals : Nat := 18
inductive ZeusLightningChannelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
