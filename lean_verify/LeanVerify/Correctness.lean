import LeanVerify.Security
namespace LeanVerify
theorem zeus_lightning_channel_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : zeus_lightning_channelMint st amt val = some st') :
    st'.totalSupply <= zeus_lightning_channelMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold zeus_lightning_channelMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem zeus_lightning_channel_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : zeus_lightning_channelMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold zeus_lightning_channelMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
