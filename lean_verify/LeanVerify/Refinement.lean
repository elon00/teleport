import LeanVerify.Correctness
namespace LeanVerify
def teleportInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (teleportMint teleportInit 2 (2 * teleportUnitCostWei)).isSome = true := by decide
example : teleportMint { teleportInit with locked := 2 } 1 teleportUnitCostWei = none := by decide
example : teleportAcceptOwner teleportInit 0 = none := by decide
end LeanVerify
