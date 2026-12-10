import Init.Data.ByteArray.Lemmas
import Init.Data.String.Lemmas
import Challenge.Definitions.SPEC_SECONDARY_SPECS_Correctness_Navigation

-- statement from "PROOF/Navigation.lean:19-23"
section
namespace LeanEditProofs
/-- Taking the characters between two positions of a text never gives more characters than the distance between those positions. -/
theorem slice_bounded : LeanEditSpec.slice_bounded := sorry
end LeanEditProofs
end

-- statement from "PROOF/Navigation.lean:25-29"
section
namespace LeanEditProofs
/-- Taking the characters between two positions of a text never gives more characters than the text itself has. -/
theorem slice_no_growth : LeanEditSpec.slice_no_growth := sorry
end LeanEditProofs
end

-- statement from "PROOF/Navigation.lean:31-34"
section
namespace LeanEditProofs
/-- Taking the characters between two positions gives an empty text when the end position is at or before the start position. -/
theorem slice_reversed_empty : LeanEditSpec.slice_reversed_empty := sorry
end LeanEditProofs
end
