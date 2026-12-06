-- Grounded in squilla-mantis-punch-tx (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def squilla_mantis_punch_txUnitCostWei : Nat := 100000
def squilla_mantis_punch_txMaxCap : Nat := 10000
def squilla_mantis_punch_txDecimals : Nat := 18
inductive SquillaMantisPunchTxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
