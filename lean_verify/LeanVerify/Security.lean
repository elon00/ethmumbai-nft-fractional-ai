import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_nft_fractional_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_nft_fractional_aiMint st amt val = none := by
  simp [ethmumbai_nft_fractional_aiMint, hLock]

theorem ethmumbai_nft_fractional_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_nft_fractional_aiUnitCostWei) : ethmumbai_nft_fractional_aiMint st amt val = none := by
  unfold ethmumbai_nft_fractional_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_nft_fractional_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_nft_fractional_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_nft_fractional_aiAcceptOwner]
end LeanVerify
