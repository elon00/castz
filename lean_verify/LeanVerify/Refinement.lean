import LeanVerify.Correctness
namespace LeanVerify
def castzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (castzMint castzInit 2 (2 * castzUnitCostWei)).isSome = true := by decide
example : castzMint { castzInit with locked := 2 } 1 castzUnitCostWei = none := by decide
example : castzAcceptOwner castzInit 0 = none := by decide
end LeanVerify
