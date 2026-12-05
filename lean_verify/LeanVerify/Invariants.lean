import LeanVerify.Transitions
namespace LeanVerify
def new_world_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= new_world_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
