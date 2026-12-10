import Init.Data.ByteArray.Lemmas
import Init.Data.String.Lemmas
import Challenge.Definitions.SPEC_SPECS_FOR_HUMANS_Security_ExportPolicy

-- statement from "PROOF/Privacy.lean:30-33"
section
namespace LeanEditProofs
/-- With Local mode on (the setting for limiting sharing), the file check rejects every file whose supplied storage information marks it as non-local, such as a network drive, whatever its type or size. Native code must supply accurate information; this is not a proof of complete network isolation. -/
theorem remote_file_rejected : LeanEditSpec.remote_file_rejected := sorry
end LeanEditProofs
end
