import LeanVerify.Invariants
namespace LeanVerify
theorem shadowz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shadowzMint st amt val = none := by
  simp [shadowzMint, hLock]

theorem shadowz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shadowzUnitCostWei) : shadowzMint st amt val = none := by
  unfold shadowzMint
  simp [Nat.not_le_of_lt hUnder]

theorem shadowz_zero_owner_rejected (st : ContractState) :
    shadowzAcceptOwner st 0 = none := by
  simp [shadowzAcceptOwner]
end LeanVerify
