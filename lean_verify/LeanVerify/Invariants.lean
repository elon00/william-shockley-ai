import LeanVerify.Transitions
namespace LeanVerify
def william_shockley_aiCurvePrice (supply : Nat) : Nat :=
  william_shockley_aiInitialPrice + william_shockley_aiSlope * supply
end LeanVerify
