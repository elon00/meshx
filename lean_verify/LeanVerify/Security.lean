import LeanVerify.Invariants
namespace LeanVerify
theorem meshx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : meshxMint st amt val = none := by
  simp [meshxMint, hLock]

theorem meshx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * meshxUnitCostWei) : meshxMint st amt val = none := by
  unfold meshxMint
  simp [Nat.not_le_of_lt hUnder]

theorem meshx_zero_owner_rejected (st : ContractState) :
    meshxAcceptOwner st 0 = none := by
  simp [meshxAcceptOwner]
end LeanVerify
