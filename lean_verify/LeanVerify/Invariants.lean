import LeanVerify.Transitions
namespace LeanVerify
def sonicSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sonicMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
