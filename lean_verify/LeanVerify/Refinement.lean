import LeanVerify.Correctness
namespace LeanVerify
def hyperlink_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hyperlink_kitMint hyperlink_kitInit 2 (2 * hyperlink_kitUnitCostWei)).isSome = true := by decide
example : hyperlink_kitMint { hyperlink_kitInit with locked := 2 } 1 hyperlink_kitUnitCostWei = none := by decide
example : hyperlink_kitAcceptOwner hyperlink_kitInit 0 = none := by decide
end LeanVerify
