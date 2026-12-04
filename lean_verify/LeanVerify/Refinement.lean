import LeanVerify.Correctness
namespace LeanVerify
def eigenxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (eigenxMint eigenxInit 2 (2 * eigenxUnitCostWei)).isSome = true := by decide
example : eigenxMint { eigenxInit with locked := 2 } 1 eigenxUnitCostWei = none := by decide
example : eigenxAcceptOwner eigenxInit 0 = none := by decide
end LeanVerify
