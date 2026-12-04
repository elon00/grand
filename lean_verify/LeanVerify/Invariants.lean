import LeanVerify.Transitions
namespace LeanVerify
def grandSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= grandMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
