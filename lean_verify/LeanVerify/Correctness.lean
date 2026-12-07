import LeanVerify.Security
namespace LeanVerify
theorem capek_universal_worker_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : capek_universal_workerMint st amt val = some st') :
    st'.totalSupply <= capek_universal_workerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold capek_universal_workerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem capek_universal_worker_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : capek_universal_workerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold capek_universal_workerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
