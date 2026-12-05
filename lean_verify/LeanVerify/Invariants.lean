import LeanVerify.Transitions
namespace LeanVerify
def agora_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= agora_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
