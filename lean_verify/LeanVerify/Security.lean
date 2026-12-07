import LeanVerify.Invariants
namespace LeanVerify
theorem squilla_mantis_punch_tx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : squilla_mantis_punch_txMint st amt val = none := by
  simp [squilla_mantis_punch_txMint, hLock]

theorem squilla_mantis_punch_tx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * squilla_mantis_punch_txUnitCostWei) : squilla_mantis_punch_txMint st amt val = none := by
  unfold squilla_mantis_punch_txMint
  simp [Nat.not_le_of_lt hUnder]

theorem squilla_mantis_punch_tx_zero_owner_rejected (st : ContractState) :
    squilla_mantis_punch_txAcceptOwner st 0 = none := by
  simp [squilla_mantis_punch_txAcceptOwner]
end LeanVerify
