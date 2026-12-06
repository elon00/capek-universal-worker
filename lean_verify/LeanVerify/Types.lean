-- Grounded in capek-universal-worker (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def capek_universal_workerUnitCostWei : Nat := 100000
def capek_universal_workerMaxCap : Nat := 10000
def capek_universal_workerDecimals : Nat := 18
inductive CapekUniversalWorkerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
