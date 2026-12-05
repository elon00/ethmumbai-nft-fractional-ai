import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_nft_fractional_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_nft_fractional_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
