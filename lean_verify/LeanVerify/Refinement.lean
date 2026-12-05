import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_nft_fractional_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_nft_fractional_aiMint ethmumbai_nft_fractional_aiInit 2 (2 * ethmumbai_nft_fractional_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_nft_fractional_aiMint { ethmumbai_nft_fractional_aiInit with locked := 2 } 1 ethmumbai_nft_fractional_aiUnitCostWei = none := by decide
example : ethmumbai_nft_fractional_aiAcceptOwner ethmumbai_nft_fractional_aiInit 0 = none := by decide
end LeanVerify
