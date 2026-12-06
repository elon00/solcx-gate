-- Grounded in solcx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solcx_gateUnitCostWei : Nat := 100000
def solcx_gateMaxCap : Nat := 10000
def solcx_gateDecimals : Nat := 18
inductive SolcxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
