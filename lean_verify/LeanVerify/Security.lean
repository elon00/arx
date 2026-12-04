import LeanVerify.Invariants
namespace LeanVerify
theorem arx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : arxMint st amt val = none := by
  simp [arxMint, hLock]

theorem arx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * arxUnitCostWei) : arxMint st amt val = none := by
  unfold arxMint
  simp [Nat.not_le_of_lt hUnder]

theorem arx_zero_owner_rejected (st : ContractState) :
    arxAcceptOwner st 0 = none := by
  simp [arxAcceptOwner]
end LeanVerify
