import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_modular_sequencer_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_modular_sequencer_aiMint st amt val = none := by
  simp [ethmumbai_modular_sequencer_aiMint, hLock]

theorem ethmumbai_modular_sequencer_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_modular_sequencer_aiUnitCostWei) : ethmumbai_modular_sequencer_aiMint st amt val = none := by
  unfold ethmumbai_modular_sequencer_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_modular_sequencer_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_modular_sequencer_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_modular_sequencer_aiAcceptOwner]
end LeanVerify
