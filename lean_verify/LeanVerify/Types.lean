-- Grounded in chronos-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chronos_lensUnitCostWei : Nat := 100000
def chronos_lensMaxCap : Nat := 10000
def chronos_lensDecimals : Nat := 18
inductive ChronosLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
