import LeanVerify.Correctness
namespace LeanVerify
def streamxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (streamxMint streamxInit 2 (2 * streamxUnitCostWei)).isSome = true := by decide
example : streamxMint { streamxInit with locked := 2 } 1 streamxUnitCostWei = none := by decide
example : streamxAcceptOwner streamxInit 0 = none := by decide
end LeanVerify
