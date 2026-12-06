import LeanVerify.Correctness
namespace LeanVerify
def vatican_city_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (vatican_city_sovereign_aiExecute vatican_city_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : vatican_city_sovereign_aiExecute vatican_city_sovereign_aiInitNode 101 5 false = none := by decide
example : vatican_city_sovereign_aiExecute { vatican_city_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
