-- Grounded in fanx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fanxUnitCostWei : Nat := 100000
def fanxMaxCap : Nat := 10000
def fanxDecimals : Nat := 18
inductive FanxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
