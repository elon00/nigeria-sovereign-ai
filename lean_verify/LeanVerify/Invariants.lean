import LeanVerify.Transitions
namespace LeanVerify
def nigeria_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= nigeria_sovereign_aiQuotaCap
end LeanVerify
