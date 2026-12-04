import LeanVerify.Correctness
namespace LeanVerify
def fanxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fanxMint fanxInit 2 (2 * fanxUnitCostWei)).isSome = true := by decide
example : fanxMint { fanxInit with locked := 2 } 1 fanxUnitCostWei = none := by decide
example : fanxAcceptOwner fanxInit 0 = none := by decide
end LeanVerify
