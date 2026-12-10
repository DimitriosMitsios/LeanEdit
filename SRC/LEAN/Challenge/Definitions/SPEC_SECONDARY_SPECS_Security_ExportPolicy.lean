import Challenge.Definitions.CODE_LeanEdit

-- copied from "SPEC/SECONDARY_SPECS/Security/ExportPolicy.lean:12-19"
section
namespace LeanEditSpec
/--SECONDARY SPEC
An accepted Local-mode file request has volumeLocal true in its supplied metadata. This
does not verify the accuracy of native metadata or prove network isolation.
-/
def admitted_file_is_local : Prop :=
  ∀ (volumeLocal regular : Bool) (size : Nat)
    (_h : fileAllowed true volumeLocal regular size = true),
    volumeLocal = true
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Security/ExportPolicy.lean:21-27"
section
namespace LeanEditSpec
/--SECONDARY SPEC
The general Local-mode export gate returns an error without executing the supplied IO
action.
-/
def local_export_rejected : Prop :=
  ∀ {α : Type} (body : IO α),
    withExport true body = throw localError
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Security/ExportPolicy.lean:29-35"
section
namespace LeanEditSpec
/--SECONDARY SPEC
When Local mode is disabled, the export gate passes through the supplied IO action
unchanged.
-/
def unrestricted_export : Prop :=
  ∀ {α : Type} (body : IO α),
    withExport false body = body
end LeanEditSpec
end
