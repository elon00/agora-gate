import LeanVerify.Correctness
namespace LeanVerify
def agora_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (agora_gateMint agora_gateInit 2 (2 * agora_gateUnitCostWei)).isSome = true := by decide
example : agora_gateMint { agora_gateInit with locked := 2 } 1 agora_gateUnitCostWei = none := by decide
example : agora_gateAcceptOwner agora_gateInit 0 = none := by decide
end LeanVerify
