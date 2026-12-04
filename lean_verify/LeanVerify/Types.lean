-- Grounded in party (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def partyUnitCostWei : Nat := 1
def partyMaxCap : Nat := 10000
def partyDecimals : Nat := 9
inductive PartyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
