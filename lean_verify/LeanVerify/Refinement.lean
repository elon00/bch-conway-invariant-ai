import LeanVerify.Correctness
namespace LeanVerify
def bch_conway_invariant_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_conway_invariant_aiMint bch_conway_invariant_aiInit 2 (2 * bch_conway_invariant_aiUnitCostWei)).isSome = true := by decide
example : bch_conway_invariant_aiMint { bch_conway_invariant_aiInit with locked := 2 } 1 bch_conway_invariant_aiUnitCostWei = none := by decide
example : bch_conway_invariant_aiAcceptOwner bch_conway_invariant_aiInit 0 = none := by decide
end LeanVerify
