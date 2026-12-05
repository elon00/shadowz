import LeanVerify.Correctness
namespace LeanVerify
def shadowzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shadowzMint shadowzInit 2 (2 * shadowzUnitCostWei)).isSome = true := by decide
example : shadowzMint { shadowzInit with locked := 2 } 1 shadowzUnitCostWei = none := by decide
example : shadowzAcceptOwner shadowzInit 0 = none := by decide
end LeanVerify
