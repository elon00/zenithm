import LeanVerify.Invariants
namespace LeanVerify
theorem zenithm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zenithmMint st amt val = none := by
  simp [zenithmMint, hLock]

theorem zenithm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zenithmUnitCostWei) : zenithmMint st amt val = none := by
  unfold zenithmMint
  simp [Nat.not_le_of_lt hUnder]

theorem zenithm_zero_owner_rejected (st : ContractState) :
    zenithmAcceptOwner st 0 = none := by
  simp [zenithmAcceptOwner]
end LeanVerify
