import LeanVerify.Security
namespace LeanVerify
theorem arx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : arxMint st amt val = some st') :
    st'.totalSupply <= arxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold arxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem arx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : arxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold arxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
