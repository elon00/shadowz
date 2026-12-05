-- Grounded in shadowz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shadowzUnitCostWei : Nat := 1
def shadowzMaxCap : Nat := 10000
def shadowzDecimals : Nat := 9
inductive ShadowzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
