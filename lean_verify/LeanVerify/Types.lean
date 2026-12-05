-- Grounded in bch-conway-invariant-ai (contracts/BCHCWYProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_conway_invariant_aiUnitCostWei : Nat := 100000
def bch_conway_invariant_aiMaxCap : Nat := 10000
def bch_conway_invariant_aiDecimals : Nat := 9
inductive BchConwayInvariantAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
