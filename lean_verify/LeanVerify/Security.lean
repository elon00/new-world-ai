import LeanVerify.Invariants
namespace LeanVerify
theorem new_world_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : new_world_aiMint st amt val = none := by
  simp [new_world_aiMint, hLock]

theorem new_world_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * new_world_aiUnitCostWei) : new_world_aiMint st amt val = none := by
  unfold new_world_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem new_world_ai_zero_owner_rejected (st : ContractState) :
    new_world_aiAcceptOwner st 0 = none := by
  simp [new_world_aiAcceptOwner]
end LeanVerify
