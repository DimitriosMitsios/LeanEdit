import Challenge.Definitions.SPEC_SECONDARY_SPECS_Privacy_FilePrivacy

-- copied from "SPEC/SPECS_FOR_HUMANS/Privacy/FilePrivacy.lean:38-49"
section
namespace LeanEditSpec
/--PRIMARY SPEC
Enabled settings saving supplies only four choices for saving: whether to save settings,
whether long lines wrap on screen, whether to show status information, and text size.
Document text, copied text, searches and file locations are excluded. The settings
checks accept only the designated settings-file location under the supplied user folder
and valid settings in the app's exact storage format. This proof assumes the separate
software that accesses files works correctly.
-/
def preferences_content_and_location : Prop :=
  preferences_payload_only ∧
  preferences_path_fixed ∧
  preferences_payload_valid
end LeanEditSpec
end
