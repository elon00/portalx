-- Grounded in portalx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def portalxUnitCostWei : Nat := 1
def portalxMaxCap : Nat := 10000
def portalxDecimals : Nat := 9
inductive PortalxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
