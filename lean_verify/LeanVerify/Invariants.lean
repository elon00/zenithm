import LeanVerify.Transitions
namespace LeanVerify
def zenithmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zenithmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
