import LeanVerify.Invariants
namespace LeanVerify
theorem sonic_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sonicMint st amt val = none := by
  simp [sonicMint, hLock]

theorem sonic_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sonicUnitCostWei) : sonicMint st amt val = none := by
  unfold sonicMint
  simp [Nat.not_le_of_lt hUnder]

theorem sonic_zero_owner_rejected (st : ContractState) :
    sonicAcceptOwner st 0 = none := by
  simp [sonicAcceptOwner]
end LeanVerify
