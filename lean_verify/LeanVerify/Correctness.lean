import LeanVerify.Security
namespace LeanVerify
theorem squilla_mantis_punch_tx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : squilla_mantis_punch_txMint st amt val = some st') :
    st'.totalSupply <= squilla_mantis_punch_txMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold squilla_mantis_punch_txMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem squilla_mantis_punch_tx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : squilla_mantis_punch_txMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold squilla_mantis_punch_txMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
