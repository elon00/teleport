import LeanVerify.Invariants
namespace LeanVerify
theorem teleport_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : teleportMint st amt val = none := by
  simp [teleportMint, hLock]

theorem teleport_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * teleportUnitCostWei) : teleportMint st amt val = none := by
  unfold teleportMint
  simp [Nat.not_le_of_lt hUnder]

theorem teleport_zero_owner_rejected (st : ContractState) :
    teleportAcceptOwner st 0 = none := by
  simp [teleportAcceptOwner]
end LeanVerify
