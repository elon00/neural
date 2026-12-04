-- Grounded in neural (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def neuralUnitCostWei : Nat := 1
def neuralMaxCap : Nat := 10000
def neuralDecimals : Nat := 9
inductive NeuralErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
