import LeanVerify.Correctness
namespace LeanVerify
def zenithmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zenithmMint zenithmInit 2 (2 * zenithmUnitCostWei)).isSome = true := by decide
example : zenithmMint { zenithmInit with locked := 2 } 1 zenithmUnitCostWei = none := by decide
example : zenithmAcceptOwner zenithmInit 0 = none := by decide
end LeanVerify
