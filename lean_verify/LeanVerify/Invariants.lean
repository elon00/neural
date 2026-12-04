import LeanVerify.Transitions
namespace LeanVerify
def neuralSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= neuralMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
