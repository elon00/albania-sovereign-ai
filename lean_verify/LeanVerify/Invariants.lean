import LeanVerify.Transitions
namespace LeanVerify
def albania_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= albania_sovereign_aiQuotaCap
end LeanVerify
