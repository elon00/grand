import LeanVerify.Invariants
namespace LeanVerify
theorem grand_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : grandMint st amt val = none := by
  simp [grandMint, hLock]

theorem grand_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * grandUnitCostWei) : grandMint st amt val = none := by
  unfold grandMint
  simp [Nat.not_le_of_lt hUnder]

theorem grand_zero_owner_rejected (st : ContractState) :
    grandAcceptOwner st 0 = none := by
  simp [grandAcceptOwner]
end LeanVerify
