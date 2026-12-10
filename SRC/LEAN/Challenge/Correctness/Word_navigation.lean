import Init.Data.ByteArray.Lemmas
import Init.Data.String.Lemmas
import Challenge.Definitions.SPEC_SPECS_FOR_HUMANS_Correctness_Navigation

-- statement from "PROOF/Navigation.lean:67-69"
section
namespace LeanEditProofs
/-- When working out a move by one word, the result stays within the text: a forward move lands between the starting point and the end, a backward move between the beginning and the starting point (endpoints allowed); a starting point beyond the text counts as the end. This holds whatever the native word-character test answers; it says nothing about recognising words. -/
theorem word_navigation_safety : LeanEditSpec.word_navigation_safety := sorry
end LeanEditProofs
end
