import LeanVerify.Correctness
namespace LeanVerify
def chronos_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chronos_lensMint chronos_lensInit 2 (2 * chronos_lensUnitCostWei)).isSome = true := by decide
example : chronos_lensMint { chronos_lensInit with locked := 2 } 1 chronos_lensUnitCostWei = none := by decide
example : chronos_lensAcceptOwner chronos_lensInit 0 = none := by decide
end LeanVerify
