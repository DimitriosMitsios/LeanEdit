import Challenge.Definitions.SPEC_SECONDARY_SPECS_Correctness_SaveSafety

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/SaveSafety.lean:26-34"
section
namespace LeanEditSpec
/--PRIMARY SPEC
For a new document with no recorded original file, an unused destination at its own file
location passes the conflict check. Explicit replacement permission bypasses that check
at any destination. Neither result guarantees a successful save: size limits and
file-access checks may still fail.
-/
def save_conflict_admission : Prop :=
  new_file_allowed ∧
  explicit_overwrite_allowed
end LeanEditSpec
end
