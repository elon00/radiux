import LeanVerify.Correctness
namespace LeanVerify
def radiuxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (radiuxMint radiuxInit 2 (2 * radiuxUnitCostWei)).isSome = true := by decide
example : radiuxMint { radiuxInit with locked := 2 } 1 radiuxUnitCostWei = none := by decide
example : radiuxAcceptOwner radiuxInit 0 = none := by decide
end LeanVerify
