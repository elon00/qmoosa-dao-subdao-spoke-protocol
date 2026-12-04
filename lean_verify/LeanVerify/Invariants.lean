import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dao_subdao_spoke_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dao_subdao_spoke_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
