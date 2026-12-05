-- Grounded in zenithm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zenithmUnitCostWei : Nat := 1
def zenithmMaxCap : Nat := 10000
def zenithmDecimals : Nat := 9
inductive ZenithmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
