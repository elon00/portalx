import LeanVerify.Security
namespace LeanVerify
theorem portalx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : portalxMint st amt val = some st') :
    st'.totalSupply <= portalxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold portalxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem portalx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : portalxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold portalxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
