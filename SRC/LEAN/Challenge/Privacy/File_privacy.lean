import Init.Data.ByteArray.Lemmas
import Init.Data.String.Lemmas
import Challenge.Definitions.SPEC_SPECS_FOR_HUMANS_Privacy_FilePrivacy

-- statement from "PROOF/FilePrivacy.lean:86-88"
section
namespace LeanEditProofs
/-- When settings saving is on, the only data handed to the settings writer is the encoding of four choices: save settings, wrap long lines, show status, and text size; no document text, copied text, searches or file locations. The location check accepts only the app's settings file under the given home folder, and the content check accepts only valid settings in the app's exact format. -/
theorem preferences_content_and_location : LeanEditSpec.preferences_content_and_location := sorry
end LeanEditProofs
end
