import LeanVerify.Invariants
namespace LeanVerify
theorem zeus_lightning_channel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zeus_lightning_channelMint st amt val = none := by
  simp [zeus_lightning_channelMint, hLock]

theorem zeus_lightning_channel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zeus_lightning_channelUnitCostWei) : zeus_lightning_channelMint st amt val = none := by
  unfold zeus_lightning_channelMint
  simp [Nat.not_le_of_lt hUnder]

theorem zeus_lightning_channel_zero_owner_rejected (st : ContractState) :
    zeus_lightning_channelAcceptOwner st 0 = none := by
  simp [zeus_lightning_channelAcceptOwner]
end LeanVerify
