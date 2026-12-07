import LeanVerify.Correctness
namespace LeanVerify
def squilla_mantis_punch_txInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (squilla_mantis_punch_txMint squilla_mantis_punch_txInit 2 (2 * squilla_mantis_punch_txUnitCostWei)).isSome = true := by decide
example : squilla_mantis_punch_txMint { squilla_mantis_punch_txInit with locked := 2 } 1 squilla_mantis_punch_txUnitCostWei = none := by decide
example : squilla_mantis_punch_txAcceptOwner squilla_mantis_punch_txInit 0 = none := by decide
end LeanVerify
