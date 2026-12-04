import LeanVerify.Correctness
namespace LeanVerify
def franchInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (franchMint franchInit 2 (2 * franchUnitCostWei)).isSome = true := by decide
example : franchMint { franchInit with locked := 2 } 1 franchUnitCostWei = none := by decide
example : franchAcceptOwner franchInit 0 = none := by decide
end LeanVerify
