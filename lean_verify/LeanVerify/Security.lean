import LeanVerify.Invariants
namespace LeanVerify
theorem party_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : partyMint st amt val = none := by
  simp [partyMint, hLock]

theorem party_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * partyUnitCostWei) : partyMint st amt val = none := by
  unfold partyMint
  simp [Nat.not_le_of_lt hUnder]

theorem party_zero_owner_rejected (st : ContractState) :
    partyAcceptOwner st 0 = none := by
  simp [partyAcceptOwner]
end LeanVerify
