import LeanVerify.Invariants
namespace LeanVerify
theorem vetox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vetoxMint st amt val = none := by
  simp [vetoxMint, hLock]

theorem vetox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vetoxUnitCostWei) : vetoxMint st amt val = none := by
  unfold vetoxMint
  simp [Nat.not_le_of_lt hUnder]

theorem vetox_zero_owner_rejected (st : ContractState) :
    vetoxAcceptOwner st 0 = none := by
  simp [vetoxAcceptOwner]
end LeanVerify
