-- Grounded in qmoosa-dao-subdao-spoke-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dao_subdao_spoke_protocolUnitCostWei : Nat := 100000
def qmoosa_dao_subdao_spoke_protocolMaxCap : Nat := 10000
def qmoosa_dao_subdao_spoke_protocolDecimals : Nat := 18
inductive QmoosaDaoSubdaoSpokeProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
