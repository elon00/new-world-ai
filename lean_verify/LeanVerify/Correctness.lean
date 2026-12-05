import LeanVerify.Security
namespace LeanVerify
theorem new_world_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : new_world_aiMint st amt val = some st') :
    st'.totalSupply <= new_world_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold new_world_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem new_world_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : new_world_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold new_world_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
