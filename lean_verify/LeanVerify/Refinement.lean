import LeanVerify.Correctness
namespace LeanVerify
def sonicInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sonicMint sonicInit 2 (2 * sonicUnitCostWei)).isSome = true := by decide
example : sonicMint { sonicInit with locked := 2 } 1 sonicUnitCostWei = none := by decide
example : sonicAcceptOwner sonicInit 0 = none := by decide
end LeanVerify
