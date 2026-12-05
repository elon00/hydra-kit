import LeanVerify.Correctness
namespace LeanVerify
def hydra_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hydra_kitMint hydra_kitInit 2 (2 * hydra_kitUnitCostWei)).isSome = true := by decide
example : hydra_kitMint { hydra_kitInit with locked := 2 } 1 hydra_kitUnitCostWei = none := by decide
example : hydra_kitAcceptOwner hydra_kitInit 0 = none := by decide
end LeanVerify
