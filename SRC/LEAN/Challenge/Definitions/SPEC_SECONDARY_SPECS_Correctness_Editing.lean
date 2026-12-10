import Challenge.Definitions.CODE_LeanEdit

-- copied from "SPEC/SECONDARY_SPECS/Correctness/Editing.lean:27-33"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Adding the same number of spaces (one or more) at the start of every line, then removing
them, restores the original text, including blank lines and line breaks at the end.
-/
def indent_roundtrip : Prop :=
  ∀ (text : String) (n : Nat) (_hn : 0 < n),
    indentText (indentText text (n : Int)) (-(n : Int)) = text
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Correctness/Editing.lean:35-40"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Asking to add zero spaces at the start of each line leaves the text unchanged.
-/
def indent_zero : Prop :=
  ∀ (text : String),
    indentText text 0 = text
end LeanEditSpec
end
