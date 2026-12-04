import LeanVerify.Correctness
namespace LeanVerify
def meshxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (meshxMint meshxInit 2 (2 * meshxUnitCostWei)).isSome = true := by decide
example : meshxMint { meshxInit with locked := 2 } 1 meshxUnitCostWei = none := by decide
example : meshxAcceptOwner meshxInit 0 = none := by decide
end LeanVerify
