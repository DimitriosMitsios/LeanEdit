import Challenge.Definitions.CODE_LeanEdit

-- copied from "SPEC/SECONDARY_SPECS/Privacy/Clipboard.lean:12-17"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Local-mode clipboard operations execute only the supplied in-app action; the supplied
operating-system action is absent from the computation.
-/
def local_clipboard_route : Prop :=
  ∀ {α : Type} (privateAction systemAction : IO α), clipboardRoute true privateAction systemAction = privateAction
end LeanEditSpec
end
