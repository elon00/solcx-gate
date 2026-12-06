import LeanVerify.Transitions
namespace LeanVerify
def solcx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solcx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
