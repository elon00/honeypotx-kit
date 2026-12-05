-- Grounded in honeypotx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def honeypotx_kitUnitCostWei : Nat := 100000
def honeypotx_kitMaxCap : Nat := 10000
def honeypotx_kitDecimals : Nat := 18
inductive HoneypotxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
