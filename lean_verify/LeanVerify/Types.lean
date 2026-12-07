-- Grounded in qmoosa-omniverse-supreme (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_omniverse_supremeUnitCostWei : Nat := 100000
def qmoosa_omniverse_supremeMaxCap : Nat := 10000
def qmoosa_omniverse_supremeDecimals : Nat := 18
inductive QmoosaOmniverseSupremeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
