import LeanVerify.Correctness
namespace LeanVerify
def deviceslash_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (deviceslash_kitMint deviceslash_kitInit 2 (2 * deviceslash_kitUnitCostWei)).isSome = true := by decide
example : deviceslash_kitMint { deviceslash_kitInit with locked := 2 } 1 deviceslash_kitUnitCostWei = none := by decide
example : deviceslash_kitAcceptOwner deviceslash_kitInit 0 = none := by decide
end LeanVerify
