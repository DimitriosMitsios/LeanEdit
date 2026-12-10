import Challenge.Definitions.CODE_LeanEdit

-- copied from "SPEC/SECONDARY_SPECS/Correctness/FileIntegrity.lean:52-59"
section
namespace LeanEditSpec
/--SECONDARY SPEC
An unchanged document that has no recorded original file encodes as the UTF-8 bytes of
its text.
-/
def unchanged_without_original : Prop :=
  ∀ (doc : Document)
    (_h : doc.original = none),
    encodeDocument doc doc.text = doc.text.toUTF8
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Correctness/FileIntegrity.lean:62-68"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Turning any Lean string into UTF-8 bytes and decoding those bytes recovers the same
string.
-/
def utf8_roundtrip : Prop :=
  ∀ (text : String),
    String.fromUTF8? text.toUTF8 = some text
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Correctness/FileIntegrity.lean:87-92"
section
namespace LeanEditSpec
/--SECONDARY SPEC
The accepted saved document records precisely the bytes being passed to the writer,
which connects the later unchanged-file assumption to the actual save payload.
-/
def prepared_save_remembers_bytes : Prop :=
  ∀ (doc : Document) (text path : String) (bytes : ByteArray) (saved : Document), prepareSave doc text path = .ok (bytes, saved) → saved.original = some bytes
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Correctness/FileIntegrity.lean:111-118"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Once the app has successfully interpreted a file's contents as a document, preparing it
for saving without edits reproduces the original file contents exactly.
-/
def loaded_unchanged_bytes : Prop :=
  ∀ (path : String) (raw : ByteArray) (doc : Document)
    (_h : decodeDocumentData path (some raw) = .ok doc),
    encodeDocument doc doc.text = raw
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Correctness/FileIntegrity.lean:120-128"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Once the app has successfully interpreted a file, preparing that document for saving and
interpreting the prepared contents again without edits restores the same document. These
steps are guaranteed; reading or writing the actual file may still fail.
-/
def unchanged_reload_io : Prop :=
  ∀ (path : String) (raw : ByteArray) (doc : Document)
    (_h : decodeDocumentData path (some raw) = .ok doc),
    decodeDocument path (some (encodeDocument doc doc.text)) = pure doc
end LeanEditSpec
end
