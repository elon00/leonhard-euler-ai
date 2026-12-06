import LeanVerify.Invariants
namespace LeanVerify
theorem leonhard_euler_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : leonhard_euler_aiMint st amt val = none := by
  simp [leonhard_euler_aiMint, hLock]

theorem leonhard_euler_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * leonhard_euler_aiUnitCostWei) : leonhard_euler_aiMint st amt val = none := by
  unfold leonhard_euler_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem leonhard_euler_ai_zero_owner_rejected (st : ContractState) :
    leonhard_euler_aiAcceptOwner st 0 = none := by
  simp [leonhard_euler_aiAcceptOwner]
end LeanVerify
