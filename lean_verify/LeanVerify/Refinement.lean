import LeanVerify.Correctness
namespace LeanVerify
def neuralInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (neuralMint neuralInit 2 (2 * neuralUnitCostWei)).isSome = true := by decide
example : neuralMint { neuralInit with locked := 2 } 1 neuralUnitCostWei = none := by decide
example : neuralAcceptOwner neuralInit 0 = none := by decide
end LeanVerify
