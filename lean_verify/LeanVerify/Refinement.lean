import LeanVerify.Correctness
namespace LeanVerify
def grandInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (grandMint grandInit 2 (2 * grandUnitCostWei)).isSome = true := by decide
example : grandMint { grandInit with locked := 2 } 1 grandUnitCostWei = none := by decide
example : grandAcceptOwner grandInit 0 = none := by decide
end LeanVerify
