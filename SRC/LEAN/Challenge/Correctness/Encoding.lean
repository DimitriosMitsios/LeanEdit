import Init.Data.ByteArray.Lemmas
import Init.Data.String.Lemmas
import Challenge.Definitions.SPEC_SECONDARY_SPECS_Correctness_Encoding

-- statement from "PROOF/Encoding.lean:25-29"
section
namespace LeanEditProofs
/-- When edited text (different from the loaded text) is prepared for saving with the UTF-8 format label on, the result is exactly three bytes larger than the UTF-8 encoding of the text with the document's line breaks. -/
theorem changed_bom_size : LeanEditSpec.changed_bom_size := sorry
end LeanEditProofs
end
