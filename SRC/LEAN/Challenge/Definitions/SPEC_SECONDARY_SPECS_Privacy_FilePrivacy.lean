import Challenge.Definitions.CODE_LeanEdit

-- copied from "SPEC/SECONDARY_SPECS/Privacy/FilePrivacy.lean:11-16"
section
namespace LeanEditSpec
/--SECONDARY SPEC
For each typed write purpose, the policy exported to the C writer agrees with the Lean
write policy. The native writer calls it before opening a writable file.
-/
def native_write_policy_connection : Prop :=
  ∀ (kind : FileWriteKind) (userSave preferencesOn : Bool), nativeWriteAllowed (writeKindTag kind) userSave preferencesOn = writeAllowed kind userSave preferencesOn
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Privacy/FilePrivacy.lean:19-24"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Unknown native write-purpose tags are rejected instead of being treated as permission to
write.
-/
def native_unknown_write_rejected : Prop :=
  ∀ (kind : UInt8) (userSave preferencesOn : Bool), kind ≠ 0 → kind ≠ 1 → nativeWriteAllowed kind userSave preferencesOn = false
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Privacy/FilePrivacy.lean:27-32"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Once preference persistence is OFF, the persistence function returns without invoking
its writer, for any settings and any writer.
-/
def preferences_off_no_effect : Prop :=
  ∀ (p : Preferences) (writer : ByteArray → IO Unit), persistPreferencesWith false p writer = pure ()
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Privacy/FilePrivacy.lean:35-40"
section
namespace LeanEditSpec
/--SECONDARY SPEC
The font size serialized into the preferences file is always between 6 and 48, even if a
caller supplies an out-of-range number.
-/
def preferences_font_bounded : Prop :=
  ∀ (p : Preferences), 6 ≤ max 6 (min 48 p.fontSize) ∧ max 6 (min 48 p.fontSize) ≤ 48
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Privacy/FilePrivacy.lean:84-91"
section
namespace LeanEditSpec
/--SECONDARY SPEC
When settings saving is enabled, the information sent for saving contains only four
choices: whether to save settings, whether long lines continue on the next screen line,
whether to show status information, and text size. It contains no document or copied
text, searches, or file locations.
-/
def preferences_payload_only : Prop :=
  ∀ (p : Preferences) (writer : ByteArray → IO Unit), persistPreferencesWith true p writer = writer (encodePreferences p)
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Privacy/FilePrivacy.lean:93-99"
section
namespace LeanEditSpec
/--SECONDARY SPEC
The settings-file location check accepts exactly the app's designated settings file
within the specified folder for the user's files. A different filename or location is
rejected.
-/
def preferences_path_fixed : Prop :=
  ∀ (path home : String), preferencesPathAllowed path home = true ↔ path = preferencesFilePath home
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Privacy/FilePrivacy.lean:101-107"
section
namespace LeanEditSpec
/--SECONDARY SPEC
The settings check accepts only valid app settings, written in exactly the form the app
uses. It does not accept arbitrary document text.
-/
def preferences_payload_valid : Prop :=
  ∀ (bytes : ByteArray), preferencesPayloadAllowed bytes = true →
    ∃ p, decodePreferences bytes = .ok p ∧ bytes = encodePreferences p
end LeanEditSpec
end
