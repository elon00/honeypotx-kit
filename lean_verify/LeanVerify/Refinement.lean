import LeanVerify.Correctness
namespace LeanVerify
def honeypotx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (honeypotx_kitMint honeypotx_kitInit 2 (2 * honeypotx_kitUnitCostWei)).isSome = true := by decide
example : honeypotx_kitMint { honeypotx_kitInit with locked := 2 } 1 honeypotx_kitUnitCostWei = none := by decide
example : honeypotx_kitAcceptOwner honeypotx_kitInit 0 = none := by decide
end LeanVerify
