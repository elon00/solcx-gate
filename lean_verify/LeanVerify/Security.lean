import LeanVerify.Invariants
namespace LeanVerify
theorem solcx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solcx_gateMint st amt val = none := by
  simp [solcx_gateMint, hLock]

theorem solcx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solcx_gateUnitCostWei) : solcx_gateMint st amt val = none := by
  unfold solcx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem solcx_gate_zero_owner_rejected (st : ContractState) :
    solcx_gateAcceptOwner st 0 = none := by
  simp [solcx_gateAcceptOwner]
end LeanVerify
