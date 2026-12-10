import Std
import Init.Data.ByteArray.Lemmas

-- copied from "CODE/LeanEdit.lean:15-15"
section
@[extern "editor_is_word"] opaque isWordChar (codepoint : UInt32) : Bool
end

-- copied from "CODE/LeanEdit.lean:18-18"
section
def maxFileBytes : Nat := 16 * 1024 * 1024
end

-- copied from "CODE/LeanEdit.lean:30-30"
section
def admitted (used limit : Nat) : Bool := decide (used ≤ limit)
end

-- copied from "CODE/LeanEdit.lean:31-31"
section
def budgetError : IO.Error := IO.userError "Resource limit exceeded. Your existing document has been kept."
end

-- copied from "CODE/LeanEdit.lean:32-32"
section
def localError : IO.Error := IO.userError "Local mode blocks this export. Change Preferences > Local mode to allow it."
end

-- copied from "CODE/LeanEdit.lean:33-34"
section
def withBudget {α : Type} (used limit : Nat) (body : IO α) : IO α :=
  if admitted used limit then body else throw budgetError
end

-- copied from "CODE/LeanEdit.lean:36-37"
section
def withExport {α : Type} (localOnly : Bool) (body : IO α) : IO α :=
  if localOnly then throw localError else body
end

-- copied from "CODE/LeanEdit.lean:39-40"
section
def fileAllowed (localOnly volumeLocal regular : Bool) (size : Nat) : Bool :=
  regular && (!localOnly || volumeLocal) && admitted size maxFileBytes
end

-- copied from "CODE/LeanEdit.lean:42-43"
section
def nativeFileAllowed (localOnly volumeLocal regular : Bool)
    (size : USize) : Bool := fileAllowed localOnly volumeLocal regular size.toNat
end

-- copied from "CODE/LeanEdit.lean:46-48"
section
inductive FileWriteKind where
  | document | preferences | other
  deriving DecidableEq, BEq
end

-- copied from "CODE/LeanEdit.lean:50-54"
section
def writeAllowed (kind : FileWriteKind) (userSave preferencesOn : Bool) : Bool :=
  match kind with
  | .document => userSave
  | .preferences => preferencesOn
  | .other => false
end

-- copied from "CODE/LeanEdit.lean:56-59"
section
def writeKindTag : FileWriteKind → UInt8
  | .document => 0
  | .preferences => 1
  | .other => 2
end

-- copied from "CODE/LeanEdit.lean:61-65"
section
def nativeWriteAllowed (kind : UInt8)
    (userSave preferencesOn : Bool) : Bool :=
  if kind == 0 then writeAllowed .document userSave preferencesOn
  else if kind == 1 then writeAllowed .preferences userSave preferencesOn
  else false
end

-- copied from "CODE/LeanEdit.lean:85-85"
section
def spaces (n : Nat) : String := String.ofList (List.replicate n ' ')
end

-- copied from "CODE/LeanEdit.lean:86-86"
section
def join (xs : List String) (sep := "\n") : String := String.intercalate sep xs
end

-- copied from "CODE/LeanEdit.lean:89-89"
section
def charSlice (s : String) (a b : Nat) : String := String.ofList ((s.toList.drop a).take (b-a))
end

-- copied from "CODE/LeanEdit.lean:93-98"
section
structure Preferences where
  saveFile : Bool := true
  wrapLines : Bool := false
  showStatus : Bool := true
  fontSize : Nat := 13
  deriving Inhabited, BEq
end

-- copied from "CODE/LeanEdit.lean:102-102"
section
def preferenceBit (b : Bool) : String := if b then "1" else "0"
end

-- copied from "CODE/LeanEdit.lean:103-106"
section
def encodePreferences (p : Preferences) : ByteArray :=
  ("LeanEdit preferences v1\nsave=" ++ preferenceBit p.saveFile ++
   "\nwrap=" ++ preferenceBit p.wrapLines ++ "\nstatus=" ++ preferenceBit p.showStatus ++
   "\nfont=" ++ toString (max 6 (min 48 p.fontSize)) ++ "\n").toUTF8
end

-- copied from "CODE/LeanEdit.lean:108-124"
section
def decodePreferences (bytes : ByteArray) : Except String Preferences := do
  let some value := String.fromUTF8? bytes | throw "Preferences are not valid UTF-8."
  let fields := value.splitOn "\n"
  if fields.length != 6 || fields[0]? != some "LeanEdit preferences v1" || fields[5]? != some "" then
    throw "Unrecognized preferences file. Defaults are being used."
  let get (index : Nat) (keyPrefix : String) : Except String String := do
    let value := fields[index]?.getD ""
    if !value.startsWith keyPrefix then throw "Invalid preference key."
    return (value.drop keyPrefix.length).toString
  let bit (value : String) : Except String Bool :=
    if value == "1" then .ok true else if value == "0" then .ok false else .error "Invalid preference flag."
  let saveFile ← bit (← get 1 "save=")
  let wrapLines ← bit (← get 2 "wrap=")
  let showStatus ← bit (← get 3 "status=")
  let some fontSize := (← get 4 "font=").toNat? | throw "Invalid font size."
  if fontSize < 6 || 48 < fontSize then throw "Font size is outside the supported range."
  return {saveFile,wrapLines,showStatus,fontSize}
end

-- copied from "CODE/LeanEdit.lean:126-127"
section
def preferencesFilePath (home : String) : String :=
  ((System.FilePath.mk home) / "Library/Preferences/local.productivity.LeanEdit.preferences").toString
end

-- copied from "CODE/LeanEdit.lean:129-130"
section
def preferencesPathAllowed (path home : String) : Bool :=
  path == preferencesFilePath home
end

-- copied from "CODE/LeanEdit.lean:132-135"
section
def preferencesPayloadAllowed (bytes : ByteArray) : Bool :=
  match decodePreferences bytes with
  | .ok p => bytes == encodePreferences p
  | .error _ => false
end

-- copied from "CODE/LeanEdit.lean:143-144"
section
def persistPreferencesWith (enabled : Bool) (p : Preferences) (writer : ByteArray → IO Unit) : IO Unit :=
  if enabled then writer (encodePreferences p) else pure ()
end

-- copied from "CODE/LeanEdit.lean:168-174"
section
structure Document where
  path : String := ""
  text : String := ""
  original : Option ByteArray := none
  newline : String := "\n"
  bom : Bool := false
  deriving Inhabited
end

-- copied from "CODE/LeanEdit.lean:185-194"
section
def decodeDocumentData (path : String) (raw : Option ByteArray) : Except String Document := do
  match raw with
  | none => return {path}
  | some bytes =>
    let bom := bytes.size ≥ 3 && bytes[0]! == 239 && bytes[1]! == 187 && bytes[2]! == 191
    let content := if bom then bytes.extract 3 bytes.size else bytes
    let some value := String.fromUTF8? content | throw "This file is not valid UTF-8. Nothing was changed."
    let rest := value.dropWhile (fun c => c != '\r' && c != '\n')
    let newline := if rest.startsWith "\r\n" then "\r\n" else if rest.startsWith '\r' then "\r" else "\n"
    return {path,original:=raw,bom,newline,text:=value.replace "\r\n" "\n" |>.replace "\r" "\n"}
end

-- copied from "CODE/LeanEdit.lean:197-200"
section
def decodeDocument (path : String) (raw : Option ByteArray) : IO Document :=
  match decodeDocumentData path raw with
  | .ok doc => pure doc
  | .error message => throw <| IO.userError message
end

-- copied from "CODE/LeanEdit.lean:207-209"
section
def encodeDocument (doc : Document) (text : String) : ByteArray :=
  if text == doc.text then doc.original.getD text.toUTF8
  else ((if doc.bom then "\uFEFF" else "") ++ text.replace "\n" doc.newline).toUTF8
end

-- copied from "CODE/LeanEdit.lean:213-219"
section
def prepareSave (doc : Document) (text path : String) : Except String (ByteArray × Document) :=
  let bytes := encodeDocument doc text
  match decodeDocumentData path (some bytes) with
  | .error message => .error message
  | .ok saved =>
    if saved.text = text then .ok (bytes, saved)
    else .error "Saving would change the text when reopened (a leading BOM or carriage return). Nothing was written."
end

-- copied from "CODE/LeanEdit.lean:269-276"
section
def wordBoundaryBy (isWord : Char → Bool) (text : String) (offset : Nat)
    (forward : Bool) : Nat :=
  let chars := text.toList
  let start := min offset chars.length
  if forward then
    chars.length - (((chars.drop start).dropWhile isWord).dropWhile (fun c => !isWord c)).length
  else
    (((chars.take start).reverse.dropWhile (fun c => !isWord c)).dropWhile isWord).length
end

-- copied from "CODE/LeanEdit.lean:278-279"
section
def wordBoundary (text : String) (offset : Nat) (forward := false) : Nat :=
  wordBoundaryBy (fun c => isWordChar c.val) text offset forward
end

-- copied from "CODE/LeanEdit.lean:281-285"
section
def indentLine (line : String) (amount : Int) : String :=
  if amount == 0 then line
  else if amount > 0 then spaces amount.toNat ++ line
  else if line.startsWith '\t' then charSlice line 1 line.length
  else charSlice line (min amount.natAbs (line.toList.takeWhile (· == ' ')).length) line.length
end

-- copied from "CODE/LeanEdit.lean:287-288"
section
def indentText (s : String) (amount : Int) : String :=
  join <| ((s.split '\n').toList.map (·.copy)).map (fun line => indentLine line amount)
end

-- copied from "CODE/LeanEdit.lean:480-481"
section
def clipboardRoute {α : Type} (localOnly : Bool) (privateAction systemAction : IO α) : IO α :=
  if localOnly then privateAction else systemAction
end

-- copied from "CODE/LeanEdit.lean:735-737"
section
structure BoundedBytes (limit : Nat) where
  data : ByteArray
  within : data.size ≤ limit
end

-- copied from "CODE/LeanEdit.lean:739-743"
section
def appendBounded {limit : Nat} (buffer : BoundedBytes limit) (chunk : ByteArray) :
    Except String (BoundedBytes limit) :=
  if h : buffer.data.size + chunk.size ≤ limit then
    .ok ⟨buffer.data ++ chunk, by simpa only [ByteArray.size_append] using h⟩
  else .error "Shell output exceeded 1 MiB; command stopped."
end
