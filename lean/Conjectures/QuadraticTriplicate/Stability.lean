import Mathlib.FieldTheory.Finiteness
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Conjectures.QuadraticTriplicate.Basic

/-!
# Stability of quadratic maps which are almost scalar

The lemma of `results/quadratic-triplicate-functions/RADICALS.md`: a quadratic self-map `K` of a
binary space of dimension at least five with `K z ∈ {0, z}` outside fewer than a quarter of the
inputs is a scalar multiple of the identity, up to one constant on a codimension-two affine set.
-/

namespace Conjectures.QuadraticTriplicate.Stability

open Finset

variable {U M N O : Type*} [AddCommGroup U] [AddCommGroup M] [AddCommGroup N] [AddCommGroup O]

/-! ## Degrees of maps between abelian groups -/

/-- All `(k+1)`-st differences vanish. -/
def Deg : ℕ → (U → M) → Prop
  | 0, f => ∀ x y, f x = f y
  | k + 1, f => ∀ h, Deg k fun x => f (x + h) - f x

lemma Deg.const (k : ℕ) (c : M) : Deg k (fun _ : U => c) := by
  induction k generalizing c with
  | zero => exact fun _ _ => rfl
  | succ k ih => exact fun _ => by simpa using ih 0

lemma Deg.succ {k : ℕ} {f : U → M} (h : Deg k f) : Deg (k + 1) f := by
  induction k generalizing f with
  | zero =>
    intro a
    have : (fun x => f (x + a) - f x) = fun _ => 0 := by
      funext x
      rw [h (x + a) x, sub_self]
    rw [this]
    exact Deg.const 0 0
  | succ k ih => exact fun a => ih (h a)

lemma Deg.le {j k : ℕ} {f : U → M} (h : Deg j f) (jk : j ≤ k) : Deg k f := by
  induction jk with
  | refl => exact h
  | step _ ih => exact ih.succ

lemma Deg.add {k : ℕ} {f g : U → M} (hf : Deg k f) (hg : Deg k g) :
    Deg k fun x => f x + g x := by
  induction k generalizing f g with
  | zero => exact fun x y => congrArg₂ (· + ·) (hf x y) (hg x y)
  | succ k ih =>
    intro a
    have : (fun x => f (x + a) + g (x + a) - (f x + g x)) =
        fun x => (f (x + a) - f x) + (g (x + a) - g x) := by
      funext x
      abel
    rw [this]
    exact ih (hf a) (hg a)

lemma Deg.map {k : ℕ} {f : U → M} (hf : Deg k f) (φ : M →+ N) : Deg k fun x => φ (f x) := by
  induction k generalizing f with
  | zero => exact fun x y => congrArg φ (hf x y)
  | succ k ih =>
    intro a
    have := ih (hf a)
    simpa only [map_sub] using this

lemma Deg.comp {k : ℕ} {f : U → M} (hf : Deg k f) {V : Type*} [AddCommGroup V] (g : V →+ U) :
    Deg k fun x => f (g x) := by
  induction k generalizing f with
  | zero => exact fun x y => hf _ _
  | succ k ih =>
    intro a
    have := ih (hf (g a))
    simpa only [map_add] using this

lemma Deg.shift {k : ℕ} {f : U → M} (hf : Deg k f) (a : U) : Deg k fun x => f (x + a) := by
  induction k generalizing f with
  | zero => exact fun x y => hf _ _
  | succ k ih =>
    intro b
    have := ih (hf b)
    simpa only [add_right_comm] using this

lemma Deg.hom (φ : U →+ M) : Deg 1 fun x => φ x := by
  intro a
  have : (fun x => φ (x + a) - φ x) = fun _ => φ a := by
    funext x
    rw [map_add, add_sub_cancel_left]
  rw [this]
  exact Deg.const 0 _

lemma Deg.bilin (β : M →+ N →+ O) {i j : ℕ} {f : U → M} {g : U → N} (hf : Deg i f)
    (hg : Deg j g) : Deg (i + j) fun x => β (f x) (g x) := by
  obtain ⟨n, hn⟩ : ∃ n, n = i + j := ⟨_, rfl⟩
  induction n using Nat.strong_induction_on generalizing i j f g with
  | _ n ih =>
    rcases i with - | i
    · have : (fun x => β (f x) (g x)) = fun x => β (f 0) (g x) := by
        funext x
        rw [hf x 0]
      rw [this, zero_add]
      exact hg.map (β (f 0))
    rcases j with - | j
    · have : (fun x => β (f x) (g x)) = fun x => β.flip (g 0) (f x) := by
        funext x
        rw [hg x 0]
        rfl
      rw [this]
      exact hf.map (β.flip (g 0))
    intro a
    have : (fun x => β (f (x + a)) (g (x + a)) - β (f x) (g x)) = fun x =>
        β (f (x + a) - f x) (g (x + a)) + β (f x) (g (x + a) - g x) := by
      funext x
      rw [map_sub, map_sub, AddMonoidHom.sub_apply]
      abel
    rw [this]
    have one := ih (i + (j + 1)) (by omega) (hf a) (hg.shift a) rfl
    have two := ih (i + 1 + j) (by omega) hf (hg a) rfl
    have e2 : i + 1 + j = i + (j + 1) := by omega
    rw [e2] at two
    change Deg (i + 1 + j) _
    rw [e2]
    exact one.add two

/-! ## The minimum weight bound -/

variable [Fintype U] [DecidableEq U] [DecidableEq M]

/-- The support of a map. -/
def supp (f : U → M) : Finset U := univ.filter fun x => f x ≠ 0

lemma mem_supp {f : U → M} {x : U} : x ∈ supp f ↔ f x ≠ 0 := by simp [supp]

lemma supp_diff_subset (f : U → M) (a : U) :
    supp (fun x => f (x + a) - f x) ⊆ supp f ∪ (supp f).image (· - a) := by
  intro x hx
  rw [mem_supp] at hx
  rw [mem_union, mem_image]
  by_cases h : f x = 0
  · refine Or.inr ⟨x + a, mem_supp.mpr fun h' => hx ?_, add_sub_cancel_right x a⟩
    rw [h, h', sub_self]
  · exact Or.inl (mem_supp.mpr h)

omit [DecidableEq U] in
/-- A nonzero map of degree at most `k` is supported on at least a `2⁻ᵏ` part. -/
theorem card_le_supp {k : ℕ} {f : U → M} (hf : Deg k f) (ne : ∃ x, f x ≠ 0) :
    Fintype.card U ≤ 2 ^ k * (supp f).card := by
  classical
  have const : (∀ x y, f x = f y) → Fintype.card U ≤ (supp f).card := by
    intro c
    obtain ⟨x, hx⟩ := ne
    have : supp f = univ := eq_univ_of_forall fun y => mem_supp.mpr (by rwa [c y x])
    rw [this, card_univ]
  induction k generalizing f with
  | zero => simpa using const hf
  | succ k ih =>
    by_cases h : ∀ a x, f (x + a) - f x = 0
    · refine (const fun x y => ?_).trans (Nat.le_mul_of_pos_left _ (by positivity))
      have := h (x - y) y
      rwa [add_sub_cancel, sub_eq_zero] at this
    push Not at h
    obtain ⟨a, x, hx⟩ := h
    have c : (∀ u v, f (u + a) - f u = f (v + a) - f v) →
        Fintype.card U ≤ (supp fun x => f (x + a) - f x).card := by
      intro c
      have : supp (fun x => f (x + a) - f x) = univ :=
        eq_univ_of_forall fun y => mem_supp.mpr (by rwa [c y x])
      rw [this, card_univ]
    have := ih (hf a) ⟨x, hx⟩ c
    have le : (supp fun x => f (x + a) - f x).card ≤ 2 * (supp f).card := by
      refine (card_le_card (supp_diff_subset f a)).trans ((card_union_le _ _).trans ?_)
      have := card_image_le (s := supp f) (f := (· - a))
      omega
    calc Fintype.card U ≤ 2 ^ k * (supp fun x => f (x + a) - f x).card := this
      _ ≤ 2 ^ k * (2 * (supp f).card) := Nat.mul_le_mul_left _ le
      _ = 2 ^ (k + 1) * (supp f).card := by ring

/-- In the case of equality the support is affine. -/
theorem supp_affine {k : ℕ} {f : U → M} (hf : Deg k f)
    (eq : Fintype.card U = 2 ^ k * (supp f).card) {a b c : U} (ha : a ∈ supp f)
    (hb : b ∈ supp f) (hc : c ∈ supp f) : a - b + c ∈ supp f := by
  rcases k with - | k
  · exact mem_supp.mpr (by rw [hf (a - b + c) c]; exact mem_supp.mp hc)
  set h := a - b with hh
  by_cases z : ∀ x, f (x + h) - f x = 0
  · have := sub_eq_zero.mp (z c)
    rw [add_comm h c]
    exact mem_supp.mpr (by rw [this]; exact mem_supp.mp hc)
  push Not at z
  have big := card_le_supp (hf h) z
  have two : 2 * (supp f).card ≤ (supp fun x => f (x + h) - f x).card := by
    have : 2 ^ k * (2 * (supp f).card) ≤ 2 ^ k * (supp fun x => f (x + h) - f x).card := by
      calc 2 ^ k * (2 * (supp f).card) = 2 ^ (k + 1) * (supp f).card := by ring
        _ = Fintype.card U := eq.symm
        _ ≤ _ := big
    exact Nat.le_of_mul_le_mul_left this (by positivity)
  have img : ((supp f).image (· - h)).card = (supp f).card :=
    card_image_of_injective _ (sub_left_injective)
  have un : (supp f ∪ (supp f).image (· - h)).card = (supp f).card
      + ((supp f).image (· - h)).card := by
    refine le_antisymm (card_union_le _ _) ?_
    rw [img]
    have := card_le_card (supp_diff_subset f h)
    omega
  have dis := card_union_eq_card_add_card.mp un
  have : b ∈ (supp f).image (· - h) :=
    mem_image.mpr ⟨a, ha, by rw [hh]; abel⟩
  exact absurd this (disjoint_left.mp dis hb)

/-! ## Extending an affine map from the nonzero points -/

variable [Module (ZMod 2) U] [Module (ZMod 2) M]

omit [Fintype U] [DecidableEq U] in
/-- A map whose sum over every affine plane missing zero vanishes agrees away from zero with an
affine map. -/
theorem affine_extension (χ : U → M)
    (ex : ∃ a b : U, a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b)
    (h : ∀ a b c : U, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → a ≠ c → b ≠ c → a + b + c ≠ 0 →
      χ a + χ b + χ c + χ (a + b + c) = 0) :
    ∃ ψ : U → M, (∀ x y, ψ (x + y) + ψ x + ψ y + ψ 0 = 0) ∧ ∀ x, x ≠ 0 → ψ x = χ x := by
  classical
  have c2 : ∀ x : U, x + x = 0 := fun x => ZModModule.add_self x
  have m2 : ∀ x : M, x + x = 0 := fun x => ZModModule.add_self x
  have zadd : ∀ x y : U, x + y = 0 ↔ x = y := fun x y => by
    constructor
    · intro e
      have := congrArg (· + y) e
      simpa [add_assoc, c2] using this
    · rintro rfl
      exact c2 x
  set L : U → U → M := fun a b => χ a + χ b + χ (a + b) with hL
  have madd : ∀ x y : M, x + y = 0 → x = y := by
    intro x y e
    have := congrArg (· + y) e
    simpa [add_assoc, m2] using this
  have common : ∀ a b c : U, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → a ≠ c → L a b = L a c := by
    intro a b c a0 b0 c0 ab ac
    by_cases cb : c = b
    · rw [cb]
    by_cases cs : c = a + b
    · have : a + (a + b) = b := by rw [← add_assoc, c2, zero_add]
      simp only [hL, cs, this]
      abel
    have s0 : a + b ≠ 0 := fun e => ab ((zadd _ _).mp e)
    have sb : b ≠ a + b := fun e => a0 (by
      have := congrArg (· + b) e
      simpa [add_assoc, c2] using this.symm)
    have tot : b + (a + b) + c = a + c := by
      rw [show b + (a + b) = a + (b + b) by abel, c2, add_zero]
    have := h b (a + b) c b0 s0 c0 sb (Ne.symm cb) (Ne.symm cs)
      (by rw [tot]; exact fun e => ac ((zadd _ _).mp e))
    rw [tot] at this
    apply madd
    have e : L a b + L a c = χ b + χ (a + b) + χ c + χ (a + c) + (χ a + χ a) := by
      simp only [hL]
      abel
    rw [e, this, m2, add_zero]
  have symm : ∀ a b, L a b = L b a := by
    intro a b
    simp only [hL, add_comm b a]
    abel
  obtain ⟨a₀, b₀, a0, b0, ab⟩ := ex
  have all : ∀ a b : U, a ≠ 0 → b ≠ 0 → a ≠ b → L a b = L a₀ b₀ := by
    intro a b na nb nab
    by_cases e : a = a₀
    · subst e
      exact common a b b₀ na nb b0 nab ab
    calc L a b = L a a₀ := common a b a₀ na nb a0 nab e
      _ = L a₀ a := symm _ _
      _ = L a₀ b₀ := common a₀ a b₀ a0 na b0 (Ne.symm e) ab
  set ψ : U → M := fun x => if x = 0 then L a₀ b₀ else χ x with hψ
  have z : ψ 0 = L a₀ b₀ := ite_eq_left rfl
  have nz : ∀ x, x ≠ 0 → ψ x = χ x := fun x hx => ite_eq_right hx
  refine ⟨ψ, fun x y => ?_, nz⟩
  by_cases x0 : x = 0
  · subst x0
    rw [zero_add, show ψ y + ψ 0 + ψ y + ψ 0 = (ψ y + ψ y) + (ψ 0 + ψ 0) by abel, m2, m2,
      add_zero]
  by_cases y0 : y = 0
  · subst y0
    rw [add_zero, show ψ x + ψ x + ψ 0 + ψ 0 = (ψ x + ψ x) + (ψ 0 + ψ 0) by abel, m2, m2,
      add_zero]
  by_cases xy : x = y
  · subst xy
    rw [c2, show ψ 0 + ψ x + ψ x + ψ 0 = (ψ x + ψ x) + (ψ 0 + ψ 0) by abel, m2, m2, add_zero]
  have s0 : x + y ≠ 0 := fun e => xy ((zadd _ _).mp e)
  rw [nz _ s0, nz _ x0, nz _ y0, z, ← all x y x0 y0 xy]
  have e : χ (x + y) + χ x + χ y + L x y = (χ x + χ x) + (χ y + χ y) + (χ (x + y) + χ (x + y)) := by
    simp only [hL]
    abel
  simp only [e, m2, add_zero]

/-! ## Maps which are scalar everywhere -/

/-- A functional which vanishes on a subgroup and not at a point outside it. -/
lemma exists_separating {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (S : Submodule (ZMod 2) V)
    {v : V} (hv : v ∉ S) : ∃ f : V →+ ZMod 2, f v = 1 ∧ ∀ s ∈ S, f s = 0 := by
  obtain ⟨f, hf, h⟩ := Submodule.exists_dual_map_eq_bot_of_notMem hv inferInstance
  refine ⟨f.toAddMonoidHom, zmod2_ne_zero hf, fun s hs => ?_⟩
  have : f s ∈ S.map f := Submodule.mem_map_of_mem hs
  rwa [h, Submodule.mem_bot] at this

omit [DecidableEq U] [Fintype U] in
/-- A quadratic map with `K z ∈ {0, z}` everywhere is an affine scalar times the identity. -/
theorem scalar_of_forall (K : U → U) (hK : Deg 2 K) (K0 : K 0 = 0)
    (all : ∀ z, K z = 0 ∨ K z = z) (ex : ∃ a b : U, a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) :
    ∃ ψ : U → ZMod 2, (∀ x y, ψ (x + y) + ψ x + ψ y + ψ 0 = 0) ∧ ∀ z, K z = ψ z • z := by
  classical
  have c2 : ∀ x : U, x + x = 0 := fun x => ZModModule.add_self x
  have zadd : ∀ x y : U, x + y = 0 → x = y := fun x y e => by
    have := congrArg (· + y) e
    simpa [add_assoc, c2] using this
  have neg : ∀ x : U, -x = x := fun x => ZModModule.neg_eq_self x
  have sub : ∀ x y : U, x - y = x + y := fun x y => by rw [sub_eq_add_neg, neg]
  set χ : U → ZMod 2 := fun z => if K z = 0 then 0 else 1 with hχ
  have val : ∀ z, K z = χ z • z := by
    intro z
    simp only [hχ]
    split_ifs with h
    · rw [h, zero_smul]
    · rw [one_smul]
      exact (all z).resolve_left h
  have key : ∀ a b c : U, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → a ≠ c → b ≠ c → a + b + c ≠ 0 →
      χ a + χ b + χ c + χ (a + b + c) = 0 := by
    intro a b c a0 b0 c0 ab ac bc abc
    set p := a with hp
    set q := a + b with hq
    set r := a + c with hr
    have q0 : q ≠ 0 := fun e => ab (zadd _ _ e)
    have r0 : r ≠ 0 := fun e => ac (zadd _ _ e)
    have pq : p + q = b := by rw [hp, hq, ← add_assoc, c2, zero_add]
    have pr : p + r = c := by rw [hp, hr, ← add_assoc, c2, zero_add]
    have qr : q + r = b + c := by
      rw [hq, hr, show a + b + (a + c) = (a + a) + (b + c) by abel, c2, zero_add]
    have pqr : p + q + r = a + b + c := by
      rw [pq, hr]
      abel
    have third : K (p + q + r) + K (p + q) + K (p + r) + K (q + r) + K p + K q + K r = 0 := by
      have := hK r q p 0
      simp only [zero_add, sub, K0, add_zero] at this
      rw [← sub_eq_zero, sub] at this
      simp only [add_comm, add_left_comm, add_assoc] at this ⊢
      exact this
    have notin : p ∉ Submodule.span (ZMod 2) {q, r} := by
      intro hm
      obtain ⟨u, v, e⟩ := Submodule.mem_span_pair.mp hm
      rcases zmod2_cases u with rfl | rfl <;> rcases zmod2_cases v with rfl | rfl <;>
        simp only [zero_smul, one_smul, add_zero, zero_add] at e
      · exact a0 e.symm
      · exact c0 (by rw [← pr, e, c2])
      · exact b0 (by rw [← pq, e, c2])
      · apply abc
        rw [← pqr, add_assoc, e, c2]
    obtain ⟨f, f1, f0⟩ := exists_separating _ notin
    have fq : f q = 0 := f0 _ (Submodule.subset_span (Set.mem_insert _ _))
    have fr : f r = 0 := f0 _ (Submodule.subset_span (Set.mem_insert_of_mem _ rfl))
    have := congrArg f third
    simp only [val, map_add, map_zero, ZMod.map_smul, smul_eq_mul, f1, fq, fr, add_zero,
      mul_one, mul_zero, zero_add] at this
    have pq' : p + q = b := pq
    have pr' : p + r = c := pr
    rw [pqr, pq', pr'] at this
    change χ a + χ b + χ c + χ (a + b + c) = 0
    linear_combination this
  obtain ⟨ψ, aff, agree⟩ := affine_extension χ ex key
  refine ⟨ψ, aff, fun z => ?_⟩
  by_cases hz : z = 0
  · rw [hz, K0, smul_zero]
  · rw [agree z hz]
    exact val z

/-! ## Binary bivectors -/

section bivector

variable {E : Type*} [AddCommGroup E] [Module (ZMod 2) E]

/-- Alternating forms on the dual space. -/
abbrev Bv (E : Type*) [AddCommGroup E] := (E →+ ZMod 2) → (E →+ ZMod 2) → ZMod 2

/-- The bivector `z ∧ w`. -/
def bv (z w : E) : Bv E := fun f g => f z * g w + g z * f w

/-- The trivector `x ∧ v`. -/
def tri (x : E) (v : Bv E) (f g h : E →+ ZMod 2) : ZMod 2 :=
  f x * v g h + g x * v h f + h x * v f g

lemma two_zero : (2 : ZMod 2) = 0 := rfl

lemma bv_self (z : E) : bv z z = 0 := by
  funext f g
  simp only [bv, Pi.zero_apply]
  linear_combination (f z * g z) * two_zero

lemma bv_comm (z w : E) : bv z w = bv w z := by
  funext f g
  simp only [bv]
  ring

lemma bv_add_right (z w w' : E) : bv z (w + w') = bv z w + bv z w' := by
  funext f g
  simp only [bv, map_add, Pi.add_apply]
  ring

lemma bv_add_left (z z' w : E) : bv (z + z') w = bv z w + bv z' w := by
  rw [bv_comm, bv_add_right, bv_comm w, bv_comm w]

/-- The wedge product as a biadditive map. -/
def bvHom : E →+ E →+ Bv E :=
  AddMonoidHom.mk' (fun z => AddMonoidHom.mk' (bv z) (bv_add_right z))
    fun z z' => AddMonoidHom.ext fun w => bv_add_left z z' w

lemma bv_zero_right (z : E) : bv z 0 = 0 := (bvHom z).map_zero

lemma bv_zero_left (z : E) : bv 0 z = 0 := by rw [bv_comm, bv_zero_right]

lemma bv_ne {a b : E} (h : bv a b ≠ 0) : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b := by
  refine ⟨fun e => h ?_, fun e => h ?_, fun e => h ?_⟩
  · rw [e, bv_zero_left]
  · rw [e, bv_zero_right]
  · rw [e, bv_self]

lemma bv_add_self_right (a b : E) : bv a (a + b) = bv a b := by
  rw [bv_add_right, bv_self, zero_add]

lemma bv_add_self_left (a b : E) : bv (a + b) b = bv a b := by
  rw [bv_add_left, bv_self, add_zero]

lemma char2 (x : E) : x + x = 0 := ZModModule.add_self x

lemma eq_of_add {x y : E} (h : x + y = 0) : x = y := by
  have := congrArg (· + y) h
  simpa [add_assoc, char2] using this

/-- A pair of distinct nonzero vectors is linearly independent. -/
lemma pair_zero {a b : E} (a0 : a ≠ 0) (b0 : b ≠ 0) (ab : a ≠ b) {s t : ZMod 2}
    (h : s • a + t • b = 0) : s = 0 ∧ t = 0 := by
  rcases zmod2_cases s with rfl | rfl <;> rcases zmod2_cases t with rfl | rfl <;>
    simp only [zero_smul, one_smul, add_zero, zero_add] at h
  · exact ⟨rfl, rfl⟩
  · exact absurd h b0
  · exact absurd h a0
  · exact absurd (eq_of_add h) ab

/-- Dual functionals of an independent family. -/
lemma dual_family {n : ℕ} {v : Fin n → E} (h : LinearIndependent (ZMod 2) v) (i : Fin n) :
    ∃ f : E →+ ZMod 2, f (v i) = 1 ∧ ∀ j ≠ i, f (v j) = 0 := by
  have := h.notMem_span_image (s := {j | j ≠ i}) (x := i) (by simp)
  obtain ⟨f, f1, f0⟩ := exists_separating _ this
  exact ⟨f, f1, fun j hj => f0 _ (Submodule.subset_span ⟨j, hj, rfl⟩)⟩

lemma indep3 {a b c : E} (a0 : a ≠ 0) (b0 : b ≠ 0) (ab : a ≠ b)
    (c0 : c ≠ 0) (ca : c ≠ a) (cb : c ≠ b) (cab : c ≠ a + b) :
    LinearIndependent (ZMod 2) ![a, b, c] := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons] at hg
  have g2 : g 2 = 0 := by
    rcases zmod2_cases (g 2) with h | h
    · exact h
    rw [h, one_smul] at hg
    have e := (eq_of_add hg).symm
    rcases zmod2_cases (g 0) with p | p <;> rcases zmod2_cases (g 1) with q | q <;>
      rw [p, q] at e <;> simp only [zero_smul, one_smul, add_zero, zero_add] at e
    exacts [absurd e c0, absurd e cb, absurd e ca, absurd e cab]
  rw [g2, zero_smul, add_zero] at hg
  obtain ⟨g0, g1⟩ := pair_zero a0 b0 ab hg
  intro i
  fin_cases i <;> assumption

lemma tri_bv_self (x y : E) : tri x (bv x y) = 0 := by
  funext f g h
  simp only [tri, bv, Pi.zero_apply]
  linear_combination (f x * g x * h y + f x * g y * h x + f y * g x * h x) * two_zero

lemma tri_add_left (x y : E) (v : Bv E) : tri (x + y) v = tri x v + tri y v := by
  funext f g h
  simp only [tri, map_add, Pi.add_apply]
  ring

lemma tri_add_right (x : E) (v w : Bv E) : tri x (v + w) = tri x v + tri x w := by
  funext f g h
  simp only [tri, Pi.add_apply]
  ring

lemma tri_swap (x y z : E) : tri y (bv x z) = tri x (bv y z) := by
  funext f g h
  simp only [tri, bv]
  generalize f x = a1, f y = a2, f z = a3, g x = b1, g y = b2, g z = b3, h x = c1,
    h y = c2, h z = c3
  revert a1 a2 a3 b1 b2 b3 c1 c2 c3
  decide

/-- `x ∧ y ∧ z` is nonzero for independent vectors. -/
lemma tri_ne_zero {x y z : E} (h : LinearIndependent (ZMod 2) ![x, y, z]) :
    tri z (bv x y) ≠ 0 := by
  obtain ⟨f, f1, f0⟩ := dual_family h 0
  obtain ⟨g, g1, g0⟩ := dual_family h 1
  obtain ⟨k, k1, k0⟩ := dual_family h 2
  have fy : f y = 0 := f0 1 (by decide)
  have fz : f z = 0 := f0 2 (by decide)
  have gx : g x = 0 := g0 0 (by decide)
  have gz : g z = 0 := g0 2 (by decide)
  have fx : f x = 1 := f1
  have gy : g y = 1 := g1
  have kz : k z = 1 := k1
  intro e
  have := congrFun (congrFun (congrFun e f) g) k
  simp [tri, bv, fx, fy, fz, gx, gy, gz, kz] at this

/-- The three nonzero points of the plane spanned by `a` and `b`. -/
def line [DecidableEq E] (a b : E) : Finset E := {a, b, a + b}

/-- The nonzero points of the plane of a bivector. -/
noncomputable def plane [Fintype E] (v : Bv E) : Finset E :=
  open Classical in univ.filter fun x => x ≠ 0 ∧ tri x v = 0

variable [Fintype E] [DecidableEq E]

lemma mem_plane {v : Bv E} {x : E} : x ∈ plane v ↔ x ≠ 0 ∧ tri x v = 0 := by
  simp [plane]

lemma plane_bv {a b : E} (h : bv a b ≠ 0) : plane (bv a b) = line a b := by
  obtain ⟨a0, b0, ab⟩ := bv_ne h
  ext x
  rw [mem_plane, line]
  simp only [mem_insert, mem_singleton]
  constructor
  · rintro ⟨x0, t⟩
    by_contra c
    push Not at c
    exact tri_ne_zero (indep3 a0 b0 ab x0 c.1 c.2.1 c.2.2) t
  · rintro (rfl | rfl | rfl)
    · exact ⟨a0, tri_bv_self _ _⟩
    · exact ⟨b0, by rw [bv_comm, tri_bv_self]⟩
    · refine ⟨fun e => ab (eq_of_add e), ?_⟩
      rw [← bv_add_self_left a b, tri_bv_self]

/-- Decomposable bivectors. -/
def Dec (v : Bv E) : Prop := ∃ a b : E, v = bv a b

lemma card_line {a b : E} (a0 : a ≠ 0) (b0 : b ≠ 0) (ab : a ≠ b) : (line a b).card = 3 := by
  have h1 : a ≠ a + b := fun e => b0 (by
    have := congrArg (a + ·) e
    simpa [← add_assoc, char2] using this.symm)
  have h2 : b ≠ a + b := fun e => a0 (by
    have := congrArg (· + b) e
    simpa [add_assoc, char2] using this.symm)
  rw [line, card_insert_of_notMem (by simp [ab, h1]), card_pair h2]

lemma card_plane {v : Bv E} (d : Dec v) (h : v ≠ 0) : (plane v).card = 3 := by
  obtain ⟨a, b, rfl⟩ := d
  obtain ⟨a0, b0, ab⟩ := bv_ne h
  rw [plane_bv h, card_line a0 b0 ab]

lemma exists_of_mem_plane {v : Bv E} (d : Dec v) (h : v ≠ 0) {x : E} (hx : x ∈ plane v) :
    ∃ y, v = bv x y := by
  obtain ⟨a, b, rfl⟩ := d
  rw [plane_bv h, line] at hx
  simp only [mem_insert, mem_singleton] at hx
  rcases hx with rfl | rfl | rfl
  · exact ⟨b, rfl⟩
  · exact ⟨a, bv_comm _ _⟩
  · exact ⟨b, (bv_add_self_left a b).symm⟩

/-- Two points of a plane determine its bivector. -/
lemma eq_bv_of_mem {v : Bv E} (d : Dec v) (h : v ≠ 0) {x y : E} (hx : x ∈ plane v)
    (hy : y ∈ plane v) (xy : x ≠ y) : v = bv x y := by
  obtain ⟨z, rfl⟩ := exists_of_mem_plane d h hx
  obtain ⟨x0, z0, xz⟩ := bv_ne h
  rw [plane_bv h, line] at hy
  simp only [mem_insert, mem_singleton] at hy
  rcases hy with rfl | rfl | rfl
  · exact absurd rfl xy
  · rfl
  · rw [bv_add_self_right]

/-- The planes of two bivectors whose sum is decomposable meet. -/
lemma planes_meet {v w : Bv E} (dv : Dec v) (dw : Dec w) (v0 : v ≠ 0) (w0 : w ≠ 0)
    (d : Dec (v + w)) : ∃ x, x ∈ plane v ∧ x ∈ plane w := by
  obtain ⟨a, b, rfl⟩ := dv
  obtain ⟨c, e, rfl⟩ := dw
  obtain ⟨a0, b0, ab⟩ := bv_ne v0
  obtain ⟨c0, e0, ce⟩ := bv_ne w0
  rw [plane_bv v0, plane_bv w0]
  by_contra none
  push Not at none
  have ind : LinearIndependent (ZMod 2) ![a, b, c, e] := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.tail_cons, Matrix.head_cons] at hg
    rw [add_assoc] at hg
    have eq := eq_of_add hg
    have z : g 0 • a + g 1 • b = 0 := by
      by_contra nz
      have m1 : g 0 • a + g 1 • b ∈ line a b := by
        rcases zmod2_cases (g 0) with p | p <;> rcases zmod2_cases (g 1) with q | q <;>
          simp [p, q, line] at nz ⊢
      have m2 : g 2 • c + g 3 • e ∈ line c e := by
        rw [eq] at nz
        rcases zmod2_cases (g 2) with p | p <;> rcases zmod2_cases (g 3) with q | q <;>
          simp [p, q, line] at nz ⊢
      rw [← eq] at m2
      exact none _ m1 m2
    obtain ⟨g0, g1⟩ := pair_zero a0 b0 ab z
    obtain ⟨g2, g3⟩ := pair_zero c0 e0 ce (eq ▸ z)
    intro i
    fin_cases i <;> assumption
  obtain ⟨f1, p1, q1⟩ := dual_family ind 0
  obtain ⟨f2, p2, q2⟩ := dual_family ind 1
  obtain ⟨f3, p3, q3⟩ := dual_family ind 2
  obtain ⟨f4, p4, q4⟩ := dual_family ind 3
  have pf : ∀ x y : E, bv x y f1 f2 * bv x y f3 f4 + bv x y f1 f3 * bv x y f2 f4
      + bv x y f1 f4 * bv x y f2 f3 = 0 := by
    intro x y
    simp only [bv]
    generalize f1 x = a1, f2 x = a2, f3 x = a3, f4 x = a4, f1 y = b1, f2 y = b2, f3 y = b3,
      f4 y = b4
    revert a1 a2 a3 a4 b1 b2 b3 b4
    decide
  obtain ⟨x, y, h⟩ := d
  have bad := pf x y
  rw [← h] at bad
  have A : f1 a = 1 := p1
  have B : f2 b = 1 := p2
  have C : f3 c = 1 := p3
  have D : f4 e = 1 := p4
  have z1 : f1 b = 0 ∧ f1 c = 0 ∧ f1 e = 0 := ⟨q1 1 (by decide), q1 2 (by decide), q1 3 (by decide)⟩
  have z2 : f2 a = 0 ∧ f2 c = 0 ∧ f2 e = 0 := ⟨q2 0 (by decide), q2 2 (by decide), q2 3 (by decide)⟩
  have z3 : f3 a = 0 ∧ f3 b = 0 ∧ f3 e = 0 := ⟨q3 0 (by decide), q3 1 (by decide), q3 3 (by decide)⟩
  have z4 : f4 a = 0 ∧ f4 b = 0 ∧ f4 c = 0 := ⟨q4 0 (by decide), q4 1 (by decide), q4 2 (by decide)⟩
  simp [bv, Pi.add_apply, A, B, C, D, z1, z2, z3, z4] at bad

end bivector

/-! ## Plane configurations -/

section configuration

variable {E : Type*} [AddCommGroup E] [Module (ZMod 2) E] [Fintype E] [DecidableEq E]

/-- Pairwise meeting planes with no common point lie in a three-space. -/
lemma three_space (P : Submodule (ZMod 2) (Bv E)) (dec : ∀ w ∈ P, Dec w)
    (two : ∃ w1 ∈ P, ∃ w2 ∈ P, w1 ≠ 0 ∧ w2 ≠ 0 ∧ w1 ≠ w2)
    (nocommon : ∀ p : E, p ≠ 0 → ∃ w ∈ P, w ≠ 0 ∧ p ∉ plane w) :
    ∃ q s t : E, (∀ w ∈ P, w ≠ 0 → ∀ x ∈ plane w,
      x ∈ Submodule.span (ZMod 2) ({q, s, t} : Set E)) ∧
      LinearIndependent (ZMod 2) ![q, s, t] := by
  obtain ⟨w1, h1, w2, h2, n1, n2, n12⟩ := two
  have meet : ∀ v ∈ P, ∀ w ∈ P, v ≠ 0 → w ≠ 0 → ∃ x, x ∈ plane v ∧ x ∈ plane w :=
    fun v hv w hw v0 w0 => planes_meet (dec v hv) (dec w hw) v0 w0 (dec _ (P.add_mem hv hw))
  obtain ⟨q, q1, q2⟩ := meet w1 h1 w2 h2 n1 n2
  have q0 : q ≠ 0 := (mem_plane.mp q1).1
  obtain ⟨s, e1⟩ := exists_of_mem_plane (dec w1 h1) n1 q1
  obtain ⟨t, e2⟩ := exists_of_mem_plane (dec w2 h2) n2 q2
  have b1 : bv q s ≠ 0 := e1 ▸ n1
  have b2 : bv q t ≠ 0 := e2 ▸ n2
  obtain ⟨-, s0, qs⟩ := bv_ne b1
  obtain ⟨-, t0, qt⟩ := bv_ne b2
  have p1 : plane w1 = line q s := by rw [e1, plane_bv b1]
  have p2 : plane w2 = line q t := by rw [e2, plane_bv b2]
  have ts : t ≠ s := fun h => n12 (by rw [e1, e2, h])
  have tqs : t ≠ q + s := fun h => n12 (by rw [e1, e2, h, bv_add_self_right])
  have ind : LinearIndependent (ZMod 2) ![q, s, t] :=
    indep3 q0 s0 qs t0 (Ne.symm qt) ts tqs
  have only : ∀ y, y ∈ plane w1 → y ∈ plane w2 → y = q := by
    intro y y1 y2
    by_contra ne
    exact n12 ((eq_bv_of_mem (dec w1 h1) n1 q1 y1 (Ne.symm ne)).trans
      (eq_bv_of_mem (dec w2 h2) n2 q2 y2 (Ne.symm ne)).symm)
  set T := Submodule.span (ZMod 2) ({q, s, t} : Set E) with hT
  have qT : q ∈ T := Submodule.subset_span (by simp)
  have sT : s ∈ T := Submodule.subset_span (by simp)
  have tT : t ∈ T := Submodule.subset_span (by simp)
  have in1 : ∀ y ∈ plane w1, y ∈ T := by
    intro y hy
    rw [p1, line] at hy
    simp only [mem_insert, mem_singleton] at hy
    rcases hy with rfl | rfl | rfl
    exacts [qT, sT, T.add_mem qT sT]
  have in2 : ∀ y ∈ plane w2, y ∈ T := by
    intro y hy
    rw [p2, line] at hy
    simp only [mem_insert, mem_singleton] at hy
    rcases hy with rfl | rfl | rfl
    exacts [qT, tT, T.add_mem qT tT]
  have planeT : ∀ w ∈ P, w ≠ 0 → ∀ x y, x ∈ plane w → y ∈ plane w → x ∈ T → y ∈ T → x ≠ y →
      ∀ z ∈ plane w, z ∈ T := by
    intro w hw w0 x y px py xT yT xy z hz
    have e := eq_bv_of_mem (dec w hw) w0 px py xy
    rw [e, plane_bv (e ▸ w0), line] at hz
    simp only [mem_insert, mem_singleton] at hz
    rcases hz with rfl | rfl | rfl
    exacts [xT, yT, T.add_mem xT yT]
  obtain ⟨w3, h3, n3, miss⟩ := nocommon q q0
  obtain ⟨x1, x13, x11⟩ := meet w3 h3 w1 h1 n3 n1
  obtain ⟨x2, x23, x22⟩ := meet w3 h3 w2 h2 n3 n2
  have x12 : x1 ≠ x2 := fun h => miss (by
    have := only x1 x11 (h ▸ x22)
    rwa [this] at x13)
  have T3 : ∀ z ∈ plane w3, z ∈ T :=
    planeT w3 h3 n3 x1 x2 x13 x23 (in1 _ x11) (in2 _ x22) x12
  refine ⟨q, s, t, fun w hw w0 x hx => ?_, ind⟩
  obtain ⟨y1, y1w, y11⟩ := meet w hw w1 h1 w0 n1
  obtain ⟨y2, y2w, y22⟩ := meet w hw w2 h2 w0 n2
  obtain ⟨y3, y3w, y33⟩ := meet w hw w3 h3 w0 n3
  by_cases a : y1 = y2
  · have e1q : y1 = q := only y1 y11 (a ▸ y22)
    have ne : y1 ≠ y3 := fun h => miss (by rw [← e1q, h]; exact y33)
    exact planeT w hw w0 y1 y3 y1w y3w (in1 _ y11) (T3 _ y33) ne x hx
  · exact planeT w hw w0 y1 y2 y1w y2w (in1 _ y11) (in2 _ y22) a x hx

end configuration

/-! ## Quadratic maps supported scalar on all but few inputs -/

section main

variable {E : Type*} [AddCommGroup E] [Module (ZMod 2) E] [Fintype E] [DecidableEq E]

lemma card_eq_two_pow (F : Type*) [AddCommGroup F] [Module (ZMod 2) F] [Fintype F] :
    ∃ d, Fintype.card F = 2 ^ d := by
  refine ⟨Module.finrank (ZMod 2) F, ?_⟩
  rw [Module.card_eq_pow_finrank (K := ZMod 2), ZMod.card]

/-- A subgroup of index four is the common kernel of two functionals. -/
lemma codim_two (A : Submodule (ZMod 2) E) (h : 4 * Nat.card A = Fintype.card E) :
    ∃ α β : E →+ ZMod 2, (∀ z, z ∈ A ↔ α z = 0 ∧ β z = 0) ∧
      ∀ s t : ZMod 2, ∃ z, α z = s ∧ β z = t := by
  classical
  have quot : Nat.card (E ⧸ A) = 4 := by
    have := Submodule.card_eq_card_quotient_mul_card A
    rw [Nat.card_eq_fintype_card (α := E), ← h] at this
    exact Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := A)) (by linarith)
  have two : Module.finrank (ZMod 2) (E ⧸ A) = 2 := by
    have := Module.card_eq_pow_finrank (K := ZMod 2) (V := E ⧸ A)
    rw [← Nat.card_eq_fintype_card, quot, ZMod.card] at this
    exact Nat.pow_right_injective le_rfl this.symm
  set b := Module.finBasisOfFinrankEq (ZMod 2) (E ⧸ A) two
  refine ⟨((b.coord 0).comp A.mkQ).toAddMonoidHom, ((b.coord 1).comp A.mkQ).toAddMonoidHom,
    fun z => ?_, fun s t => ?_⟩
  · constructor
    · intro hz
      have : A.mkQ z = 0 := (Submodule.Quotient.mk_eq_zero A).mpr hz
      simp [this]
    · rintro ⟨h0, h1⟩
      have : A.mkQ z = 0 := by
        apply b.ext_elem
        intro i
        fin_cases i
        · simpa using h0
        · simpa using h1
      exact (Submodule.Quotient.mk_eq_zero A).mp this
  · obtain ⟨z, hz⟩ := A.mkQ_surjective (s • b 0 + t • b 1)
    refine ⟨z, ?_, ?_⟩ <;>
      simp [hz, Module.Basis.coord_apply, Finsupp.single_apply]

/-- The weight bound for the difference of an indicator of a codimension-two space. -/
lemma no_single (A : Submodule (ZMod 2) E) (h4 : 4 * Nat.card A = Fintype.card E)
    (big : 32 ≤ Fintype.card E) (K : E → E) (hK : Deg 2 K) (K0 : K 0 = 0) (b : E →+ ZMod 2)
    (hA : ∀ z, b z = 0 → z ≠ 0 → (b (K z) = 1 ↔ z ∈ A)) (hb : ∃ h, b h = 1) : False := by
  classical
  obtain ⟨α, β, mem, -⟩ := codim_two A h4
  set ind : E → ZMod 2 := fun z => (α z + 1) * (β z + 1) with hind
  have indv : ∀ z, ind z = if z ∈ A then 1 else 0 := by
    intro z
    simp only [hind, mem]
    rcases zmod2_cases (α z) with a | a <;> rcases zmod2_cases (β z) with c | c <;>
      rw [a, c] <;> decide
  have d2 : Deg 2 ind := by
    have one : ∀ γ : E →+ ZMod 2, Deg 1 fun z => γ z + 1 := fun γ =>
      (Deg.hom γ).add (Deg.const 1 1)
    have two := Deg.bilin (AddMonoidHom.mul : ZMod 2 →+ ZMod 2 →+ ZMod 2)
      (f := fun z => α z + 1) (g := fun z => β z + 1) (one α) (one β)
    exact two
  set V : Submodule (ZMod 2) E := LinearMap.ker (b.toZModLinearMap 2) with hV
  have memV : ∀ z, z ∈ V ↔ b z = 0 := fun z => Iff.rfl
  set f : V → ZMod 2 := fun z => b (K z.1) + ind z.1 with hf
  have df : Deg 2 f := ((hK.map b).add d2).comp V.subtype.toAddMonoidHom
  have f0 : f 0 = 1 := by
    simp only [hf, ZeroMemClass.coe_zero, K0, map_zero, zero_add, indv, A.zero_mem, ite_true]
  have fz : ∀ z : V, z ≠ 0 → f z = 0 := by
    intro z hz
    have z0 : z.1 ≠ 0 := fun e => hz (Subtype.ext e)
    have := hA z.1 ((memV _).mp z.2) z0
    simp only [hf, indv]
    by_cases m : z.1 ∈ A
    · rw [ite_eq_left m, this.mpr m]
      rfl
    · rw [ite_eq_right m, add_zero]
      exact (zmod2_cases _).resolve_right fun e => m (this.mp e)
  have weight := card_le_supp df ⟨0, by rw [f0]; exact one_ne_zero⟩
  have one : (supp f).card ≤ 1 := by
    refine card_le_one.mpr fun x hx y hy => ?_
    have x0 : x = 0 := by_contra fun n => mem_supp.mp hx (fz x n)
    have y0 : y = 0 := by_contra fun n => mem_supp.mp hy (fz y n)
    rw [x0, y0]
  have small : Fintype.card V ≤ 4 := by
    calc Fintype.card V ≤ 2 ^ 2 * (supp f).card := weight
      _ ≤ 2 ^ 2 * 1 := Nat.mul_le_mul_left _ one
      _ = 4 := rfl
  obtain ⟨h, bh⟩ := hb
  have half : Fintype.card E ≤ 2 * Fintype.card V := by
    have sub : (univ : Finset E) ⊆ univ.image (fun v : V => v.1)
        ∪ univ.image (fun v : V => v.1 + h) := by
      intro z _
      rw [mem_union, mem_image, mem_image]
      rcases zmod2_cases (b z) with e | e
      · exact Or.inl ⟨⟨z, (memV _).mpr e⟩, mem_univ _, rfl⟩
      · refine Or.inr ⟨⟨z + h, (memV _).mpr (by rw [map_add, e, bh]; rfl)⟩, mem_univ _, ?_⟩
        change z + h + h = z
        rw [add_assoc, char2, add_zero]
    have := (card_le_card sub).trans (card_union_le _ _)
    rw [card_univ] at this
    have a := card_image_le (s := (univ : Finset V)) (f := fun v : V => v.1)
    have c := card_image_le (s := (univ : Finset V)) (f := fun v : V => v.1 + h)
    rw [card_univ] at a c
    omega
  omega

/-- A wedge map cannot be supported on a codimension-two subspace. -/
lemma linear_support_impossible (K : E → E) (hK : Deg 2 K) (K0 : K 0 = 0)
    (big : 32 ≤ Fintype.card E) (A : Submodule (ZMod 2) E)
    (h4 : 4 * Nat.card A = Fintype.card E) (outside : ∀ z ∉ A, bv z (K z) = 0)
    (ne : ∃ z, bv z (K z) ≠ 0) : False := by
  classical
  set D : E → Bv E := fun z => bv z (K z) with hD
  have d3 : Deg 3 D := Deg.bilin bvHom (Deg.hom (AddMonoidHom.id E)) hK
  have m2 : ∀ v : Bv E, v + v = 0 := fun v => ZModModule.add_self v
  have msub : ∀ v w : Bv E, v - w = v + w := fun v w => by
    rw [sub_eq_add_neg, ZModModule.neg_eq_self]
  have D0 : D 0 = 0 := by simp only [hD, bv_zero_left]
  have cardA : Nat.card A = Fintype.card A := Nat.card_eq_fintype_card
  have A8 : 8 ≤ Fintype.card A := by omega
  -- two independent directions outside `A`
  have dirs : ∃ h1 h2 : E, h1 ∉ A ∧ h2 ∉ A ∧ h1 + h2 ∉ A := by
    have out : ∀ S : Finset E, S.card < Fintype.card E → ∃ x, x ∉ S := by
      intro S hS
      by_contra c
      push Not at c
      rw [eq_univ_of_forall c, card_univ] at hS
      omega
    set S := univ.image (fun a : A => a.1) with hS
    have Sc : S.card ≤ Fintype.card A := by
      have := card_image_le (s := (univ : Finset A)) (f := fun a : A => a.1)
      rwa [card_univ] at this
    have memS : ∀ x, x ∈ S ↔ x ∈ A := fun x => by simp [hS]
    obtain ⟨h1, n1⟩ := out S (by omega)
    obtain ⟨h2, n2⟩ := out (S ∪ S.image (h1 + ·)) (by
      have := card_union_le S (S.image (h1 + ·))
      have := card_image_le (s := S) (f := (h1 + ·))
      omega)
    rw [mem_union, not_or, memS, mem_image] at n2
    rw [memS] at n1
    refine ⟨h1, h2, n1, n2.1, fun c => n2.2 ⟨h1 + h2, (memS _).mpr c, ?_⟩⟩
    rw [← add_assoc, char2, zero_add]
  obtain ⟨h1, h2, o1, o2, o12⟩ := dirs
  have zero : ∀ a ∈ A, ∀ h ∉ A, D (a + h) = 0 := fun a ha h hh =>
    outside _ fun c => hh (by simpa using A.sub_mem c ha)
  set g : E → Bv E := fun x => (D (x + h1 + h2) - D (x + h1)) - (D (x + h2) - D x) with hg
  have dg : Deg 1 g := d3 h2 h1
  have gA : ∀ a ∈ A, g a = D a := by
    intro a ha
    have z12 : D (a + h1 + h2) = 0 := by rw [add_assoc]; exact zero a ha _ o12
    simp only [hg, z12, zero a ha _ o1, zero a ha _ o2, sub_self, zero_sub, neg_sub, sub_zero, neg_neg]
  have add : ∀ a ∈ A, ∀ c ∈ A, D (a + c) = D a + D c := by
    intro a ha c hc
    have := dg c a 0
    simp only [zero_add] at this
    rw [gA _ (A.add_mem ha hc), gA a ha, gA c hc, gA 0 A.zero_mem, D0, sub_zero, msub] at this
    have e := congrArg (· + D a) this
    rwa [add_assoc, m2, add_zero, add_comm (D c)] at e
  -- the linear map on `A` is wedging with a fixed vector
  set n := Module.finrank (ZMod 2) A with hn
  have n3 : 3 ≤ n := by
    have := Module.card_eq_pow_finrank (K := ZMod 2) (V := A)
    rw [ZMod.card, ← hn] at this
    by_contra c
    have : 2 ^ n ≤ 2 ^ 2 := Nat.pow_le_pow_right two_pos (by omega)
    omega
  obtain ⟨C, hC⟩ := Submodule.exists_isCompl A
  set bA := Module.finBasisOfFinrankEq (ZMod 2) A hn.symm
  set bC := Module.finBasis (ZMod 2) C
  set B := (bA.prod bC).map (Submodule.prodEquivOfIsCompl A C hC) with hB
  have Binl : ∀ i, B (.inl i) = (bA i).1 := by
    intro i
    rw [hB, Module.Basis.map_apply]
    simp [Module.Basis.prod_apply]
  set e : Fin n → E := fun i => (bA i).1 with he
  have eA : ∀ i, e i ∈ A := fun i => (bA i).2
  set q : Fin n → E := fun i => K (e i) with hq
  have De : ∀ i, D (e i) = bv (e i) (q i) := fun i => rfl
  have e0 : ∀ i, e i ≠ 0 := fun i h => bA.ne_zero i (Subtype.ext h)
  have einj : ∀ i j, i ≠ j → e i ≠ e j := fun i j ij h => ij (bA.injective (Subtype.ext h))
  have sum_mem : ∀ i j, i ≠ j → q i + q j = 0 ∨ q i + q j = e i ∨ q i + q j = e j
      ∨ q i + q j = e i + e j := by
    intro i j ij
    have t : tri (e i) (bv (e j) (q i + q j)) = 0 := by
      have self : tri (e i + e j) (D (e i + e j)) = 0 := tri_bv_self _ _
      rw [add _ (eA i) _ (eA j), De, De, tri_add_left, tri_add_right, tri_add_right,
        tri_bv_self, tri_bv_self, zero_add, add_zero, tri_swap (e i) (e j) (q i)] at self
      rw [bv_add_right, tri_add_right, add_comm]
      exact self
    by_contra c
    push Not at c
    have ind : LinearIndependent (ZMod 2) ![e i, e j, q i + q j] :=
      indep3 (e0 i) (e0 j) (einj i j ij) c.1 c.2.1 c.2.2.1 c.2.2.2
    have swapped : LinearIndependent (ZMod 2) ![e j, q i + q j, e i] := by
      have : ![e j, q i + q j, e i] = ![e i, e j, q i + q j] ∘ ![1, 2, 0] := by
        funext k
        fin_cases k <;> rfl
      rw [this]
      exact ind.comp _ (by decide)
    exact tri_ne_zero swapped t
  have coord : ∀ i j, i ≠ j → ∀ k, k ≠ .inl i → k ≠ .inl j → B.coord k (q i) = B.coord k (q j) := by
    intro i j ij k ki kj
    have z : ∀ l, k ≠ .inl l → B.coord k (e l) = 0 := by
      intro l kl
      have : e l = B (.inl l) := (Binl l).symm
      rw [this, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_eq_of_ne kl]
    have : B.coord k (q i + q j) = 0 := by
      rcases sum_mem i j ij with h | h | h | h <;> rw [h]
      · rw [map_zero]
      · exact z i ki
      · exact z j kj
      · rw [map_add, z i ki, z j kj, add_zero]
    rw [map_add] at this
    exact eq_of_add this
  have other : ∀ k : Fin n ⊕ Fin (Module.finrank (ZMod 2) C), ∃ i : Fin n, k ≠ .inl i := by
    intro k
    by_cases h : k = .inl ⟨0, by omega⟩
    · refine ⟨⟨1, by omega⟩, fun c => ?_⟩
      rw [h] at c
      exact absurd (Sum.inl_injective c) (by simp [Fin.ext_iff])
    · exact ⟨_, h⟩
  choose pick hpick using other
  set p : E := B.equivFun.symm (fun k => B.coord k (q (pick k))) with hp
  have pc : ∀ k, B.coord k p = B.coord k (q (pick k)) := by
    intro k
    have := congrFun (B.equivFun.apply_symm_apply (fun k => B.coord k (q (pick k)))) k
    rw [← hp, B.equivFun_apply] at this
    rwa [Module.Basis.coord_apply]
  have good : ∀ i k, k ≠ .inl i → B.coord k p = B.coord k (q i) := by
    intro i k ki
    rw [pc]
    by_cases h : pick k = i
    · rw [h]
    · exact coord _ _ h k (hpick k) ki
  have wedge : ∀ i, bv (e i) p = bv (e i) (q i) := by
    intro i
    have : p + q i = B.coord (.inl i) (p + q i) • e i := by
      apply B.ext_elem
      intro k
      rw [map_smul, Finsupp.smul_apply, show e i = B (.inl i) from (Binl i).symm,
        Module.Basis.repr_self]
      by_cases h : k = .inl i
      · rw [h, Finsupp.single_eq_same, smul_eq_mul, mul_one, Module.Basis.coord_apply]
      · rw [Finsupp.single_eq_of_ne h, smul_zero, ← Module.Basis.coord_apply, map_add,
          good i k h]
        exact ZModModule.add_self _
    have z : bv (e i) (p + q i) = 0 := by
      rw [this]
      rcases zmod2_cases (B.coord (.inl i) (p + q i)) with h | h <;> rw [h]
      · rw [zero_smul, bv_zero_right]
      · rw [one_smul, bv_self]
    rw [bv_add_right] at z
    have := congrArg (· + bv (e i) (q i)) z
    rwa [add_assoc, m2, add_zero, zero_add] at this
  have onA : ∀ a ∈ A, D a = bv a p := by
    let L : A →+ Bv E := AddMonoidHom.mk' (fun a => D a.1 + bv a.1 p) fun a c => by
      rw [AddMemClass.coe_add, add _ a.2 _ c.2, bv_add_left]
      abel
    have : L.toZModLinearMap 2 = 0 := by
      refine bA.ext fun i => ?_
      change D (e i) + bv (e i) p = 0
      rw [De, wedge, m2]
    intro a ha
    have h : D a + bv a p = 0 := LinearMap.congr_fun this ⟨a, ha⟩
    have := congrArg (· + bv a p) h
    rwa [add_assoc, m2, add_zero, zero_add] at this
  have p0 : p ≠ 0 := by
    intro h
    obtain ⟨z, hz⟩ := ne
    apply hz
    by_cases m : z ∈ A
    · change D z = 0
      rw [onA z m, h, bv_zero_right]
    · exact outside z m
  obtain ⟨b, b1, -⟩ := exists_separating (⊥ : Submodule (ZMod 2) E) (v := p)
    (by rwa [Submodule.mem_bot])
  refine no_single A h4 big K hK K0 b (fun z bz z0 => ?_) ⟨p, b1⟩
  obtain ⟨g, g1, -⟩ := exists_separating (⊥ : Submodule (ZMod 2) E) (v := z)
    (by rwa [Submodule.mem_bot])
  by_cases m : z ∈ A
  · have h := congrFun (congrFun (onA z m) b) g
    simp only [hD, bv, bz, g1, b1, zero_mul, zero_add, one_mul, mul_one, mul_zero, add_zero] at h
    exact iff_of_true h m
  · have h := congrFun (congrFun (outside z m) b) g
    simp only [bv, bz, g1, zero_mul, zero_add, one_mul, Pi.zero_apply] at h
    exact iff_of_false (by rw [h]; exact zero_ne_one) m

lemma Deg.of_inj {k : ℕ} {f : E → M} (φ : M →+ N) (inj : Function.Injective φ)
    (h : Deg k fun x => φ (f x)) : Deg k f := by
  induction k generalizing f with
  | zero => exact fun x y => inj (h x y)
  | succ k ih =>
    intro a
    exact ih (by simpa only [map_sub] using h a)

lemma deg_one_of_affine {F G : Type*} [AddCommGroup F] [AddCommGroup G] (f : F → G)
    (c2 : ∀ v : G, v + v = 0) (h : ∀ x y, f (x + y) + f x + f y + f 0 = 0) : Deg 1 f := by
  intro a x y
  have neg : ∀ v : G, -v = v := fun v => neg_eq_of_add_eq_zero_left (c2 v)
  have e : ∀ x, f (x + a) - f x = f a + f 0 := by
    intro x
    have := h x a
    rw [sub_eq_add_neg, neg]
    have this' := congrArg (· + (f a + f 0)) this
    simp only [zero_add] at this'
    rw [← this', show f (x + a) + f x + f a + f 0 + (f a + f 0)
      = f (x + a) + f x + (f a + f a) + (f 0 + f 0) by abel, c2, c2, add_zero, add_zero]
  change f (x + a) - f x = f (y + a) - f y
  rw [e, e]

set_option maxHeartbeats 1000000 in
/-- **Stability lemma.** A quadratic self-map of a binary space of dimension at least five which
takes `z` into `{0, z}` on more than three quarters of the inputs is an affine scalar times the
identity, up to a constant on a codimension-two affine set. -/
theorem near_scalar (K : E → E) (hK : Deg 2 K) (K0 : K 0 = 0) (big : 32 ≤ Fintype.card E)
    (few : 4 * (univ.filter fun z => K z ≠ 0 ∧ K z ≠ z).card < Fintype.card E) :
    ∃ (ψ : E → ZMod 2) (α β : E →+ ZMod 2) (p : E),
      (∀ x y, ψ (x + y) + ψ x + ψ y + ψ 0 = 0) ∧
      (∀ z, K z = ψ z • z + (α z * β z) • p) ∧
      4 * (univ.filter fun z => α z * β z = 1).card ≤ Fintype.card E := by
  classical
  have m2 : ∀ v : Bv E, v + v = 0 := fun v => ZModModule.add_self v
  set D : E → Bv E := fun z => bv z (K z) with hD
  have d3 : Deg 3 D := Deg.bilin bvHom (Deg.hom (AddMonoidHom.id E)) hK
  have D0 : D 0 = 0 := by simp only [hD, bv_zero_left]
  have Dne : ∀ z, D z ≠ 0 ↔ K z ≠ 0 ∧ K z ≠ z := by
    intro z
    constructor
    · intro h
      obtain ⟨-, k0, zk⟩ := bv_ne h
      exact ⟨k0, Ne.symm zk⟩
    · rintro ⟨k0, kz⟩ h
      have z0 : z ≠ 0 := fun e => k0 (by rw [e, K0])
      obtain ⟨f, f1, f0⟩ := exists_separating (Submodule.span (ZMod 2) {K z}) (v := z) (by
        rw [Submodule.mem_span_singleton]
        rintro ⟨a, ha⟩
        rcases zmod2_cases a with rfl | rfl
        · exact z0 (by rw [← ha, zero_smul])
        · exact kz (by rwa [one_smul] at ha))
      obtain ⟨g, g1, g0⟩ := exists_separating (Submodule.span (ZMod 2) {z}) (v := K z) (by
        rw [Submodule.mem_span_singleton]
        rintro ⟨a, ha⟩
        rcases zmod2_cases a with rfl | rfl
        · exact k0 (by rw [← ha, zero_smul])
        · exact kz (by rw [← ha, one_smul]))
      have a := f0 (K z) (Submodule.mem_span_singleton_self _)
      have b := g0 z (Submodule.mem_span_singleton_self _)
      have := congrFun (congrFun h f) g
      simp [hD, bv, f1, g1, a, b] at this
  set S : Finset E := univ.filter fun z => D z ≠ 0 with hS
  have memS : ∀ z, z ∈ S ↔ D z ≠ 0 := fun z => by simp [hS]
  have fewS : 4 * S.card < Fintype.card E := by
    have : S = univ.filter fun z => K z ≠ 0 ∧ K z ≠ z := by
      ext z
      simp [memS, Dne]
    rwa [this]
  have two : ∃ a b : E, a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b := by
    have : 2 < (univ : Finset E).card := by rw [card_univ]; omega
    obtain ⟨a, -, b, -, c, -, ab, ac, bc⟩ := two_lt_card.mp this
    by_cases a0 : a = 0
    · exact ⟨b, c, a0 ▸ Ne.symm ab, a0 ▸ Ne.symm ac, bc⟩
    by_cases b0 : b = 0
    · exact ⟨a, c, a0, b0 ▸ Ne.symm bc, ac⟩
    exact ⟨a, b, a0, b0, ab⟩
  have Dz : ∀ z, D z = 0 → K z = 0 ∨ K z = z := by
    intro z h
    by_contra c
    push Not at c
    exact (Dne z).mpr c h
  rcases S.eq_empty_or_nonempty with none | some
  · have all : ∀ z, K z = 0 ∨ K z = z := by
      intro z
      refine Dz z (by_contra fun h => ?_)
      have := (memS z).mpr h
      rw [none] at this
      exact notMem_empty _ this
    obtain ⟨ψ, aff, val⟩ := scalar_of_forall K hK K0 all two
    refine ⟨ψ, 0, 0, 0, aff, fun z => by simp [val z], ?_⟩
    simp
  -- the span of the values of the wedge map
  set P : Submodule (ZMod 2) (Bv E) := Submodule.span (ZMod 2) (Set.range D) with hP
  have DP : ∀ z, D z ∈ P := fun z => Submodule.subset_span ⟨z, rfl⟩
  let D' : E → P := fun z => ⟨D z, DP z⟩
  have d3' : Deg 3 D' := Deg.of_inj P.subtype.toAddMonoidHom Subtype.val_injective d3
  set R := Fintype.card P with hR
  set N := Fintype.card E with hN
  set e := S.card with he
  have epos : 0 < e := some.card_pos
  have supp' : ∀ l : P →+ ZMod 2, supp (fun z => l (D' z)) = S.filter fun z => l (D' z) ≠ 0 := by
    intro l
    ext z
    rw [mem_supp, mem_filter, memS]
    refine ⟨fun h => ⟨fun c => h ?_, h⟩, And.right⟩
    have : D' z = 0 := Subtype.ext c
    rw [this, map_zero]
  have nonzero : ∀ l : P →+ ZMod 2, l ≠ 0 → ∃ z, l (D' z) ≠ 0 := by
    intro l hl
    by_contra c
    push Not at c
    apply hl
    refine AddMonoidHom.ext fun w => ?_
    have : l.toZModLinearMap 2 = 0 := by
      refine LinearMap.ext_on_range (v := D') ?_ fun z => c z
      exact Submodule.span_range_subtype_eq_top_iff P DP |>.mpr rfl
    exact LinearMap.congr_fun this w
  have heavy : ∀ l : P →+ ZMod 2, l ≠ 0 → N ≤ 8 * (supp fun z => l (D' z)).card := by
    intro l hl
    exact card_le_supp (d3'.map l) (nonzero l hl)
  have cardDual : Fintype.card (P →+ ZMod 2) = R := card_fn
  -- each nonzero value is detected by half of the functionals
  have halfc : ∀ w : P, w ≠ 0 → 2 * (univ.filter fun l : P →+ ZMod 2 => l w ≠ 0).card = R := by
    intro w hw
    have h := sum_sg_fn w
    rw [ite_eq_right hw] at h
    have : ∀ l : P →+ ZMod 2, sg (l w) = 1 - 2 * (if l w ≠ 0 then 1 else 0) := by
      intro l
      rcases zmod2_cases (l w) with a | a <;> rw [a] <;> decide
    rw [sum_congr rfl fun l _ => this l, sum_sub_distrib, ← mul_sum, sum_boole, sum_const,
      card_univ, cardDual, nsmul_eq_mul, mul_one] at h
    omega
  have total : 2 * ∑ l ∈ univ.erase (0 : P →+ ZMod 2), (supp fun z => l (D' z)).card = e * R := by
    have h0 : supp (fun z => (0 : P →+ ZMod 2) (D' z)) = ∅ := by
      ext z
      simp [mem_supp]
    rw [sum_erase univ (f := fun l : P →+ ZMod 2 => (supp fun z => l (D' z)).card)
      (by rw [h0, card_empty])]
    have : ∑ l : P →+ ZMod 2, (supp fun z => l (D' z)).card
        = ∑ z ∈ S, (univ.filter fun l : P →+ ZMod 2 => l (D' z) ≠ 0).card := by
      simp only [supp', card_filter]
      exact sum_comm
    rw [this, mul_sum, sum_congr rfl fun z hz => halfc (D' z) (fun c => (memS z).mp hz
      (Subtype.ext_iff.mp c)), sum_const, smul_eq_mul]
  have cardE : (univ.erase (0 : P →+ ZMod 2)).card = R - 1 := by
    rw [card_erase_of_mem (mem_univ _), card_univ, cardDual]
  have low : (R - 1) * N ≤ 4 * (e * R) := by
    have := sum_le_sum (s := univ.erase (0 : P →+ ZMod 2)) (f := fun _ => N)
      (g := fun l => 8 * (supp fun z => l (D' z)).card)
      fun l hl => heavy l (ne_of_mem_erase hl)
    rw [sum_const, cardE, smul_eq_mul, ← mul_sum] at this
    omega
  obtain ⟨d, hd⟩ := card_eq_two_pow E
  obtain ⟨r, hr⟩ := card_eq_two_pow P
  rw [← hN] at hd
  rw [← hR] at hr
  have R2 : 2 ≤ R := by
    obtain ⟨z, hz⟩ := some
    have : 1 < Fintype.card P := Fintype.one_lt_card_iff.mpr
      ⟨D' z, 0, fun c => (memS z).mp hz (Subtype.ext_iff.mp c)⟩
    omega
  have eN : 4 * e + 4 ≤ N := by
    have d5 : 5 ≤ d := (Nat.pow_le_pow_iff_right one_lt_two).mp (by rw [← hd]; exact big)
    have : 4 ∣ N := by
      rw [hd]
      exact pow_dvd_pow 2 (show 2 ≤ d by omega)
    omega
  have RN : 4 * R ≤ N := by
    have a : 4 * (e * R) + 4 * R ≤ N * R := by
      have := Nat.mul_le_mul_right R eN
      linarith
    have b : (R - 1) * N + N = N * R := by
      rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel (by omega), mul_comm]
    omega
  -- plane counting
  have zplane : ∀ z ∈ S, z ∈ plane (D z) := by
    intro z hz
    have h := (memS z).mp hz
    obtain ⟨z0, -, -⟩ := bv_ne h
    exact mem_plane.mpr ⟨z0, tri_bv_self _ _⟩
  have Ddec : ∀ z, Dec (D z) := fun z => ⟨z, K z, rfl⟩
  have count : ∀ v : P, v ≠ 0 → Dec v.1 →
      e + ((univ.filter fun w : P => ¬Dec w.1).card) + 1 ≤ 2 * R := by
    intro v v0 dv
    have v0' : v.1 ≠ 0 := fun c => v0 (Subtype.ext c)
    set T := S.filter fun z => z ∉ plane v.1 with hT
    set c : P → ℕ := fun w => (T.filter fun z => D' z = w).card with hc
    set n : P → ℕ := fun w => if Dec w.1 then 0 else 1 with hn
    have eT : e ≤ 3 + T.card := by
      have h1 : (S.filter fun z => z ∈ plane v.1).card + T.card = e :=
        card_filter_add_card_filter_not _
      have h2 : (S.filter fun z => z ∈ plane v.1).card ≤ 3 := by
        rw [← card_plane dv v0']
        exact card_le_card fun z hz => (mem_filter.mp hz).2
      omega
    have c3 : ∀ w : P, c w ≤ 3 - 3 * n w := by
      intro w
      by_cases h : c w = 0
      · omega
      obtain ⟨z, hz⟩ := card_pos.mp (Nat.pos_of_ne_zero h)
      rw [mem_filter] at hz
      have zS := (mem_filter.mp hz.1).1
      have wz : w.1 = D z := by rw [← hz.2]
      have dw : Dec w.1 := wz ▸ Ddec z
      have w0 : w.1 ≠ 0 := wz ▸ (memS z).mp zS
      have : c w ≤ (plane w.1).card := by
        refine card_le_card fun y hy => ?_
        rw [mem_filter] at hy
        have wy : w.1 = D y := by rw [← hy.2]
        rw [wy]
        exact zplane y (mem_filter.mp hy.1).1
      rw [card_plane dw w0] at this
      simp only [hn, ite_eq_left dw]
      omega
    -- a decomposable value whose plane meets that of `v` uses at most two further points
    have c2 : ∀ w : P, w ≠ 0 → Dec w.1 → Dec (w.1 + v.1) → c w ≤ 2 := by
      intro w w0 dw dwv
      have w0' : w.1 ≠ 0 := fun h => w0 (Subtype.ext h)
      obtain ⟨x, xw, xv⟩ := planes_meet dw dv w0' v0' dwv
      have : c w ≤ ((plane w.1).erase x).card := by
        refine card_le_card fun y hy => ?_
        rw [mem_filter] at hy
        have wy : w.1 = D y := by rw [← hy.2]
        have yT := mem_filter.mp hy.1
        refine mem_erase.mpr ⟨fun h => yT.2 (h ▸ xv), ?_⟩
        rw [wy]
        exact zplane y yT.1
      rw [card_erase_of_mem xw, card_plane dw w0'] at this
      exact this
    have PP : ∀ w : P, w.1 + w.1 = 0 := fun w => m2 _
    have vv : v + v = 0 := Subtype.ext (m2 _)
    have pair : ∀ w ∈ (univ.erase (0 : P)).erase v, c w + c (w + v) + 2 * (n w + n (w + v))
        ≤ 4 + (n w + n (w + v)) := by
      intro w hw
      rw [mem_erase, mem_erase] at hw
      obtain ⟨wv, w0, -⟩ := hw
      have s0 : w + v ≠ 0 := fun h => wv (by
        have := congrArg (· + v) h
        simpa [add_assoc, vv] using this)
      have back : w + v + v = w := by rw [add_assoc, vv, add_zero]
      have a := c3 w
      have b := c3 (w + v)
      have n1 : n w ≤ 1 := by simp only [hn]; split_ifs <;> omega
      have n2 : n (w + v) ≤ 1 := by simp only [hn]; split_ifs <;> omega
      by_cases h1 : Dec w.1 <;> by_cases h2 : Dec (w + v).1
      · have x := c2 w w0 h1 h2
        have y := c2 (w + v) s0 h2 (by
          rw [show (w + v).1 + v.1 = w.1 by rw [← Submodule.coe_add, back]]
          exact h1)
        omega
      all_goals
        have n1' : n w = if Dec w.1 then 0 else 1 := rfl
        have n2' : n (w + v) = if Dec (w + v).1 then 0 else 1 := rfl
        simp only [h1, h2, ite_true, ite_false] at n1' n2'
        omega
    set W := (univ.erase (0 : P)).erase v with hW
    have Wc : W.card = R - 2 := by
      rw [hW, card_erase_of_mem (mem_erase.mpr ⟨v0, mem_univ _⟩), card_erase_of_mem (mem_univ _),
        card_univ, ← hR]
      omega
    have invo : ∀ f : P → ℕ, ∑ w ∈ W, f (w + v) = ∑ w ∈ W, f w := by
      intro f
      have back : ∀ w : P, w + v + v = w := fun w => by rw [add_assoc, vv, add_zero]
      have stay : ∀ w ∈ W, w + v ∈ W := by
        intro w hw
        rw [hW, mem_erase, mem_erase] at hw ⊢
        refine ⟨fun h => hw.2.1 ?_, fun h => hw.1 ?_, mem_univ _⟩
        · have := congrArg (· + v) h
          simpa [back, vv] using this
        · have := congrArg (· + v) h
          simpa [back] using this
      exact sum_nbij' (· + v) (· + v) stay stay (fun w _ => back w) (fun w _ => back w)
        fun _ _ => rfl
    have Tsum : T.card = ∑ w ∈ W, c w := by
      refine card_eq_sum_card_fiberwise fun z hz => ?_
      have zT := mem_filter.mp hz
      rw [hW, mem_coe, mem_erase, mem_erase]
      refine ⟨fun h => zT.2 ?_, fun h => (memS z).mp zT.1 (Subtype.ext_iff.mp h), mem_univ _⟩
      have : v.1 = D z := by rw [← h]
      rw [this]
      exact zplane z zT.1
    have sum := sum_le_sum pair
    simp only [sum_add_distrib, ← mul_sum, invo c, invo n, sum_const, smul_eq_mul, Wc] at sum
    have nW : (univ.filter fun w : P => ¬Dec w.1).card ≤ ∑ w ∈ W, n w := by
      have : ∑ w ∈ W, n w = (W.filter fun w => ¬Dec w.1).card := by
        rw [card_filter]
        exact sum_congr rfl fun w _ => by simp only [hn]; split_ifs <;> rfl
      rw [this]
      refine card_le_card fun w hw => ?_
      have nd := (mem_filter.mp hw).2
      rw [mem_filter, hW, mem_erase, mem_erase]
      refine ⟨⟨fun h => nd (h ▸ dv), fun h => nd ?_, mem_univ _⟩, nd⟩
      rw [h]
      exact ⟨0, 0, (bv_self 0).symm⟩
    omega
  obtain ⟨z1, hz1⟩ := some
  have v0 : D' z1 ≠ 0 := fun c => (memS z1).mp hz1 (Subtype.ext_iff.mp c)
  have cnt := count (D' z1) v0 (Ddec z1)
  have small : N < 16 * R := by
    by_contra c
    push Not at c
    have a : (R - 1) * (16 * R) ≤ 4 * (e * R) := le_trans (Nat.mul_le_mul_left _ c) low
    have b : e + 1 ≤ 2 * R := by omega
    have b' := Nat.mul_le_mul_right R b
    have c' : (R - 1) * (16 * R) + 16 * R = 16 * (R * R) := by
      rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel (by omega)]
      ring
    have d' := Nat.mul_le_mul_right R R2
    linarith
  have cases : N = 4 * R ∨ N = 8 * R := by
    have a : r + 2 ≤ d := (Nat.pow_le_pow_iff_right one_lt_two).mp (by
      rw [pow_add, ← hr, ← hd]
      omega)
    have b : d < r + 4 := (Nat.pow_lt_pow_iff_right one_lt_two).mp (by
      rw [pow_add, ← hr, ← hd]
      omega)
    rcases (show d = r + 2 ∨ d = r + 3 by omega) with h | h
    · left
      rw [hd, h, pow_add, ← hr, mul_comm]
      rfl
    · right
      rw [hd, h, pow_add, ← hr, mul_comm]
      rfl
  have sum_val : ∀ w : P, ∀ z, D' z = w → w ≠ 0 → z ∈ plane w.1 := by
    intro w z h w0
    have wz : w.1 = D z := by rw [← h]
    rw [wz]
    exact zplane z ((memS z).mpr fun c => w0 (Subtype.ext (wz.trans c)))
  -- when all values are decomposable the planes meet in a point or lie in a three-space
  have geometry : (∀ w ∈ P, Dec w) → 4 ≤ R →
      (∃ p : E, p ≠ 0 ∧ ∀ w ∈ P, w ≠ 0 → p ∈ plane w) ∨
      (∃ q s t : E, (∀ w ∈ P, w ≠ 0 → ∀ x ∈ plane w,
          x ∈ Submodule.span (ZMod 2) ({q, s, t} : Set E)) ∧
        LinearIndependent (ZMod 2) ![q, s, t] ∧ R ≤ 8) := by
    intro dec R4
    by_cases common : ∃ p : E, p ≠ 0 ∧ ∀ w ∈ P, w ≠ 0 → p ∈ plane w
    · exact Or.inl common
    right
    push Not at common
    have twoP : ∃ w1 ∈ P, ∃ w2 ∈ P, w1 ≠ 0 ∧ w2 ≠ 0 ∧ w1 ≠ w2 := by
      have : 2 < (univ : Finset P).card := by rw [card_univ]; omega
      obtain ⟨a, -, b, -, c, -, ab, ac, bc⟩ := two_lt_card.mp this
      have pick : ∃ a b : P, a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b := by
        by_cases a0 : a = 0
        · exact ⟨b, c, a0 ▸ Ne.symm ab, a0 ▸ Ne.symm ac, bc⟩
        by_cases b0 : b = 0
        · exact ⟨a, c, a0, b0 ▸ Ne.symm bc, ac⟩
        exact ⟨a, b, a0, b0, ab⟩
      obtain ⟨x, y, x0, y0, xy⟩ := pick
      exact ⟨x.1, x.2, y.1, y.2, fun h => x0 (Subtype.ext h), fun h => y0 (Subtype.ext h),
        fun h => xy (Subtype.ext h)⟩
    obtain ⟨q, s, t, inT, ind⟩ := three_space P dec twoP common
    refine ⟨q, s, t, inT, ind, ?_⟩
    set Q : Submodule (ZMod 2) (Bv E) :=
      Submodule.span (ZMod 2) (Set.range ![bv q s, bv q t, bv s t]) with hQ
    have gen : ∀ x ∈ Submodule.span (ZMod 2) ({q, s, t} : Set E),
        ∀ y ∈ Submodule.span (ZMod 2) ({q, s, t} : Set E), bv x y ∈ Q := by
      have base : ∀ x ∈ ({q, s, t} : Set E), ∀ y ∈ ({q, s, t} : Set E), bv x y ∈ Q := by
        have g : ∀ i, ![bv q s, bv q t, bv s t] i ∈ Q := fun i => Submodule.subset_span ⟨i, rfl⟩
        have g0 : bv q s ∈ Q := g 0
        have g1 : bv q t ∈ Q := g 1
        have g2 : bv s t ∈ Q := g 2
        rintro x (rfl | rfl | rfl) y (rfl | rfl | rfl) <;>
          first
            | (rw [bv_self]; exact Q.zero_mem)
            | assumption
            | (rw [bv_comm]; assumption)
      intro x hx y hy
      induction hx, hy using Submodule.span_induction₂ with
      | mem_mem x y hx hy => exact base x hx y hy
      | zero_left y _ => rw [bv_zero_left]; exact Q.zero_mem
      | zero_right x _ => rw [bv_zero_right]; exact Q.zero_mem
      | add_left x y z _ _ _ a b => rw [bv_add_left]; exact Q.add_mem a b
      | add_right x y z _ _ _ a b => rw [bv_add_right]; exact Q.add_mem a b
      | smul_left c x y _ _ a =>
        rcases zmod2_cases c with rfl | rfl
        · rw [zero_smul, bv_zero_left]; exact Q.zero_mem
        · rwa [one_smul]
      | smul_right c x y _ _ a =>
        rcases zmod2_cases c with rfl | rfl
        · rw [zero_smul, bv_zero_right]; exact Q.zero_mem
        · rwa [one_smul]
    have PQ : P ≤ Q := by
      intro w hw
      by_cases w0 : w = 0
      · rw [w0]
        exact Q.zero_mem
      obtain ⟨a, b, ab⟩ := dec w hw
      have nz : bv a b ≠ 0 := ab ▸ w0
      have pl : plane w = line a b := by rw [ab, plane_bv nz]
      have m1 : a ∈ plane w := by rw [pl, line]; simp
      have m2' : b ∈ plane w := by rw [pl, line]; simp
      rw [ab]
      exact gen a (inT w hw w0 a m1) b (inT w hw w0 b m2')
    have Qc : Fintype.card Q ≤ 8 := by
      have := finrank_range_le_card (R := ZMod 2) ![bv q s, bv q t, bv s t]
      rw [Fintype.card_fin] at this
      change Module.finrank (ZMod 2) Q ≤ 3 at this
      rw [Module.card_eq_pow_finrank (K := ZMod 2), ZMod.card]
      exact Nat.pow_le_pow_right two_pos this
    exact le_trans (Fintype.card_le_of_injective (Submodule.inclusion PQ)
      (Submodule.inclusion_injective PQ)) Qc
  -- a three-space containing the planes has eight elements
  have span8 : ∀ q s t : E, LinearIndependent (ZMod 2) ![q, s, t] →
      Nat.card (Submodule.span (ZMod 2) ({q, s, t} : Set E)) = 8 := by
    intro q s t ind
    have rg : Set.range ![q, s, t] = {q, s, t} := by
      simp only [Matrix.range_cons, Matrix.range_empty, Set.union_empty, Set.singleton_union]
    rw [← rg, Nat.card_eq_fintype_card, Module.card_eq_pow_finrank (K := ZMod 2), ZMod.card,
      finrank_span_eq_card ind, Fintype.card_fin]
    rfl
  -- the support cannot lie in a subgroup of index four
  have noA : ∀ A : Submodule (ZMod 2) E, 4 * Nat.card A = N → (∀ z ∈ S, z ∈ A) → False := by
    intro A h4 sub
    refine linear_support_impossible K hK K0 big A h4 (fun z hz => by_contra fun c => ?_)
      ⟨z1, (memS z1).mp hz1⟩
    exact hz (sub z ((memS z).mpr c))
  -- a common point gives such a subgroup when `N = 8 R`
  have common8 : ∀ p : E, p ≠ 0 → (∀ w ∈ P, Dec w) → (∀ w ∈ P, w ≠ 0 → p ∈ plane w) →
      N = 8 * R → False := by
    intro p p0 dec cp h8
    set L : E →ₗ[ZMod 2] Bv E := (bvHom p).toZModLinearMap 2 with hL
    set A : Submodule (ZMod 2) E := P.comap L with hA
    have memA : ∀ x, x ∈ A ↔ bv p x ∈ P := fun x => Iff.rfl
    have fib : ∀ w : P, (univ.filter fun x => bv p x = w.1).card = 2 := by
      intro w
      have ker : ∀ x, bv p x = 0 ↔ x = 0 ∨ x = p := by
        intro x
        constructor
        · intro h
          by_contra c
          push Not at c
          have ind : LinearIndependent (ZMod 2) ![p, x] := by
            rw [Fintype.linearIndependent_iff]
            intro g hg
            simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at hg
            obtain ⟨a, b⟩ := pair_zero p0 c.1 (Ne.symm c.2) hg
            intro i
            fin_cases i <;> assumption
          obtain ⟨f, f1, f0⟩ := dual_family ind 0
          obtain ⟨g, g1, g0⟩ := dual_family ind 1
          have a : f x = 0 := f0 1 (by decide)
          have b : g p = 0 := g0 0 (by decide)
          have f1' : f p = 1 := f1
          have g1' : g x = 1 := g1
          have := congrFun (congrFun h f) g
          simp [bv, a, b, f1', g1'] at this
        · rintro (rfl | rfl)
          · exact bv_zero_right _
          · exact bv_self _
      have ex : ∃ y, w.1 = bv p y := by
        by_cases w0 : w.1 = 0
        · exact ⟨0, by rw [w0, bv_zero_right]⟩
        exact exists_of_mem_plane (dec _ w.2) w0 (cp _ w.2 w0)
      obtain ⟨y, hy⟩ := ex
      have : (univ.filter fun x => bv p x = w.1) = {y, y + p} := by
        ext x
        rw [mem_filter, mem_insert, mem_singleton]
        simp only [mem_univ, true_and]
        have : bv p x = w.1 ↔ bv p (x + y) = 0 := by
          rw [bv_add_right, hy]
          constructor
          · intro h
            rw [h, m2]
          · intro h
            have := congrArg (· + bv p y) h
            rwa [add_assoc, m2, add_zero, zero_add] at this
        rw [this, ker]
        constructor
        · rintro (h | h)
          · exact Or.inl (eq_of_add h)
          · refine Or.inr ?_
            rw [← h, add_comm x y, ← add_assoc, char2, zero_add]
        · rintro (rfl | rfl)
          · exact Or.inl (char2 _)
          · refine Or.inr ?_
            rw [add_right_comm, char2, zero_add]
      rw [this, card_pair]
      intro h
      exact p0 (by
        have := congrArg (y + ·) h
        simpa [← add_assoc, char2] using this.symm)
    have Ac : Fintype.card A = 2 * R := by
      have : (univ.filter fun x => x ∈ A).card = 2 * R := by
        have h := card_eq_sum_card_fiberwise (f := fun x => if h : bv p x ∈ P then ⟨_, h⟩ else 0)
          (s := univ.filter fun x => x ∈ A) (t := (univ : Finset P)) (by simp)
        rw [h, sum_congr rfl (g := fun _ => 2), sum_const, card_univ, ← hR, smul_eq_mul, mul_comm]
        intro w _
        refine Eq.trans ?_ (fib w)
        congr 1
        ext x
        simp only [mem_filter, mem_univ, true_and, memA]
        constructor
        · rintro ⟨h, e⟩
          rw [dite_eq_left h] at e
          exact Subtype.ext_iff.mp e
        · intro e
          have h : bv p x ∈ P := e ▸ w.2
          exact ⟨h, by rw [dite_eq_left h]; exact Subtype.ext e⟩
      rw [← this]
      exact Fintype.card_subtype _
    refine noA A (by rw [Nat.card_eq_fintype_card, Ac]; omega) fun z hz => ?_
    rw [memA]
    have h := (memS z).mp hz
    have w0 : D z ≠ 0 := h
    have pz := cp _ (DP z) w0
    by_cases e' : p = z
    · rw [e', bv_self]
      exact P.zero_mem
    rw [← eq_bv_of_mem (Ddec z) w0 pz (zplane z hz) e']
    exact DP z
  rcases cases with h4 | h8
  swap
  · -- `N = 8 R` is impossible
    exfalso
    have R4 : 4 ≤ R := by omega
    have eR : 2 * R ≤ e + 2 := by
      have a : (R - 1) * (8 * R) ≤ 4 * (e * R) := h8 ▸ low
      have b : (R - 1) * (8 * R) + 8 * R = 4 * (2 * R * R) := by
        rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel (by omega)]
        ring
      have c : 2 * R * R ≤ (e + 2) * R := by
        have : (e + 2) * R = e * R + 2 * R := by ring
        omega
      exact Nat.le_of_mul_le_mul_right c (by omega)
    have nd1 : (univ.filter fun w : P => ¬Dec w.1).card ≤ 1 := by omega
    by_cases alld : ∀ w ∈ P, Dec w
    · rcases geometry alld R4 with ⟨p, p0, cp⟩ | ⟨q, s, t, inT, ind, R8⟩
      · exact common8 p p0 alld cp h8
      set T := Submodule.span (ZMod 2) ({q, s, t} : Set E) with hT
      have sub : ∀ z ∈ S, z ∈ T := fun z hz =>
        inT _ (DP z) ((memS z).mp hz) z (zplane z hz)
      have T8 : Nat.card T = 8 := span8 q s t ind
      have e7 : e ≤ 7 := by
        have : S ⊆ (univ.filter fun x => x ∈ T).erase 0 := by
          intro z hz
          refine mem_erase.mpr ⟨(bv_ne ((memS z).mp hz)).1, mem_filter.mpr ⟨mem_univ _, sub z hz⟩⟩
        have := card_le_card this
        have cT : (univ.filter fun x => x ∈ T).card = Nat.card T := by
          rw [Nat.card_eq_fintype_card]
          exact (Fintype.card_subtype _).symm
        rw [card_erase_of_mem (mem_filter.mpr ⟨mem_univ _, T.zero_mem⟩), cT, ← he] at this
        omega
      have R4' : R = 4 := by
        have : r < 3 := by
          by_contra c
          have : 2 ^ 3 ≤ 2 ^ r := Nat.pow_le_pow_right two_pos (by omega)
          omega
        have : 2 ^ r ≤ 2 ^ 2 := Nat.pow_le_pow_right two_pos (by omega)
        omega
      exact noA T (by omega) sub
    push Not at alld
    obtain ⟨u, uP, und⟩ := alld
    have only : ∀ w ∈ P, ¬Dec w → w = u := by
      intro w hw nd
      have := card_le_one.mp nd1 ⟨w, hw⟩ (mem_filter.mpr ⟨mem_univ _, nd⟩)
        ⟨u, uP⟩ (mem_filter.mpr ⟨mem_univ _, und⟩)
      exact Subtype.ext_iff.mp this
    have dec0 : Dec (0 : Bv E) := ⟨0, 0, (bv_self 0).symm⟩
    have u0 : u ≠ 0 := fun h => und (h ▸ dec0)
    have deco : ∀ w ∈ P, w ≠ u → Dec w := fun w hw ne => by_contra fun nd => ne (only w hw nd)
    set v := (D' z1).1 with hv
    have vP : v ∈ P := DP z1
    have vd : Dec v := Ddec z1
    have vne : v ≠ 0 := (memS z1).mp hz1
    have vu : v ≠ u := fun h => und (h ▸ vd)
    set w := v + u with hw
    have wP : w ∈ P := P.add_mem vP uP
    have wu : w ≠ u := fun h => vne (by
      have := congrArg (· + u) h
      simpa [hw, add_assoc, m2] using this)
    have w0 : w ≠ 0 := fun h => vu (by
      have := congrArg (· + u) h
      simpa [hw, add_assoc, m2] using this)
    have wd : Dec w := deco w wP wu
    have vw : v + w = u := by rw [hw, ← add_assoc, m2, zero_add]
    have disj : ∀ x, x ∈ plane v → x ∈ plane w → False := by
      intro x xv xw
      obtain ⟨a, ha⟩ := exists_of_mem_plane vd vne xv
      obtain ⟨b, hb⟩ := exists_of_mem_plane wd w0 xw
      exact und ⟨x, a + b, by rw [← vw, ha, hb, bv_add_right]⟩
    rcases (show R = 4 ∨ 8 ≤ R by
      rcases (show r = 2 ∨ 3 ≤ r by
        have : 1 < r := (Nat.pow_lt_pow_iff_right one_lt_two).mp
          (show 2 ^ 1 < 2 ^ r by omega)
        omega) with h | h
      · exact Or.inl (by rw [hr, h]; rfl)
      · exact Or.inr (by rw [hr]; exact Nat.pow_le_pow_right two_pos h)) with R4' | R8
    · obtain ⟨l, l1, l0⟩ := exists_separating (Submodule.span (ZMod 2) {(⟨w, wP⟩ : P)})
        (v := ⟨v, vP⟩) (by
          rw [Submodule.mem_span_singleton]
          rintro ⟨a, ha⟩
          rcases zmod2_cases a with rfl | rfl
          · exact vne (by rw [zero_smul] at ha; exact (Subtype.ext_iff.mp ha).symm)
          · rw [one_smul] at ha
            have : w = v := Subtype.ext_iff.mp ha
            exact u0 (by rw [← vw, this, m2]))
      have lw : l ⟨w, wP⟩ = 0 := l0 _ (Submodule.mem_span_singleton_self _)
      have lne : l ≠ 0 := fun h => by simp [h] at l1
      have big' := heavy l lne
      have : (supp fun z => l (D' z)) ⊆ plane v := by
        intro z hz
        have hz' := mem_supp.mp hz
        -- the values are `0`, `v` or `w`
        have values : D' z = 0 ∨ D' z = ⟨v, vP⟩ ∨ D' z = ⟨w, wP⟩ := by
          by_contra c
          push Not at c
          have all4 : ({0, ⟨v, vP⟩, ⟨w, wP⟩, ⟨u, uP⟩} : Finset P) = univ := by
            refine eq_univ_of_card _ ?_
            have a1 : (⟨v, vP⟩ : P) ≠ 0 := fun h => vne (Subtype.ext_iff.mp h)
            have a2 : (⟨w, wP⟩ : P) ≠ 0 := fun h => w0 (Subtype.ext_iff.mp h)
            have a3 : (⟨u, uP⟩ : P) ≠ 0 := fun h => u0 (Subtype.ext_iff.mp h)
            have a4 : (⟨v, vP⟩ : P) ≠ ⟨w, wP⟩ := fun h => u0 (by
              rw [← vw, ← show v = w from Subtype.ext_iff.mp h, m2])
            have a5 : (⟨v, vP⟩ : P) ≠ ⟨u, uP⟩ := fun h => vu (Subtype.ext_iff.mp h)
            have a6 : (⟨w, wP⟩ : P) ≠ ⟨u, uP⟩ := fun h => wu (Subtype.ext_iff.mp h)
            rw [card_insert_of_notMem (by simp [Ne.symm a1, Ne.symm a2, Ne.symm a3]),
              card_insert_of_notMem (by simp [a4, a5]), card_pair a6, ← hR, R4']
          have := mem_univ (D' z)
          rw [← all4] at this
          simp only [mem_insert, mem_singleton] at this
          rcases this with h | h | h | h
          exacts [c.1 h, c.2.1 h, c.2.2 h, und (by
            have e : D z = u := Subtype.ext_iff.mp h
            rw [← e]
            exact Ddec z)]
        rcases values with h | h | h
        · exact absurd (by rw [h, map_zero]) hz'
        · exact sum_val _ z h (fun c => vne (Subtype.ext_iff.mp c))
        · exact absurd (by rw [h, lw]) hz'
      have := card_le_card this
      rw [card_plane vd vne] at this
      omega
    · have t : ∃ t : P, t ∉ ({0, ⟨v, vP⟩, ⟨w, wP⟩, ⟨u, uP⟩} : Finset P) := by
        by_contra c
        push Not at c
        have := card_le_card (show (univ : Finset P) ⊆ _ from fun x _ => c x)
        have four : ({0, ⟨v, vP⟩, ⟨w, wP⟩, ⟨u, uP⟩} : Finset P).card ≤ 4 :=
          card_le_four
        rw [card_univ, ← hR] at this
        omega
      obtain ⟨⟨t, tP⟩, ht⟩ := t
      simp only [mem_insert, mem_singleton, not_or, Subtype.ext_iff, ZeroMemClass.coe_zero] at ht
      obtain ⟨t0, tv, tw, tu⟩ := ht
      have td : Dec t := deco t tP tu
      have tvd : Dec (t + v) := deco _ (P.add_mem tP vP) fun h => tw (by
        have := congrArg (· + v) h
        simp only [add_assoc, m2, add_zero] at this
        rw [this, hw, add_comm])
      have twd : Dec (t + w) := deco _ (P.add_mem tP wP) fun h => tv (by
        have := congrArg (· + w) h
        simp only [add_assoc, m2, add_zero] at this
        rw [this, ← vw, add_assoc, m2, add_zero])
      obtain ⟨x, xt, xv⟩ := planes_meet td vd t0 vne tvd
      obtain ⟨y, yt, yw⟩ := planes_meet td wd t0 w0 twd
      have xy : x ≠ y := fun h => disj x xv (h ▸ yw)
      have tb := eq_bv_of_mem td t0 xt yt xy
      obtain ⟨x', hx'⟩ := exists_of_mem_plane vd vne xv
      obtain ⟨y', hy'⟩ := exists_of_mem_plane wd w0 yw
      have sumdec : Dec (v + w + t) := by
        refine deco _ (P.add_mem (P.add_mem vP wP) tP) fun h => t0 ?_
        rw [vw] at h
        have := congrArg (u + ·) h
        simpa [← add_assoc, m2] using this
      have shape : v + w + t = bv x (x' + y) + bv y y' := by
        rw [hx', hy', tb, bv_add_right]
        abel
      have n1 : bv x (x' + y) ≠ 0 := by
        intro h
        have : v + t = 0 := by
          rw [hx', tb, ← bv_add_right, h]
        exact tv (by
          have := congrArg (v + ·) this
          simpa [← add_assoc, m2] using this)
      have n2 : bv y y' ≠ 0 := hy' ▸ w0
      rw [shape] at sumdec
      obtain ⟨m, m1, m2'⟩ := planes_meet ⟨x, x' + y, rfl⟩ ⟨y, y', rfl⟩ n1 n2 sumdec
      rw [plane_bv n1, line] at m1
      rw [plane_bv n2] at m2'
      have mw : m ∈ plane w := by rw [hy', plane_bv n2]; exact m2'
      simp only [mem_insert, mem_singleton] at m1
      rcases m1 with h | h | h
      · exact disj x xv (h ▸ mw)
      · -- `x' + y` in the plane of `w` puts `x'` there too
        have my : x' + y ∈ plane w := h ▸ mw
        have nz : x' ≠ 0 := (bv_ne (hx' ▸ vne)).2.1
        have xv' : x' ∈ plane v := by
          rw [hx', plane_bv (hx' ▸ vne), line]
          simp
        have : x' ∈ plane w := by
          rw [hy', plane_bv n2, line] at my ⊢
          simp only [mem_insert, mem_singleton] at my ⊢
          rcases my with h' | h' | h'
          · exact absurd (by
              have := congrArg (· + y) h'
              simpa [add_assoc, char2] using this) nz
          · refine Or.inr (Or.inr ?_)
            have := congrArg (· + y) h'
            rw [add_comm y y']
            simpa [add_assoc, char2] using this
          · refine Or.inr (Or.inl ?_)
            have := congrArg (· + y) h'
            simp only [add_assoc, char2, add_zero] at this
            rw [this, add_comm y' y, ← add_assoc, char2, zero_add]
        exact disj x' xv' this
      · have my : x + (x' + y) ∈ plane w := h ▸ mw
        have xv'' : x + x' ∈ plane v := by
          rw [hx', plane_bv (hx' ▸ vne), line]
          simp
        have nz : x + x' ≠ 0 := (mem_plane.mp xv'').1
        have : x + x' ∈ plane w := by
          rw [← add_assoc, hy', plane_bv n2, line] at my
          rw [hy', plane_bv n2, line]
          simp only [mem_insert, mem_singleton] at my ⊢
          rcases my with h' | h' | h'
          · exact absurd (by
              have := congrArg (· + y) h'
              simpa [add_assoc, char2] using this) nz
          · refine Or.inr (Or.inr ?_)
            have := congrArg (· + y) h'
            rw [add_comm y y']
            simpa [add_assoc, char2] using this
          · refine Or.inr (Or.inl ?_)
            have := congrArg (· + y) h'
            simp only [add_assoc, char2, add_zero] at this
            rw [← add_assoc] at this
            rw [this, add_comm y y', add_assoc, char2, add_zero]
        exact disj _ xv'' this
  -- `N = 4 R`
  have R8 : 8 ≤ R := by omega
  have half8 : ∀ l : P →+ ZMod 2, l ≠ 0 → R ≤ 2 * (supp fun z => l (D' z)).card := by
    intro l hl
    have := heavy l hl
    omega
  have eR : e + 1 = R := by
    have lo := sum_le_sum (s := univ.erase (0 : P →+ ZMod 2)) (f := fun _ => R)
      (g := fun l => 2 * (supp fun z => l (D' z)).card)
      fun l hl => half8 l (ne_of_mem_erase hl)
    rw [sum_const, cardE, smul_eq_mul, ← mul_sum, total] at lo
    have : R - 1 ≤ e := Nat.le_of_mul_le_mul_right lo (by omega)
    omega
  have weight : ∀ l : P →+ ZMod 2, l ≠ 0 → 2 * (supp fun z => l (D' z)).card = R := by
    intro l hl
    have eq : ∑ _l ∈ univ.erase (0 : P →+ ZMod 2), R
        = ∑ l ∈ univ.erase (0 : P →+ ZMod 2), 2 * (supp fun z => l (D' z)).card := by
      rw [sum_const, cardE, smul_eq_mul, ← mul_sum, total]
      congr 1
      omega
    exact ((sum_eq_sum_iff_of_le fun l hl => half8 l (ne_of_mem_erase hl)).mp eq l
      (mem_erase.mpr ⟨hl, mem_univ _⟩)).symm
  have PP : ∀ w : P, w + w = 0 := fun w => Subtype.ext (m2 _)
  have uniq : ∀ w : P, w ≠ 0 → ∃ z, ∀ y, D' y = w ↔ y = z := by
    intro w w0
    have one : (S.filter fun z => D' z = w).card = 1 := by
      have inner : ∀ l : P →+ ZMod 2, l ≠ 0 → ∑ z ∈ S, sg (l (D' z)) = -1 := by
        intro l hl
        have : ∀ z, sg (l (D' z)) = 1 - 2 * (if l (D' z) ≠ 0 then 1 else 0) := by
          intro z
          rcases zmod2_cases (l (D' z)) with a | a <;> rw [a] <;> decide
        rw [sum_congr rfl fun z _ => this z, sum_sub_distrib, ← mul_sum, sum_boole, sum_const,
          nsmul_eq_mul, mul_one, ← supp' l, ← he]
        have := weight l hl
        omega
      have big' : ∑ l : P →+ ZMod 2, sg (l w) * ∑ z ∈ S, sg (l (D' z))
          = (R : ℤ) * (S.filter fun z => D' z = w).card := by
        have : ∀ z ∈ S, ∑ l : P →+ ZMod 2, sg (l w) * sg (l (D' z))
            = if D' z = w then (R : ℤ) else 0 := by
          intro z _
          have : ∀ l : P →+ ZMod 2, sg (l w) * sg (l (D' z)) = sg (l (w + D' z)) := fun l => by
            rw [map_add, sg_add]
          rw [sum_congr rfl fun l _ => this l, sum_sg_fn, cardDual]
          refine if_congr ⟨fun h => ?_, fun h => ?_⟩ rfl rfl
          · have := congrArg (w + ·) h
            simpa [← add_assoc, PP] using this
          · rw [h, PP]
        simp only [mul_sum]
        rw [sum_comm, sum_congr rfl this, sum_ite, sum_const, sum_const_zero, add_zero,
          nsmul_eq_mul, mul_comm]
      have split : ∑ l : P →+ ZMod 2, sg (l w) * ∑ z ∈ S, sg (l (D' z)) = (e : ℤ) + 1 := by
        have z0 : ∑ z ∈ S, sg ((0 : P →+ ZMod 2) (D' z)) = (e : ℤ) := by
          simp [sg, he]
        rw [← sum_erase_add _ _ (mem_univ (0 : P →+ ZMod 2)), z0,
          sum_congr rfl fun l hl => by rw [inner l (ne_of_mem_erase hl)]]
        have chars := sum_sg_fn w
        rw [ite_eq_right w0, ← sum_erase_add _ _ (mem_univ (0 : P →+ ZMod 2))] at chars
        have s0 : sg ((0 : P →+ ZMod 2) w) = 1 := by simp [sg]
        rw [s0] at chars ⊢
        rw [← sum_mul]
        linear_combination (-1 : ℤ) * chars
      rw [split] at big'
      have : (R : ℤ) * (S.filter fun z => D' z = w).card = (R : ℤ) * 1 := by
        rw [← big', mul_one]
        exact_mod_cast eR
      have := mul_left_cancel₀ (show (R : ℤ) ≠ 0 by exact_mod_cast (by omega : R ≠ 0)) this
      exact_mod_cast this
    obtain ⟨z, hz⟩ := card_eq_one.mp one
    refine ⟨z, fun y => ⟨fun h => ?_, fun h => ?_⟩⟩
    · have yS : y ∈ S := (memS y).mpr fun c => w0 (by
        rw [← h]
        exact Subtype.ext c)
      have : y ∈ S.filter fun z => D' z = w := mem_filter.mpr ⟨yS, h⟩
      rwa [hz, mem_singleton] at this
    · have : z ∈ S.filter fun z => D' z = w := by rw [hz]; exact mem_singleton_self _
      rw [h]
      exact (mem_filter.mp this).2
  have uniq' : ∀ w : P, ∃ z, w ≠ 0 → ∀ y, D' y = w ↔ y = z := by
    intro w
    by_cases h : w = 0
    · exact ⟨0, fun c => absurd h c⟩
    · obtain ⟨z, hz⟩ := uniq w h
      exact ⟨z, fun _ => hz⟩
  choose χ hχ using uniq'
  have Dχ : ∀ w : P, w ≠ 0 → D' (χ w) = w := fun w w0 => (hχ w w0 _).mpr rfl
  have Sχ : ∀ z ∈ S, D' z ≠ 0 ∧ z = χ (D' z) := by
    intro z hz
    have h : D' z ≠ 0 := fun c => (memS z).mp hz (Subtype.ext_iff.mp c)
    exact ⟨h, (hχ _ h z).mp rfl⟩
  have key : ∀ a b c : P, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → a ≠ c → b ≠ c → a + b + c ≠ 0 →
      χ a + χ b + χ c + χ (a + b + c) = 0 := by
    intro a b c a0 b0 c0 ab ac bc abc
    have PQ : ∀ x y : P, x + y = 0 → x = y := fun x y h => by
      have := congrArg (· + y) h
      simpa [add_assoc, PP] using this
    have sep : ∀ w : P, w ≠ a → w ≠ b → w ≠ c → w ≠ a + b + c →
        ∃ l : P →+ ZMod 2, l a = 1 ∧ l b = 1 ∧ l c = 1 ∧ l w = 0 := by
      intro w wa wb wc wabc
      have notin : a ∉ Submodule.span (ZMod 2) {a + b, a + c, w} := by
        intro h
        obtain ⟨x, z, hz, e1⟩ := Submodule.mem_span_insert.mp h
        obtain ⟨y1, y2, e2⟩ := Submodule.mem_span_pair.mp hz
        rw [← e2] at e1
        rcases zmod2_cases x with rfl | rfl <;> rcases zmod2_cases y1 with rfl | rfl <;>
          rcases zmod2_cases y2 with rfl | rfl <;>
          simp only [zero_smul, one_smul, add_zero, zero_add] at e1
        · exact a0 e1
        · exact wa e1.symm
        · exact c0 (by
            have := congrArg (a + ·) e1
            simpa [← add_assoc, PP] using this.symm)
        · refine wc (PQ c w ?_).symm
          have := congrArg (a + ·) e1
          simpa [← add_assoc, PP] using this.symm
        · exact b0 (by
            have := congrArg (a + ·) e1
            simpa [← add_assoc, PP] using this.symm)
        · refine wb (PQ b w ?_).symm
          have := congrArg (a + ·) e1
          simpa [← add_assoc, PP] using this.symm
        · apply abc
          have e3 : a + b + (a + c) = b + c := by
            rw [show a + b + (a + c) = (a + a) + (b + c) by abel, PP, zero_add]
          rw [e3] at e1
          rw [add_assoc, ← e1, PP]
        · refine wabc (PQ _ _ ?_)
          have e3 : a + b + (a + c + w) = w + (b + c) := by
            rw [show a + b + (a + c + w) = (a + a) + (w + (b + c)) by abel, PP, zero_add]
          rw [e3] at e1
          rw [show w + (a + b + c) = a + (w + (b + c)) by abel, ← e1, PP]
      obtain ⟨l, l1, l0⟩ := exists_separating _ notin
      have zb : l (a + b) = 0 := l0 _ (Submodule.subset_span (Set.mem_insert _ _))
      have zc : l (a + c) = 0 := l0 _ (Submodule.subset_span
        (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))
      have zw : l w = 0 := l0 _ (Submodule.subset_span
        (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ rfl)))
      rw [map_add, l1] at zb zc
      exact ⟨l, l1, (eq_of_add zb).symm, (eq_of_add zc).symm, zw⟩
    set y := χ a + χ b + χ c with hy
    have negE : ∀ u : E, -u = u := fun u => ZModModule.neg_eq_self u
    have inside : ∀ l : P →+ ZMod 2, l a = 1 → l b = 1 → l c = 1 → l (D' y) ≠ 0 := by
      intro l la lb lc
      have lne : l ≠ 0 := fun h => by simp [h] at la
      have mem : ∀ w : P, w ≠ 0 → l w = 1 → χ w ∈ supp fun z => l (D' z) := by
        intro w w0 lw
        rw [mem_supp, Dχ w w0, lw]
        exact one_ne_zero
      have eq : Fintype.card E = 2 ^ 3 * (supp fun z => l (D' z)).card := by
        have := weight l lne
        omega
      have := supp_affine (d3'.map l) eq (mem a a0 la) (mem b b0 lb) (mem c c0 lc)
      rw [sub_eq_add_neg, negE] at this
      have h := mem_supp.mp this
      exact h
    obtain ⟨l₁, la, lb, lc, -⟩ := sep 0 (Ne.symm a0) (Ne.symm b0) (Ne.symm c0) (Ne.symm abc)
    have dy : D' y ≠ 0 := fun h => inside l₁ la lb lc (by rw [h, map_zero])
    have yχ : y = χ (D' y) := (hχ _ dy y).mp rfl
    have cancel : ∀ u v w : P, u ≠ 0 → v ≠ 0 → u ≠ v → χ u + χ v = 0 → False := by
      intro u v _ u0 v0 uv h
      refine uv ?_
      rw [← Dχ u u0, ← Dχ v v0, eq_of_add h]
    have which : D' y = a ∨ D' y = b ∨ D' y = c ∨ D' y = a + b + c := by
      by_contra h
      push Not at h
      obtain ⟨l, la, lb, lc, lw⟩ := sep _ h.1 h.2.1 h.2.2.1 h.2.2.2
      exact inside l la lb lc lw
    rcases which with h | h | h | h
    · rw [h] at yχ
      refine (cancel b c 0 b0 c0 bc ?_).elim
      have := congrArg (χ a + ·) yχ
      simpa [hy, ← add_assoc, char2] using this
    · rw [h] at yχ
      refine (cancel a c 0 a0 c0 ac ?_).elim
      have := congrArg (χ b + ·) yχ
      simpa [hy, add_left_comm, ← add_assoc, char2] using this
    · rw [h] at yχ
      refine (cancel a b 0 a0 b0 ab ?_).elim
      have := congrArg (· + χ c) yχ
      simpa [hy, add_assoc, char2] using this
    · rw [h] at yχ
      rw [← yχ]
      exact char2 _
  have twoP : ∃ a b : P, a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b := by
    have : 2 < (univ : Finset P).card := by rw [card_univ]; omega
    obtain ⟨a, -, b, -, c, -, ab, ac, bc⟩ := two_lt_card.mp this
    by_cases a0 : a = 0
    · exact ⟨b, c, a0 ▸ Ne.symm ab, a0 ▸ Ne.symm ac, bc⟩
    by_cases b0 : b = 0
    · exact ⟨a, c, a0, b0 ▸ Ne.symm bc, ac⟩
    exact ⟨a, b, a0, b0, ab⟩
  obtain ⟨Z, aff, agree⟩ := affine_extension χ twoP key
  have decP : ∀ w ∈ P, Dec w := by
    intro w hw
    by_cases w0 : w = 0
    · exact ⟨0, 0, by rw [w0, bv_self]⟩
    have w0' : (⟨w, hw⟩ : P) ≠ 0 := fun h => w0 (Subtype.ext_iff.mp h)
    have := Subtype.ext_iff.mp (Dχ _ w0')
    exact ⟨_, _, this.symm⟩
  rcases geometry decP (by omega) with ⟨p, p0, cp⟩ | ⟨q, s, t, inT, ind, R8'⟩
  swap
  · exfalso
    refine noA (Submodule.span (ZMod 2) {q, s, t}) (by rw [span8 q s t ind]; omega) fun z hz => ?_
    exact inT _ (DP z) ((memS z).mp hz) z (zplane z hz)
  -- the common point
  have χS : ∀ w : P, w ≠ 0 → χ w ∈ S := by
    intro w w0
    rw [memS]
    intro h
    exact w0 (by
      rw [← Dχ w w0]
      exact Subtype.ext h)
  have χ0 : ∀ w : P, w ≠ 0 → χ w ≠ 0 := fun w w0 => (bv_ne ((memS _).mp (χS w w0))).1
  have shape : ∀ w : P, w ≠ 0 → χ w ≠ p → w.1 = bv (χ w) p := by
    intro w w0 ne
    have w0' : w.1 ≠ 0 := fun h => w0 (Subtype.ext h)
    have wz : w.1 = D (χ w) := (Subtype.ext_iff.mp (Dχ w w0)).symm
    have zp : χ w ∈ plane w.1 := wz ▸ zplane _ (χS w w0)
    exact eq_bv_of_mem (decP _ w.2) w0' zp (cp _ w.2 w0') ne
  set g : P → Bv E := fun w => w.1 + bv (Z w) p with hg
  have gaff : Deg 1 g := by
    refine deg_one_of_affine g m2 fun x y => ?_
    have h := congrArg (fun u => bv u p) (aff x y)
    simp only [bv_add_left, bv_zero_left] at h
    simp only [hg, Submodule.coe_add, ZeroMemClass.coe_zero, zero_add]
    rw [show x.1 + y.1 + bv (Z (x + y)) p + (x.1 + bv (Z x) p) + (y.1 + bv (Z y) p) + bv (Z 0) p
      = (x.1 + x.1) + (y.1 + y.1)
        + (bv (Z (x + y)) p + bv (Z x) p + bv (Z y) p + bv (Z 0) p) by abel, h, m2, m2,
      add_zero, add_zero]
  have g0 : ∀ w, g w = 0 := by
    by_contra h
    push Not at h
    have big' := card_le_supp gaff h
    have few' : (supp g).card ≤ 2 := by
      have sub : supp g ⊆ insert 0 (univ.filter fun w : P => w ≠ 0 ∧ χ w = p) := by
        intro w hw
        rw [mem_insert, mem_filter]
        by_cases w0 : w = 0
        · exact Or.inl w0
        refine Or.inr ⟨mem_univ _, w0, by_contra fun ne => mem_supp.mp hw ?_⟩
        simp only [hg]
        rw [agree w w0, ← shape w w0 ne]
        exact m2 _
      have one : (univ.filter fun w : P => w ≠ 0 ∧ χ w = p).card ≤ 1 := by
        refine card_le_one.mpr fun u hu v hv => ?_
        rw [mem_filter] at hu hv
        rw [← Dχ u hu.2.1, ← Dχ v hv.2.1, hu.2.2, hv.2.2]
      have := (card_le_card sub).trans (card_insert_le _ _)
      omega
    rw [← hR] at big'
    omega
  have wval : ∀ w : P, w.1 = bv (Z w) p := by
    intro w
    have h : w.1 + bv (Z w) p = 0 := g0 w
    have := congrArg (· + bv (Z w) p) h
    rwa [add_assoc, m2, add_zero, zero_add] at this
  have pS : p ∉ S := by
    intro h
    obtain ⟨w0, wz⟩ := Sχ p h
    have := wval (D' p)
    rw [agree _ w0, ← wz, bv_self] at this
    exact w0 (Subtype.ext this)
  have Zinj0 : ∀ u v : P, u ≠ 0 → v ≠ 0 → Z u = Z v → u = v := by
    intro u v u0 v0 h
    rw [agree u u0, agree v v0] at h
    rw [← Dχ u u0, ← Dχ v v0, h]
  have zcases : Z 0 = 0 ∨ Z 0 = p := by
    have h : bv (Z 0) p = 0 := by
      rw [← wval 0]
      rfl
    by_contra c
    push Not at c
    have ind : LinearIndependent (ZMod 2) ![Z 0, p] := by
      rw [Fintype.linearIndependent_iff]
      intro k hk
      simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at hk
      obtain ⟨a, b⟩ := pair_zero c.1 p0 c.2 hk
      intro i
      fin_cases i <;> assumption
    obtain ⟨f, f1, f0⟩ := dual_family ind 0
    obtain ⟨f', f1', f0'⟩ := dual_family ind 1
    have a : f p = 0 := f0 1 (by decide)
    have b : f' (Z 0) = 0 := f0' 0 (by decide)
    have c1 : f (Z 0) = 1 := f1
    have c2 : f' p = 1 := f1'
    have := congrFun (congrFun h f) f'
    simp [bv, a, b, c1, c2] at this
  -- the linear part of `Z`
  set L : P →+ E := AddMonoidHom.mk' (fun w => Z w + Z 0) (fun x y => by
    have := aff x y
    have e : Z (x + y) + Z 0 + (Z x + Z 0 + (Z y + Z 0))
        = (Z (x + y) + Z x + Z y + Z 0) + (Z 0 + Z 0) := by abel
    refine eq_of_add ?_
    rw [e, this, char2, add_zero]) with hL
  have Lv : ∀ w, L w = Z w + Z 0 := fun _ => rfl
  set A : Submodule (ZMod 2) E := LinearMap.range (L.toZModLinearMap 2) with hA
  have memA : ∀ x, x ∈ A ↔ ∃ w, Z w + Z 0 = x := fun x => Iff.rfl
  have Zne : ∀ w : P, w ≠ 0 → Z w ≠ Z 0 := by
    intro w w0 h
    rcases zcases with z | z
    · exact χ0 w w0 (by rw [← agree w w0, h, z])
    · have hw := wval w
      rw [h, z, bv_self] at hw
      exact w0 (Subtype.ext hw)
  have Linj : Function.Injective (L.toZModLinearMap 2) := by
    refine (injective_iff_map_eq_zero _).mpr fun w h => by_contra fun w0 => ?_
    exact Zne w w0 (eq_of_add h)
  have Ac : Nat.card A = R := by
    rw [hR, ← Nat.card_eq_fintype_card]
    exact (Nat.card_congr (LinearEquiv.ofInjective _ Linj).toEquiv).symm
  have A4 : 4 * Nat.card A = N := by omega
  have Z0 : Z 0 = p := by
    refine zcases.resolve_left fun z => noA A A4 fun y hy => ?_
    obtain ⟨w0, wz⟩ := Sχ y hy
    exact (memA y).mpr ⟨D' y, by rw [z, add_zero, agree _ w0, ← wz]⟩
  have pA : p ∉ A := by
    intro h
    obtain ⟨w, hw⟩ := (memA p).mp h
    have z : Z w = 0 := by
      have := congrArg (· + p) hw
      simpa [Z0, add_assoc, char2] using this
    by_cases w0 : w = 0
    · exact p0 (by rw [← Z0, ← w0, z])
    · exact χ0 w w0 (by rw [← agree w w0, z])
  obtain ⟨α, β, memα, -⟩ := codim_two A A4
  -- two functionals cutting out the coset `p + A`
  obtain ⟨α', β', coset⟩ : ∃ α' β' : E →+ ZMod 2,
      ∀ z, α' z * β' z = 1 ↔ z + p ∈ A := by
    have shift : ∀ z, z + p ∈ A ↔ α z = α p ∧ β z = β p := by
      intro z
      rw [memα, map_add, map_add]
      exact and_congr ⟨eq_of_add, fun h => by rw [h]; exact ZModModule.add_self _⟩
        ⟨eq_of_add, fun h => by rw [h]; exact ZModModule.add_self _⟩
    have notboth : ¬(α p = 0 ∧ β p = 0) := fun h => pA ((memα p).mpr h)
    have table : ∀ a b c d : ZMod 2, ¬(c = 0 ∧ d = 0) →
        ((a + (c + 1) * b) * (b + (d + 1) * a) = 1 ↔ a = c ∧ b = d) := by decide
    have pick : ∀ c : ZMod 2, ∀ γ : E →+ ZMod 2, ∃ δ : E →+ ZMod 2,
        ∀ z, δ z = (c + 1) * γ z := by
      intro c γ
      rcases zmod2_cases c with h | h
      · exact ⟨γ, fun z => by rw [h, zero_add, one_mul]⟩
      · refine ⟨0, fun z => ?_⟩
        rw [h, show (1 : ZMod 2) + 1 = 0 from rfl, zero_mul, AddMonoidHom.zero_apply]
    obtain ⟨δ, hδ⟩ := pick (α p) β
    obtain ⟨ε, hε⟩ := pick (β p) α
    refine ⟨α + δ, β + ε, fun z => ?_⟩
    rw [shift, AddMonoidHom.add_apply, AddMonoidHom.add_apply, hδ, hε]
    exact table _ _ _ _ notboth
  have indc : ∀ z, α' z * β' z = if z + p ∈ A then 1 else 0 := by
    intro z
    split_ifs with h
    · exact (coset z).mpr h
    · exact (zmod2_cases _).resolve_right fun c => h ((coset z).mp c)
  set K' : E → E := fun z => K z + (α' z * β' z) • p with hK'
  have dK' : Deg 2 K' := by
    have one : ∀ γ : E →+ ZMod 2, Deg 1 fun z => γ z := fun γ => Deg.hom γ
    have two := Deg.bilin (AddMonoidHom.mul : ZMod 2 →+ ZMod 2 →+ ZMod 2)
      (f := fun z => α' z) (g := fun z => β' z) (one α') (one β')
    set sm : ZMod 2 →+ E :=
      ((LinearMap.toSpanSingleton (ZMod 2) E p).toAddMonoidHom) with hsm
    exact hK.add (two.map sm)
  have K'0 : K' 0 = 0 := by
    have : α' 0 * β' 0 = 0 := by rw [map_zero, zero_mul]
    simp only [hK', this, K0, zero_smul, add_zero]
  have all : ∀ z, K' z = 0 ∨ K' z = z := by
    intro z
    have wedge0 : bv z (K' z) = 0 := by
      have split : bv z (K' z) = D z + bv z ((α' z * β' z) • p) := bv_add_right _ _ _
      rw [split, indc]
      by_cases zS : z ∈ S
      · obtain ⟨w0, wz⟩ := Sχ z zS
        have Zz : Z (D' z) = z := by rw [agree _ w0, ← wz]
        have inA : z + p ∈ A := (memA _).mpr ⟨D' z, by rw [Zz, Z0]⟩
        have Dz' : D z = bv z p := by
          have := wval (D' z)
          rwa [Zz] at this
        rw [ite_eq_left inA, one_smul, Dz', m2]
      have Dz0 : D z = 0 := by_contra fun h => zS ((memS z).mpr h)
      rw [Dz0, zero_add]
      split_ifs with inA
      · obtain ⟨w, hw⟩ := (memA _).mp inA
        have Zz : Z w = z := by
          rw [Z0] at hw
          exact add_right_cancel hw
        by_cases w0 : w = 0
        · rw [w0, Z0] at Zz
          rw [one_smul, ← Zz, bv_self]
        · exact absurd (by rw [← Zz, agree w w0]; exact χS w w0) zS
      · rw [zero_smul, bv_zero_right]
    by_contra c
    push Not at c
    have z0 : z ≠ 0 := fun h => c.1 (by rw [h, K'0])
    have ind : LinearIndependent (ZMod 2) ![z, K' z] := by
      rw [Fintype.linearIndependent_iff]
      intro k hk
      simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at hk
      obtain ⟨a, b⟩ := pair_zero z0 c.1 (Ne.symm c.2) hk
      intro i
      fin_cases i <;> assumption
    obtain ⟨f, f1, f0⟩ := dual_family ind 0
    obtain ⟨f', f1', f0'⟩ := dual_family ind 1
    have a : f (K' z) = 0 := f0 1 (by decide)
    have b : f' z = 0 := f0' 0 (by decide)
    have c1 : f z = 1 := f1
    have c2 : f' (K' z) = 1 := f1'
    have := congrFun (congrFun wedge0 f) f'
    simp [bv, a, b, c1, c2] at this
  obtain ⟨ψ, affψ, val⟩ := scalar_of_forall K' dK' K'0 all two
  refine ⟨ψ, α', β', p, affψ, fun z => ?_, ?_⟩
  · rw [← val z]
    simp only [hK']
    rw [add_assoc, char2, add_zero]
  · have : (univ.filter fun z => α' z * β' z = 1).card ≤ Nat.card A := by
      rw [Nat.card_eq_fintype_card, ← card_univ]
      have sub : (univ.filter fun z => α' z * β' z = 1)
          ⊆ univ.image fun a : A => a.1 + p := by
        intro z hz
        have h := (coset z).mp (mem_filter.mp hz).2
        refine mem_image.mpr ⟨⟨z + p, h⟩, mem_univ _, ?_⟩
        change z + p + p = z
        rw [add_assoc, char2, add_zero]
      exact (card_le_card sub).trans card_image_le
    omega

end main

end Conjectures.QuadraticTriplicate.Stability
