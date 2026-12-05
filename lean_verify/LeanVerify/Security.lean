import LeanVerify.Invariants
namespace LeanVerify
theorem agora_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : agora_gateMint st amt val = none := by
  simp [agora_gateMint, hLock]

theorem agora_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * agora_gateUnitCostWei) : agora_gateMint st amt val = none := by
  unfold agora_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem agora_gate_zero_owner_rejected (st : ContractState) :
    agora_gateAcceptOwner st 0 = none := by
  simp [agora_gateAcceptOwner]
end LeanVerify
