import LeanVerify.Transitions
namespace LeanVerify
def vetoxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vetoxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
