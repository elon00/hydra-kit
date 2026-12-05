import LeanVerify.Invariants
namespace LeanVerify
theorem hydra_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hydra_kitMint st amt val = none := by
  simp [hydra_kitMint, hLock]

theorem hydra_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hydra_kitUnitCostWei) : hydra_kitMint st amt val = none := by
  unfold hydra_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem hydra_kit_zero_owner_rejected (st : ContractState) :
    hydra_kitAcceptOwner st 0 = none := by
  simp [hydra_kitAcceptOwner]
end LeanVerify
