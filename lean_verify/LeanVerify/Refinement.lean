import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_modular_sequencer_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_modular_sequencer_aiMint ethmumbai_modular_sequencer_aiInit 2 (2 * ethmumbai_modular_sequencer_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_modular_sequencer_aiMint { ethmumbai_modular_sequencer_aiInit with locked := 2 } 1 ethmumbai_modular_sequencer_aiUnitCostWei = none := by decide
example : ethmumbai_modular_sequencer_aiAcceptOwner ethmumbai_modular_sequencer_aiInit 0 = none := by decide
end LeanVerify
