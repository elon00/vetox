-- Grounded in vetox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vetoxUnitCostWei : Nat := 1
def vetoxMaxCap : Nat := 10000
def vetoxDecimals : Nat := 9
inductive VetoxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
