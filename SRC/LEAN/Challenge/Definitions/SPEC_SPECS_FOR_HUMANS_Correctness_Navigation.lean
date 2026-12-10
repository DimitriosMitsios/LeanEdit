import Challenge.Definitions.SPEC_SECONDARY_SPECS_Correctness_Navigation

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/Navigation.lean:12-22"
section
namespace LeanEditSpec
/--PRIMARY SPEC
When calculating a word move, the result stays within the text: forward results are
between the starting point and the end; backward results are between the beginning and
the starting point. Endpoints are allowed. A starting point beyond the text is treated
as the end. This proves where the result can lie and its direction, not correct
recognition of words or actual on-screen movement.
-/
def word_navigation_safety : Prop :=
  word_navigation_bounded ∧
  word_forward_bounds ∧
  word_backward_bounds
end LeanEditSpec
end
