import LeanVerify.Invariants
namespace LeanVerify
theorem honeypotx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : honeypotx_kitMint st amt val = none := by
  simp [honeypotx_kitMint, hLock]

theorem honeypotx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * honeypotx_kitUnitCostWei) : honeypotx_kitMint st amt val = none := by
  unfold honeypotx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem honeypotx_kit_zero_owner_rejected (st : ContractState) :
    honeypotx_kitAcceptOwner st 0 = none := by
  simp [honeypotx_kitAcceptOwner]
end LeanVerify
