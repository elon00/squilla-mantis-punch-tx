import LeanVerify.State
namespace LeanVerify
def squilla_mantis_punch_txMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * squilla_mantis_punch_txUnitCostWei then none
  else if st.totalSupply + amount > squilla_mantis_punch_txMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def squilla_mantis_punch_txAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
