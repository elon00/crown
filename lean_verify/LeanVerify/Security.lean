import LeanVerify.Invariants
namespace LeanVerify
theorem crown_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crownMint st amt val = none := by
  simp [crownMint, hLock]

theorem crown_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crownUnitCostWei) : crownMint st amt val = none := by
  unfold crownMint
  simp [Nat.not_le_of_lt hUnder]

theorem crown_zero_owner_rejected (st : ContractState) :
    crownAcceptOwner st 0 = none := by
  simp [crownAcceptOwner]
end LeanVerify
