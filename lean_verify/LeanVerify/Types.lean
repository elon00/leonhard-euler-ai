-- Grounded in leonhard-euler-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def leonhard_euler_aiUnitCostWei : Nat := 1
def leonhard_euler_aiMaxCap : Nat := 10000
def leonhard_euler_aiDecimals : Nat := 9
inductive LeonhardEulerAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
