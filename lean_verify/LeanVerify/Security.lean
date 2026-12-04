import LeanVerify.Invariants
namespace LeanVerify
theorem streamx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : streamxMint st amt val = none := by
  simp [streamxMint, hLock]

theorem streamx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * streamxUnitCostWei) : streamxMint st amt val = none := by
  unfold streamxMint
  simp [Nat.not_le_of_lt hUnder]

theorem streamx_zero_owner_rejected (st : ContractState) :
    streamxAcceptOwner st 0 = none := by
  simp [streamxAcceptOwner]
end LeanVerify
