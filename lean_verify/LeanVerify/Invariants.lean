import LeanVerify.Transitions
namespace LeanVerify
def bch_conway_invariant_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_conway_invariant_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
