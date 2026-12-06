import LeanVerify.Invariants
namespace LeanVerify
theorem capek_universal_worker_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : capek_universal_workerMint st amt val = none := by
  simp [capek_universal_workerMint, hLock]

theorem capek_universal_worker_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * capek_universal_workerUnitCostWei) : capek_universal_workerMint st amt val = none := by
  unfold capek_universal_workerMint
  simp [Nat.not_le_of_lt hUnder]

theorem capek_universal_worker_zero_owner_rejected (st : ContractState) :
    capek_universal_workerAcceptOwner st 0 = none := by
  simp [capek_universal_workerAcceptOwner]
end LeanVerify
