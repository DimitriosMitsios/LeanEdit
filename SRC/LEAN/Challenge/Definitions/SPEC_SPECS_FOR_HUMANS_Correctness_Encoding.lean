import Challenge.Definitions.SPEC_SECONDARY_SPECS_Correctness_Encoding

-- copied from "SPEC/SPECS_FOR_HUMANS/Correctness/Encoding.lean:12-21"
section
namespace LeanEditSpec
/--PRIMARY SPEC
After an edit, text is prepared for saving in UTF-8 (a standard text-file format), using
the document's selected type of line break. If the optional format label is on, exactly
the standard three-byte label comes first; if off, no label is added. A byte is a unit
of file size.
-/
def edited_file_format : Prop :=
  changed_bom_encoding ∧
  changed_no_bom_encoding ∧
  changed_bom_prefix
end LeanEditSpec
end
