import LeanVerify.Invariants
namespace LeanVerify
theorem portalx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : portalxMint st amt val = none := by
  simp [portalxMint, hLock]

theorem portalx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * portalxUnitCostWei) : portalxMint st amt val = none := by
  unfold portalxMint
  simp [Nat.not_le_of_lt hUnder]

theorem portalx_zero_owner_rejected (st : ContractState) :
    portalxAcceptOwner st 0 = none := by
  simp [portalxAcceptOwner]
end LeanVerify
