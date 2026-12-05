import LeanVerify.Transitions
namespace LeanVerify
def hydra_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hydra_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
