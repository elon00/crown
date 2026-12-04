-- Grounded in crown (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crownUnitCostWei : Nat := 1
def crownMaxCap : Nat := 10000
def crownDecimals : Nat := 9
inductive CrownErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
