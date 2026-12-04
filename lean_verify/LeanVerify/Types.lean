-- Grounded in meshx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def meshxUnitCostWei : Nat := 1
def meshxMaxCap : Nat := 10000
def meshxDecimals : Nat := 9
inductive MeshxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
