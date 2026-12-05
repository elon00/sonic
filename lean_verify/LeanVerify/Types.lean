-- Grounded in sonic (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sonicUnitCostWei : Nat := 1
def sonicMaxCap : Nat := 10000
def sonicDecimals : Nat := 9
inductive SonicErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
