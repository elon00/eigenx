-- Grounded in eigenx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def eigenxUnitCostWei : Nat := 1
def eigenxMaxCap : Nat := 10000
def eigenxDecimals : Nat := 9
inductive EigenxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
