import LeanVerify.Transitions
namespace LeanVerify
def squilla_mantis_punch_txSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= squilla_mantis_punch_txMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
