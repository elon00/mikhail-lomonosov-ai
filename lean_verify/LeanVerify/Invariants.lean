import LeanVerify.Transitions
namespace LeanVerify
def mikhail_lomonosov_aiCurvePrice (supply : Nat) : Nat :=
  mikhail_lomonosov_aiInitialPrice + mikhail_lomonosov_aiSlope * supply
end LeanVerify
