import LeanVerify.Invariants
namespace LeanVerify
theorem treasur_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : treasurMint st amt val = none := by
  simp [treasurMint, hLock]

theorem treasur_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * treasurUnitCostWei) : treasurMint st amt val = none := by
  unfold treasurMint
  simp [Nat.not_le_of_lt hUnder]

theorem treasur_zero_owner_rejected (st : ContractState) :
    treasurAcceptOwner st 0 = none := by
  simp [treasurAcceptOwner]
end LeanVerify
