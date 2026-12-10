import Init.Data.ByteArray.Lemmas
import Init.Data.String.Lemmas
import Challenge.Definitions.SPEC_SECONDARY_SPECS_Privacy_FilePrivacy

-- statement from "PROOF/FilePrivacy.lean:33-36"
section
namespace LeanEditProofs
/-- The write-permission check called by native code rejects any write-purpose code other than the two known ones (document and settings), instead of treating it as permission to write. -/
theorem native_unknown_write_rejected : LeanEditSpec.native_unknown_write_rejected := sorry
end LeanEditProofs
end

-- statement from "PROOF/FilePrivacy.lean:28-31"
section
namespace LeanEditProofs
/-- For each kind of write (document, settings, other), the write-permission check exported to the native file writer gives exactly the same answer as the app's write policy. That the native writer actually calls this check before writing is not proved here. -/
theorem native_write_policy_connection : LeanEditSpec.native_write_policy_connection := sorry
end LeanEditProofs
end

-- statement from "PROOF/FilePrivacy.lean:57-60"
section
namespace LeanEditProofs
/-- The text-size clamping used when writing the settings file always gives a value between 6 and 48, whatever size is supplied. -/
theorem preferences_font_bounded : LeanEditSpec.preferences_font_bounded := sorry
end LeanEditProofs
end

-- statement from "PROOF/FilePrivacy.lean:42-45"
section
namespace LeanEditProofs
/-- With settings saving turned off, the settings-save function does nothing: it returns without calling the file writer it was given, for any settings. -/
theorem preferences_off_no_effect : LeanEditSpec.preferences_off_no_effect := sorry
end LeanEditProofs
end
