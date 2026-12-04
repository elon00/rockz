import LeanVerify.Invariants
namespace LeanVerify
theorem rockz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rockzMint st amt val = none := by
  simp [rockzMint, hLock]

theorem rockz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rockzUnitCostWei) : rockzMint st amt val = none := by
  unfold rockzMint
  simp [Nat.not_le_of_lt hUnder]

theorem rockz_zero_owner_rejected (st : ContractState) :
    rockzAcceptOwner st 0 = none := by
  simp [rockzAcceptOwner]
end LeanVerify
