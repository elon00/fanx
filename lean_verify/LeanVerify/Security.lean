import LeanVerify.Invariants
namespace LeanVerify
theorem fanx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fanxMint st amt val = none := by
  simp [fanxMint, hLock]

theorem fanx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fanxUnitCostWei) : fanxMint st amt val = none := by
  unfold fanxMint
  simp [Nat.not_le_of_lt hUnder]

theorem fanx_zero_owner_rejected (st : ContractState) :
    fanxAcceptOwner st 0 = none := by
  simp [fanxAcceptOwner]
end LeanVerify
