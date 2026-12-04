import LeanVerify.Invariants
namespace LeanVerify
theorem franch_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : franchMint st amt val = none := by
  simp [franchMint, hLock]

theorem franch_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * franchUnitCostWei) : franchMint st amt val = none := by
  unfold franchMint
  simp [Nat.not_le_of_lt hUnder]

theorem franch_zero_owner_rejected (st : ContractState) :
    franchAcceptOwner st 0 = none := by
  simp [franchAcceptOwner]
end LeanVerify
