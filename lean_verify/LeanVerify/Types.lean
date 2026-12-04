-- Grounded in streamx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def streamxUnitCostWei : Nat := 1
def streamxMaxCap : Nat := 10000
def streamxDecimals : Nat := 9
inductive StreamxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
