-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Combinatorics.PopStack.PopStackSimple

open D5.S3.Combinatorics
open D5.S3.Combinatorics.PopStack

theorem wishpool_solution : wishpool_target_prop := by
  have hOccurs (σ q : List ℕ) :
      CioniFerrariSmithPopStack.Occurs σ q ↔ PopStackDefs.Occurs σ q := by
    simp [CioniFerrariSmithPopStack.Occurs, PopStackDefs.Occurs, ArrowWilfDefs.Contains]
  simpa only [wishpool_target_prop, PopStackDefs.claim,
    CioniFerrariSmithPopStack.simples, PopStackDefs.simples,
    CioniFerrariSmithPopStack.InC, PopStackDefs.InC,
    CioniFerrariSmithPopStack.basis, PopStackDefs.basis,
    CioniFerrariSmithPopStack.IsSimple, PopStackDefs.IsSimple,
    hOccurs] using PopStackSimple.result
