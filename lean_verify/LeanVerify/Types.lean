-- Grounded in radiux (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def radiuxUnitCostWei : Nat := 1
def radiuxMaxCap : Nat := 10000
def radiuxDecimals : Nat := 9
inductive RadiuxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
