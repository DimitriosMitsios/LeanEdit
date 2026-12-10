import Challenge.Definitions.CODE_LeanEdit

-- copied from "SPEC/SECONDARY_SPECS/Stability/Resources.lean:11-19"
section
namespace LeanEditSpec
/--SECONDARY SPEC
The Lean function exported for native file IO uses exactly this file policy after
converting the machine-sized length to a natural number. Native callers and metadata
remain trusted.
-/
def native_file_policy_connection : Prop :=
  ∀ (localOnly volumeLocal regular : Bool) (size : USize),
    nativeFileAllowed localOnly volumeLocal regular size =
      fileAllowed localOnly volumeLocal regular size.toNat
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Stability/Resources.lean:22-29"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Every file request accepted by the policy has a size at or below the configured file
limit.
-/
def admitted_file_size : Prop :=
  ∀ (localOnly volumeLocal regular : Bool) (size : Nat)
    (_h : fileAllowed localOnly volumeLocal regular size = true),
    size ≤ maxFileBytes
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Stability/Resources.lean:32-38"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Every file request accepted by the policy is marked as a regular file.
-/
def admitted_file_regular : Prop :=
  ∀ (localOnly volumeLocal regular : Bool) (size : Nat)
    (_h : fileAllowed localOnly volumeLocal regular size = true),
    regular = true
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Stability/Resources.lean:50-57"
section
namespace LeanEditSpec
/--SECONDARY SPEC
If a combined existing size and extra size fit the budget, each nonnegative component
also fits it.
-/
def admitted_sum_bounds : Prop :=
  ∀ (used extra limit : Nat)
    (_h : admitted (used+extra) limit = true),
    used ≤ limit ∧ extra ≤ limit
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Stability/Resources.lean:60-67"
section
namespace LeanEditSpec
/--SECONDARY SPEC
A request within its budget runs exactly the supplied IO action; the gate itself does
not change that action.
-/
def budget_accepts : Prop :=
  ∀ {α : Type} (used limit : Nat) (body : IO α)
    (_h : used ≤ limit),
    withBudget used limit body = body
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Stability/Resources.lean:69-76"
section
namespace LeanEditSpec
/--SECONDARY SPEC
The file-size check rejects any file larger than its allowed limit, whether Local mode
is on or off.
-/
def oversized_file_rejected : Prop :=
  ∀ (localOnly volumeLocal regular : Bool) (size : Nat)
    (_h : maxFileBytes < size),
    fileAllowed localOnly volumeLocal regular size = false
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Stability/Resources.lean:78-84"
section
namespace LeanEditSpec
/--SECONDARY SPEC
The file check refuses anything not identified as an ordinary file containing saved
data, such as a folder or a direct connection carrying information between programs.
-/
def special_file_rejected : Prop :=
  ∀ (localOnly volumeLocal : Bool) (size : Nat),
    fileAllowed localOnly volumeLocal false size = false
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Stability/Resources.lean:86-94"
section
namespace LeanEditSpec
/--SECONDARY SPEC
When collecting results from Shell (the feature for running typed instructions), the app
refuses the next piece of information before adding it if the combined results would
exceed the size limit.
-/
def bounded_append_rejects : Prop :=
  ∀ (limit : Nat) (buffer : BoundedBytes limit) (chunk : ByteArray)
    (_h : limit < buffer.data.size + chunk.size),
    appendBounded buffer chunk = .error "Shell output exceeded 1 MiB; command stopped."
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Stability/Resources.lean:96-103"
section
namespace LeanEditSpec
/--SECONDARY SPEC
When more results from a Shell instruction are accepted, all earlier information stays
exactly the same and the new information is added at the end.
-/
def bounded_append_content : Prop :=
  ∀ (limit : Nat) (buffer out : BoundedBytes limit) (chunk : ByteArray)
    (_h : appendBounded buffer chunk = .ok out),
    out.data = buffer.data ++ chunk
end LeanEditSpec
end

-- copied from "SPEC/SECONDARY_SPECS/Stability/Resources.lean:105-112"
section
namespace LeanEditSpec
/--SECONDARY SPEC
Whenever more results from a Shell instruction are accepted, their combined size stays
within the allowed limit.
-/
def bounded_append_size : Prop :=
  ∀ (limit : Nat) (buffer out : BoundedBytes limit) (chunk : ByteArray)
    (_h : appendBounded buffer chunk = .ok out),
    buffer.data.size + chunk.size ≤ limit
end LeanEditSpec
end
