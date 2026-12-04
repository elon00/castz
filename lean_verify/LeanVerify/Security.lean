import LeanVerify.Invariants
namespace LeanVerify
theorem castz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : castzMint st amt val = none := by
  simp [castzMint, hLock]

theorem castz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * castzUnitCostWei) : castzMint st amt val = none := by
  unfold castzMint
  simp [Nat.not_le_of_lt hUnder]

theorem castz_zero_owner_rejected (st : ContractState) :
    castzAcceptOwner st 0 = none := by
  simp [castzAcceptOwner]
end LeanVerify
