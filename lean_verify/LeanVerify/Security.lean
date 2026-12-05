import LeanVerify.Invariants
namespace LeanVerify
theorem bch_conway_invariant_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_conway_invariant_aiMint st amt val = none := by
  simp [bch_conway_invariant_aiMint, hLock]

theorem bch_conway_invariant_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_conway_invariant_aiUnitCostWei) : bch_conway_invariant_aiMint st amt val = none := by
  unfold bch_conway_invariant_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_conway_invariant_ai_zero_owner_rejected (st : ContractState) :
    bch_conway_invariant_aiAcceptOwner st 0 = none := by
  simp [bch_conway_invariant_aiAcceptOwner]
end LeanVerify
