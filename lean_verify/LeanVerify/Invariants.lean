import LeanVerify.Transitions
namespace LeanVerify
def capek_universal_workerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= capek_universal_workerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
