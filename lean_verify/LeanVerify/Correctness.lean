import LeanVerify.Security
namespace LeanVerify
theorem hyperlink_kit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hyperlink_kitMint st amt val = some st') :
    st'.totalSupply <= hyperlink_kitMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hyperlink_kitMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hyperlink_kit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hyperlink_kitMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hyperlink_kitMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
