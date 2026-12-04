import LeanVerify.Invariants
namespace LeanVerify
theorem eigenx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : eigenxMint st amt val = none := by
  simp [eigenxMint, hLock]

theorem eigenx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * eigenxUnitCostWei) : eigenxMint st amt val = none := by
  unfold eigenxMint
  simp [Nat.not_le_of_lt hUnder]

theorem eigenx_zero_owner_rejected (st : ContractState) :
    eigenxAcceptOwner st 0 = none := by
  simp [eigenxAcceptOwner]
end LeanVerify
