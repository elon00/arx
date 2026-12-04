import LeanVerify.Correctness
namespace LeanVerify
def arxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (arxMint arxInit 2 (2 * arxUnitCostWei)).isSome = true := by decide
example : arxMint { arxInit with locked := 2 } 1 arxUnitCostWei = none := by decide
example : arxAcceptOwner arxInit 0 = none := by decide
end LeanVerify
