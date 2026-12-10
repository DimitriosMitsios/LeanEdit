import Challenge.Definitions.SPEC_SECONDARY_SPECS_Correctness_Editing

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/Editing.lean:12-19"
section
namespace LeanEditSpec
/--PRIMARY SPEC
Adding the same positive number of spaces to the start of every line, then removing
them, restores the entire original text, including blank lines and line breaks at the
end. Adding zero spaces changes nothing.
-/
def indentation_preserves_text : Prop :=
  indent_roundtrip ∧
  indent_zero
end LeanEditSpec
end
