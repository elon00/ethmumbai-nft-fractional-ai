-- Grounded in ethmumbai-nft-fractional-ai (contracts/EMFRACProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_nft_fractional_aiUnitCostWei : Nat := 100000
def ethmumbai_nft_fractional_aiMaxCap : Nat := 10000
def ethmumbai_nft_fractional_aiDecimals : Nat := 9
inductive EthmumbaiNftFractionalAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
