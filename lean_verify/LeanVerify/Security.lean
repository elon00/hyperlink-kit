import LeanVerify.Invariants
namespace LeanVerify
theorem hyperlink_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hyperlink_kitMint st amt val = none := by
  simp [hyperlink_kitMint, hLock]

theorem hyperlink_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hyperlink_kitUnitCostWei) : hyperlink_kitMint st amt val = none := by
  unfold hyperlink_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperlink_kit_zero_owner_rejected (st : ContractState) :
    hyperlink_kitAcceptOwner st 0 = none := by
  simp [hyperlink_kitAcceptOwner]
end LeanVerify
