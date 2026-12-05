import LeanVerify.Transitions
namespace LeanVerify
def chronos_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chronos_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
