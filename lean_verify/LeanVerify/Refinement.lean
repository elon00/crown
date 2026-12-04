import LeanVerify.Correctness
namespace LeanVerify
def crownInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crownMint crownInit 2 (2 * crownUnitCostWei)).isSome = true := by decide
example : crownMint { crownInit with locked := 2 } 1 crownUnitCostWei = none := by decide
example : crownAcceptOwner crownInit 0 = none := by decide
end LeanVerify
