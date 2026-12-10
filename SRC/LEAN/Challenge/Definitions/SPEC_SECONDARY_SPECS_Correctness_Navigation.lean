import Challenge.Definitions.CODE_LeanEdit

-- copied from "SPEC/SECONDARY_SPECS/Correctness/Navigation.lean:20-25"
section
namespace LeanEditSpec
/--SECONDARY SPEC
A slice never contains more characters than the requested interval permits.
-/
def slice_bounded : Prop :=
  ∀ (text : String) (first last : Nat),
    (charSlice text first last).length ≤ last-first
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Correctness/Navigation.lean:28-33"
section
namespace LeanEditSpec
/--SECONDARY SPEC
A slice never contains more characters than the original text.
-/
def slice_no_growth : Prop :=
  ∀ (text : String) (first last : Nat),
    (charSlice text first last).length ≤ text.length
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Correctness/Navigation.lean:36-41"
section
namespace LeanEditSpec
/--SECONDARY SPEC
A slice whose end is at or before its start is the empty string.
-/
def slice_reversed_empty : Prop :=
  ∀ (text : String) (first last : Nat) (_h : last ≤ first),
    charSlice text first last = ""
end LeanEditSpec
end
