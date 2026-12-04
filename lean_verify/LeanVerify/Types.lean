-- Grounded in rockz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rockzUnitCostWei : Nat := 1
def rockzMaxCap : Nat := 10000
def rockzDecimals : Nat := 9
inductive RockzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
