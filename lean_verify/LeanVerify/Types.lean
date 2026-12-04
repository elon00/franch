-- Grounded in franch (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def franchUnitCostWei : Nat := 1
def franchMaxCap : Nat := 10000
def franchDecimals : Nat := 9
inductive FranchErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
