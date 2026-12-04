import LeanVerify.Transitions
namespace LeanVerify
def radiuxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= radiuxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
