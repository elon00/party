import LeanVerify.Transitions
namespace LeanVerify
def partySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= partyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
