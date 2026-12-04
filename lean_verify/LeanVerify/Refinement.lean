import LeanVerify.Correctness
namespace LeanVerify
def rockzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rockzMint rockzInit 2 (2 * rockzUnitCostWei)).isSome = true := by decide
example : rockzMint { rockzInit with locked := 2 } 1 rockzUnitCostWei = none := by decide
example : rockzAcceptOwner rockzInit 0 = none := by decide
end LeanVerify
