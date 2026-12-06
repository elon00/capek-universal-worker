import LeanVerify.Correctness
namespace LeanVerify
def capek_universal_workerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (capek_universal_workerMint capek_universal_workerInit 2 (2 * capek_universal_workerUnitCostWei)).isSome = true := by decide
example : capek_universal_workerMint { capek_universal_workerInit with locked := 2 } 1 capek_universal_workerUnitCostWei = none := by decide
example : capek_universal_workerAcceptOwner capek_universal_workerInit 0 = none := by decide
end LeanVerify
