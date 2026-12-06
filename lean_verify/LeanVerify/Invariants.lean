import LeanVerify.Transitions
namespace LeanVerify
def ireland_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= ireland_sovereign_aiQuotaCap
end LeanVerify
