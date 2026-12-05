import LeanVerify.Correctness
namespace LeanVerify
def leonhard_euler_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (leonhard_euler_aiMint leonhard_euler_aiInit 2 (2 * leonhard_euler_aiUnitCostWei)).isSome = true := by decide
example : leonhard_euler_aiMint { leonhard_euler_aiInit with locked := 2 } 1 leonhard_euler_aiUnitCostWei = none := by decide
example : leonhard_euler_aiAcceptOwner leonhard_euler_aiInit 0 = none := by decide
end LeanVerify
