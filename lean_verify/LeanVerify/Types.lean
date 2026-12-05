-- Grounded in agora-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def agora_gateUnitCostWei : Nat := 100000
def agora_gateMaxCap : Nat := 10000
def agora_gateDecimals : Nat := 18
inductive AgoraGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
