-- Grounded in brisk (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def briskUnitCostWei : Nat := 1
def briskMaxCap : Nat := 10000
def briskDecimals : Nat := 9
inductive BriskErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
