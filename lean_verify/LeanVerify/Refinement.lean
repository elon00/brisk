import LeanVerify.Correctness
namespace LeanVerify
def briskInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (briskMint briskInit 2 (2 * briskUnitCostWei)).isSome = true := by decide
example : briskMint { briskInit with locked := 2 } 1 briskUnitCostWei = none := by decide
example : briskAcceptOwner briskInit 0 = none := by decide
end LeanVerify
