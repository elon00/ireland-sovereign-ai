import LeanVerify.Correctness
namespace LeanVerify
def ireland_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (ireland_sovereign_aiExecute ireland_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : ireland_sovereign_aiExecute ireland_sovereign_aiInitNode 101 5 false = none := by decide
example : ireland_sovereign_aiExecute { ireland_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
