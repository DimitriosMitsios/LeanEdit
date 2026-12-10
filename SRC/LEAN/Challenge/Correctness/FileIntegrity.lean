import Init.Data.ByteArray.Lemmas
import Init.Data.String.Lemmas
import Challenge.Definitions.SPEC_SECONDARY_SPECS_Correctness_FileIntegrity

-- statement from "PROOF/FileIntegrity.lean:118-121"
section
namespace LeanEditProofs
/-- When preparing a save succeeds, the resulting document records as its original file contents exactly the bytes that are handed to the writer. -/
theorem prepared_save_remembers_bytes : LeanEditSpec.prepared_save_remembers_bytes := sorry
end LeanEditProofs
end

-- statement from "PROOF/FileIntegrity.lean:13-16"
section
namespace LeanEditProofs
/-- A document with no recorded original file contents that is saved without edits is prepared as the plain UTF-8 encoding of its text (no format label, line breaks unchanged). -/
theorem unchanged_without_original : LeanEditSpec.unchanged_without_original := sorry
end LeanEditProofs
end

-- statement from "PROOF/FileIntegrity.lean:18-21"
section
namespace LeanEditProofs
/-- Encoding any text as UTF-8 bytes and decoding those bytes again gives back exactly the same text. -/
theorem utf8_roundtrip : LeanEditSpec.utf8_roundtrip := sorry
end LeanEditProofs
end
