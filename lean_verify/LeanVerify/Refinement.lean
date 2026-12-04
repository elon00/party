import LeanVerify.Correctness
namespace LeanVerify
def partyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (partyMint partyInit 2 (2 * partyUnitCostWei)).isSome = true := by decide
example : partyMint { partyInit with locked := 2 } 1 partyUnitCostWei = none := by decide
example : partyAcceptOwner partyInit 0 = none := by decide
end LeanVerify
