import Challenge.Definitions.CODE_LeanEdit

-- copied from "SPEC/SPECS_FOR_HUMANS/Security/ExportPolicy.lean:22-29"
section
namespace LeanEditSpec
/--PRIMARY SPEC
With Local mode on (the setting for limiting sharing), the file check rejects storage
whose supplied information marks it as non-local, such as a network drive. Native code
must supply accurate information; this is not a proof of complete network isolation.
-/
def remote_file_rejected : Prop :=
  ∀ (regular : Bool) (size : Nat),
    fileAllowed true false regular size = false
end LeanEditSpec
end
