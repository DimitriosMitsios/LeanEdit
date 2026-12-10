import Challenge.Definitions.CODE_LeanEdit
import Challenge.Definitions.SPEC_SECONDARY_SPECS_Stability_Resources

-- copied from "SPEC/SPECS_FOR_HUMANS/Stability/Resources.lean:15-23"
section
namespace LeanEditSpec
/--PRIMARY SPEC
The file check rejects anything not marked as an ordinary data file, such as a folder or
a connection carrying information between programs. It also rejects any reported size
above the file limit, whether Local mode is on or off. This guarantee relies on the
supplied file information being accurate.
-/
def file_admission_safety : Prop :=
  oversized_file_rejected ∧
  special_file_rejected
end LeanEditSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Stability/Resources.lean:25-34"
section
namespace LeanEditSpec
/--PRIMARY SPEC
When storing results from Shell (running typed instructions), an addition that would
exceed the size limit is rejected before being added. Every accepted addition preserves
all earlier information exactly, adds the new information in order, and keeps the
combined size within the limit.
-/
def bounded_shell_output : Prop :=
  bounded_append_rejects ∧
  bounded_append_content ∧
  bounded_append_size
end LeanEditSpec
end

-- copied from "SPEC/SPECS_FOR_HUMANS/Stability/Resources.lean:36-44"
section
namespace LeanEditSpec
/--PRIMARY SPEC
If the value supplied to a size or usage check exceeds its limit, the check returns an
error without running the operation it controls. It does not measure or reserve
available computer memory.
-/
def budget_rejects_without_effects : Prop :=
  ∀ {α : Type} (used limit : Nat)
    (body : IO α) (_h : limit < used),
    withBudget used limit body = throw budgetError
end LeanEditSpec
end
