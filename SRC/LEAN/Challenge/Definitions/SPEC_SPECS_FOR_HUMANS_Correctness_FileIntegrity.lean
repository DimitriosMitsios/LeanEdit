import Challenge.Definitions.CODE_LeanEdit
import Challenge.Definitions.SPEC_SECONDARY_SPECS_Correctness_FileIntegrity

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/FileIntegrity.lean:23-31"
section
namespace LeanEditSpec
/--PRIMARY SPEC
Once file contents have been successfully interpreted as a document, preparing it for
saving without edits reproduces those contents exactly. Interpreting the prepared
contents again at the same file location returns the same document. These steps do not
guarantee that actual file reads or writes succeed.
-/
def unedited_document_roundtrip : Prop :=
  loaded_unchanged_bytes ∧
  unchanged_reload_io
end LeanEditSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/FileIntegrity.lean:33-39"
section
namespace LeanEditSpec
/--PRIMARY SPEC
When interpreting file contents as text, the app rejects anything that breaks the rules
of UTF-8, the standard text-file format it uses.
-/
def invalid_utf8_rejected : Prop :=
  ∀ (bytes : ByteArray) (_h : ¬ bytes.IsValidUTF8),
    String.fromUTF8? bytes = none
end LeanEditSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/FileIntegrity.lean:41-47"
section
namespace LeanEditSpec
/--PRIMARY SPEC
When there is no input file, the document reader creates an empty document with the
requested file location.
-/
def absent_document_is_empty : Prop :=
  ∀ (path : String),
    decodeDocument path none = pure ({path} : Document)
end LeanEditSpec
end
