import LeanVerify.Invariants
namespace LeanVerify
theorem radiux_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : radiuxMint st amt val = none := by
  simp [radiuxMint, hLock]

theorem radiux_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * radiuxUnitCostWei) : radiuxMint st amt val = none := by
  unfold radiuxMint
  simp [Nat.not_le_of_lt hUnder]

theorem radiux_zero_owner_rejected (st : ContractState) :
    radiuxAcceptOwner st 0 = none := by
  simp [radiuxAcceptOwner]
end LeanVerify
