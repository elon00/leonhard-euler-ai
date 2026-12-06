import LeanVerify.Transitions
namespace LeanVerify
def leonhard_euler_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= leonhard_euler_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
