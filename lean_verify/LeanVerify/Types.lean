-- Grounded in grand (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def grandUnitCostWei : Nat := 1
def grandMaxCap : Nat := 10000
def grandDecimals : Nat := 9
inductive GrandErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
