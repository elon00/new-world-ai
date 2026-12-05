import LeanVerify.Correctness
namespace LeanVerify
def new_world_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (new_world_aiMint new_world_aiInit 2 (2 * new_world_aiUnitCostWei)).isSome = true := by decide
example : new_world_aiMint { new_world_aiInit with locked := 2 } 1 new_world_aiUnitCostWei = none := by decide
example : new_world_aiAcceptOwner new_world_aiInit 0 = none := by decide
end LeanVerify
