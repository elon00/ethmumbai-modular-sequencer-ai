-- Grounded in ethmumbai-modular-sequencer-ai (contracts/EMSEQProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_modular_sequencer_aiUnitCostWei : Nat := 100000
def ethmumbai_modular_sequencer_aiMaxCap : Nat := 10000
def ethmumbai_modular_sequencer_aiDecimals : Nat := 9
inductive EthmumbaiModularSequencerAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
