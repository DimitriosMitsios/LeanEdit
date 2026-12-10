import Challenge.Definitions.CODE_LeanEdit

-- copied from "SPEC/SECONDARY_SPECS/Correctness/Definitions.lean:16-21"
section
namespace LeanEditSpec
/--SECONDARY SPEC
The bytes a destination is expected to contain: the recorded original for the same path,
or no file for Save As.
-/
def expectedBytes (doc : Document) (path : String) : Option ByteArray :=
  if path == doc.path then doc.original else none
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Correctness/Definitions.lean:24-30"
section
namespace LeanEditSpec
/--SECONDARY SPEC
The specification-level conflict predicate: refuse a mismatch unless overwrite is
explicit.
-/
def saveConflict (doc : Document) (path : String)
    (existing : Option ByteArray) (overwrite : Bool) : Bool :=
  !overwrite && existing != expectedBytes doc path
end LeanEditSpec
end
