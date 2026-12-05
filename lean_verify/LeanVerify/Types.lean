-- Grounded in new-world-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def new_world_aiUnitCostWei : Nat := 1
def new_world_aiMaxCap : Nat := 10000
def new_world_aiDecimals : Nat := 9
inductive NewWorldAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
