import LeanVerify.Invariants
namespace LeanVerify
theorem brisk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : briskMint st amt val = none := by
  simp [briskMint, hLock]

theorem brisk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * briskUnitCostWei) : briskMint st amt val = none := by
  unfold briskMint
  simp [Nat.not_le_of_lt hUnder]

theorem brisk_zero_owner_rejected (st : ContractState) :
    briskAcceptOwner st 0 = none := by
  simp [briskAcceptOwner]
end LeanVerify
