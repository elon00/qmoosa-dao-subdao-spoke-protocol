import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dao_subdao_spoke_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dao_subdao_spoke_protocolMint st amt val = none := by
  simp [qmoosa_dao_subdao_spoke_protocolMint, hLock]

theorem qmoosa_dao_subdao_spoke_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dao_subdao_spoke_protocolUnitCostWei) : qmoosa_dao_subdao_spoke_protocolMint st amt val = none := by
  unfold qmoosa_dao_subdao_spoke_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dao_subdao_spoke_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_dao_subdao_spoke_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_dao_subdao_spoke_protocolAcceptOwner]
end LeanVerify
