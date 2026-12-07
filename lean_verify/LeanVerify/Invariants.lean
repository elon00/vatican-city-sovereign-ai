import LeanVerify.Transitions
namespace LeanVerify
def vatican_city_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= vatican_city_sovereign_aiQuotaCap
end LeanVerify
