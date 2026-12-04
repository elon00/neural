import LeanVerify.Invariants
namespace LeanVerify
theorem neural_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : neuralMint st amt val = none := by
  simp [neuralMint, hLock]

theorem neural_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * neuralUnitCostWei) : neuralMint st amt val = none := by
  unfold neuralMint
  simp [Nat.not_le_of_lt hUnder]

theorem neural_zero_owner_rejected (st : ContractState) :
    neuralAcceptOwner st 0 = none := by
  simp [neuralAcceptOwner]
end LeanVerify
