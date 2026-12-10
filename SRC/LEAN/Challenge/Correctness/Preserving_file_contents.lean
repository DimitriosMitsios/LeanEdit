import Init.Data.ByteArray.Lemmas
import Init.Data.String.Lemmas
import Challenge.Definitions.SPEC_SPECS_FOR_HUMANS_Correctness_FileIntegrity

-- statement from "PROOF/FileIntegrity.lean:28-31"
section
namespace LeanEditProofs
/-- When there is no input file, the document reader creates an empty document with the requested file location and default settings. -/
theorem absent_document_is_empty : LeanEditSpec.absent_document_is_empty := sorry
end LeanEditProofs
end

-- statement from "PROOF/FileIntegrity.lean:23-26"
section
namespace LeanEditProofs
/-- Decoding bytes that break the rules of UTF-8 (the standard text-file format the app uses) as text always fails instead of producing text. -/
theorem invalid_utf8_rejected : LeanEditSpec.invalid_utf8_rejected := sorry
end LeanEditProofs
end

-- statement from "PROOF/FileIntegrity.lean:197-199"
section
namespace LeanEditProofs
/-- Once file contents have been successfully interpreted as a document, preparing it for saving without edits reproduces those contents exactly, and interpreting the prepared contents again at the same file location returns the same document. Actual file reads and writes are not covered. -/
theorem unedited_document_roundtrip : LeanEditSpec.unedited_document_roundtrip := sorry
end LeanEditProofs
end
