-- Grounded in hyperlink-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hyperlink_kitUnitCostWei : Nat := 100000
def hyperlink_kitMaxCap : Nat := 10000
def hyperlink_kitDecimals : Nat := 18
inductive HyperlinkKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
