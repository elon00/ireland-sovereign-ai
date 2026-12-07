-- Grounded in ireland-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def ireland_sovereign_aiQuotaCap : Nat := 10000
def ireland_sovereign_aiEpochUnit : Nat := 100000
inductive IrelandSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
