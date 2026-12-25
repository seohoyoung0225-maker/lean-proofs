import Init

namespace PvsNP

/-- A bit is a Boolean value. -/
abbrev Bit := Bool

/-- A finite binary string. -/
abbrev Input := List Bit

/-- A language is a set of finite binary strings. -/
abbrev Language := Input → Prop

/-- A certificate is a finite binary string. -/
abbrev Certificate := List Bit

/-- A verifier takes an input and a certificate. -/
abbrev Verifier := Input → Certificate → Bool

/-- An input is accepted if some certificate is accepted. -/
def AcceptsWithCertificate
    (V : Verifier) (x : Input) : Prop :=
  ∃ w : Certificate, V x w = true

/-- Logical correctness of a verifier. -/
def CorrectVerifier
    (L : Language) (V : Verifier) : Prop :=
  ∀ x : Input,
    L x ↔ AcceptsWithCertificate V x

end PvsNP
