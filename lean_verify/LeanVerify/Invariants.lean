import LeanVerify.Transitions
namespace LeanVerify
def georgia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= georgia_sovereign_aiQuotaCap
end LeanVerify
