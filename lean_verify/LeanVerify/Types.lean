-- Grounded in teleport (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def teleportUnitCostWei : Nat := 100000
def teleportMaxCap : Nat := 10000
def teleportDecimals : Nat := 18
inductive TeleportErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
