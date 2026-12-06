import LeanVerify.Correctness
namespace LeanVerify
def mikhail_lomonosov_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (mikhail_lomonosov_aiDisburse mikhail_lomonosov_aiInitReserve 7 200).isSome = true := by decide
example : mikhail_lomonosov_aiDisburse mikhail_lomonosov_aiInitReserve 9 200 = none := by decide
example : mikhail_lomonosov_aiDisburse mikhail_lomonosov_aiInitReserve 7 600 = none := by decide
end LeanVerify
