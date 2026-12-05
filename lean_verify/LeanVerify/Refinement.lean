import LeanVerify.Correctness
namespace LeanVerify
def vetoxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vetoxMint vetoxInit 2 (2 * vetoxUnitCostWei)).isSome = true := by decide
example : vetoxMint { vetoxInit with locked := 2 } 1 vetoxUnitCostWei = none := by decide
example : vetoxAcceptOwner vetoxInit 0 = none := by decide
end LeanVerify
