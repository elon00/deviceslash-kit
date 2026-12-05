import LeanVerify.Invariants
namespace LeanVerify
theorem deviceslash_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : deviceslash_kitMint st amt val = none := by
  simp [deviceslash_kitMint, hLock]

theorem deviceslash_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * deviceslash_kitUnitCostWei) : deviceslash_kitMint st amt val = none := by
  unfold deviceslash_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem deviceslash_kit_zero_owner_rejected (st : ContractState) :
    deviceslash_kitAcceptOwner st 0 = none := by
  simp [deviceslash_kitAcceptOwner]
end LeanVerify
