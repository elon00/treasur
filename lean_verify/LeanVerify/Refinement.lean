import LeanVerify.Correctness
namespace LeanVerify
def treasurInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (treasurMint treasurInit 2 (2 * treasurUnitCostWei)).isSome = true := by decide
example : treasurMint { treasurInit with locked := 2 } 1 treasurUnitCostWei = none := by decide
example : treasurAcceptOwner treasurInit 0 = none := by decide
end LeanVerify
