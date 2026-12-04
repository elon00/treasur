-- Grounded in treasur (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def treasurUnitCostWei : Nat := 1
def treasurMaxCap : Nat := 10000
def treasurDecimals : Nat := 9
inductive TreasurErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
