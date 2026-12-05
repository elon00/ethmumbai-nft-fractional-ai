import LeanVerify.State
namespace LeanVerify
def ethmumbai_nft_fractional_aiMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * ethmumbai_nft_fractional_aiUnitCostWei then none
  else if st.totalSupply + amount > ethmumbai_nft_fractional_aiMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def ethmumbai_nft_fractional_aiAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
