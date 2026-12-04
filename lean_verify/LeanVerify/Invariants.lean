import LeanVerify.Transitions
namespace LeanVerify
def eigenxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= eigenxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
