import LeanVerify.Transitions
namespace LeanVerify
def portalxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= portalxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
