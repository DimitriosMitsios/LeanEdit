import Challenge.Definitions.CODE_LeanEdit
import Challenge.Definitions.SPEC_SECONDARY_SPECS_Correctness_Definitions

-- copied from "SPEC/SECONDARY_SPECS/Correctness/SaveSafety.lean:71-77"
section
namespace LeanEditSpec
/--SECONDARY SPEC
A new document with no original file passes the conflict check at its chosen location if
no file already exists there. Other checks can still stop the save.
-/
def new_file_allowed : Prop :=
  ∀ (doc : Document) (_horiginal : doc.original = none),
    saveConflict doc doc.path none false = false
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Correctness/SaveSafety.lean:79-85"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Allowing replacement skips the conflict check. A size limit or a problem accessing the
file can still stop the save.
-/
def explicit_overwrite_allowed : Prop :=
  ∀ (doc : Document) (path : String) (existing : Option ByteArray),
    saveConflict doc path existing true = false
end LeanEditSpec
end
