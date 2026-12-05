-- Grounded in deviceslash-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def deviceslash_kitUnitCostWei : Nat := 100000
def deviceslash_kitMaxCap : Nat := 10000
def deviceslash_kitDecimals : Nat := 18
inductive DeviceslashKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
