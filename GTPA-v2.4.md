# GTPA v2.4 — core edition and Part H, the human sector

**Version 2.4, published edition.** Zenodo concept DOI
10.5281/zenodo.17636280; version DOI 10.5281/zenodo.25166635. C.
Valdepeñas. Text of 2026-12-13; published 2026-12-13. It supersedes GTPA
v2.3 (2026-11-09, 10.5281/zenodo.24094416), which superseded GTPA v2.2.1
(2026-10-14, 10.5281/zenodo.23374852), which superseded GTPA v2.2
(2026-10-13, 10.5281/zenodo.23352473), which superseded GTPA v2.1
(2026-10-06, 10.5281/zenodo.23195763), which superseded GTPA v2.0
(2026-10-05, 10.5281/zenodo.23172305), which superseded GTPA v1.2
(2025-12-20, 10.5281/zenodo.17994303).

**What changes, and why.** v2.4 gives the interrupt signal of Model 4.7 a
declared model of what raises it. Model 4.7 lists that signal among the
declared rules with no theorem and gives it no emitter (that a law responds
to it is an added hypothesis); Model 4.11 already holds a hidden mode, a
channel with known levels, a calibrated estimate and the cost and the gain
of observing. v2.4 adds there two bullets: the value of one more look and
the threshold at which it pays, and a detector that watches a free channel
over time, with the law of its alarm, its false alarms, the precision of an
alarm, what an alarm calls for and the signal the channel must supply.
Model 4.7 gains one bullet (one sentence) that points to them. v2.4 also
adds to Part H, after Result H.7, a named paragraph on a brake that is too
long: in Model H.5 without noise, the length up to which a brake lets the
agent recover, how it moves along the trajectory and with the plasticity
rate, and, with the detector above, the probability that a brake begun at
its alarm does harm. No statement is removed or renumbered, no result of
v2.3 is withdrawn or changed, and no existing sentence of the text changes
except the two sentences that list the families of the research notes, one
in §0.2 and one in §H.0, each reworded to hold the new families (the
notation tables and the sources gain their entries). The additions are
named bullets inside existing models, or a named paragraph in Part H, cited
by their names (for instance "Model 4.11, Detector (b)", where "Look" and
"Detector" are the short names of the bullets "Addition of v2.4, a look and
its threshold" and "Addition of v2.4, a detector over time"); they are not
numbered statements. Every new result holds for its declared model only.

Additions, by place:

- Model 4.11, before the Scope bullet, "Addition of v2.4, a look and its
  threshold". The mode `χ ∈ {−1, 1}` is fixed and hidden; a look is one more
  observation, a sign `Y_L = χW_L` read with a known reliability `ζ` and a
  certain cost `c`. `DECLARED`.
  - (a) The gain of a look, given what is known, is
    `g(m, ζ) = (κ_F/8) ζ²(1 − m²)²/(1 − ζ²m²)`, where `m` is the estimate
    `2p − 1`: largest at `m = 0`, zero for a blind look and when the
    estimate is already certain, falling as `|m|` grows and rising with
    `|ζ|` (strictly when `κ_F > 0`; with `κ_F = 0` the gain is zero).
    `PROVED` here · level 3 (recomputed by machine and read by an
    independent AI context on 2026-10-30; by exact enumeration again on
    2026-12-13).
  - (b) The threshold: looking beats acting on what is known exactly when
    `g > c`, that is when `ĝ > c` and `m² < x_b(ζ, c)`, with `x_b` the
    smaller root of a convex quadratic, and `m_b = x_b^{1/2}`. `PROVED`
    here · level 3 (same sources; the worked example exactly, 2026-12-13).
- Model 4.11, before the Scope bullet, "Addition of v2.4, a detector over
  time". The mode is fixed with a prior `p₀`; a free channel
  `dY_d = ½ϱ_d^{1/2}χ dt + dW_d` has the log-odds `Λ_t`; the alarm is the
  first time `Λ_t` reaches a declared level `Λ*` (at distance `d` below
  `Λ₀`) within a declared horizon `T`. `DECLARED`.
  - (a) The law of the alarm time given `χ = −1`: inverse Gaussian, with
    the cdf `IG(ϱ_dT; d)`. `STANDARD_FACT` · level 3 for the law (UA-1; the
    cdf, mean, variance and identification recomputed by machine, level 2,
    2026-12-13).
  - (b) The false alarm: `P(τ_Λ ≤ T | χ = 1) = e^{−d} IG(ϱ_dT; d)`, so
    `e^{−d}` for `T = ∞`, and the delay of an alarm has the same law under
    both modes. `PROVED` here · level 3 for `e^{−d}` and the delay under
    `χ = −1` at `T = ∞`; level 2 for a finite `T` and for the delay under
    `χ = 1`.
  - (c) The alarm and its precision: `P(χ = 1 | alarm) = p*`, the
    probability that the level `Λ*` stands for, whatever `T` and `ϱ_d`
    (with a calibrated prior). `PROVED` here · level 3 for `T = ∞`, level 2
    for a finite `T`.
  - (d) What an alarm calls for: a look pays at the alarm exactly when
    `d_b < d < Λ₀ + Λ_b`; the model does not fix `Λ*`, and the level used is
    declared. `PROVED` here · level 3 for `T = ∞`, level 2 for a finite `T`;
    the declaration of `Λ*`, `DECLARED`.
  - (e) The range: for a declared deadline `T` and a declared required
    detection `h`, the channel must supply `ϱ_dT ≥ IG⁻¹(h; d)`, a bound that
    grows with `d`. `PROVED` here · level 2.
  - (f) The bridge to Model 4.7: that the interrupt signal is the alarm is
    a declared substitution (`DECLARED`), not a derivation; it fails when
    the value of running depends on the mode, shown by an identity and one
    example (`PROVED` here · level 2).
  - An example with numbers (`p₀ = 0.95`, the look of the previous bullet,
    the frontier level) and a closing paragraph: no unit or time scale is
    declared, and nothing says that any person, organism or system has such
    a detector.
- Model 4.7, after the bullet on the declared rules with no theorem, one
  bullet: the alarm of that detector is a declared model of what raises the
  interrupt signal of Ax 11.3. `DECLARED`. No word of the existing bullets
  changes; that a law responds to the signal stays the added hypothesis.
- §0.2 (the families MM- and CX- of the research notes), §0.3 (a row of
  notation for the new local symbols) and the References (the two notes,
  each with the commit at which its adjudication read it, not deposited: no
  result rests on a note alone).

- Part H, after Result H.7 (after the paragraph "A brake or a low
  authority"), a named paragraph, "A brake that is too long" (`Result H.7,
  Brake too long (a)-(g)`), not a numbered statement. In Model H.5 without
  noise, with one coordinate, `a > 0`, the slice `𝒞 = 0`, one fixed brake
  of length `T` and a start in the recovery set `ℛ`: `DECLARED`.
  - (a) Two invariants: along the action `ϖ` is constant, along the brake
    `r − ϖ` is constant. `PROVED` here · level 2.
  - (b) Without a brake, the start recovers if and only if it is in `ℛ`; the
    rate, the edge and the collapse outside are given. `PROVED` here · level
    2.
  - (c) The safe brake: a brake of length `T` is safe if and only if
    `T ≤ T_rec`, in closed form, and `T_rec < T*`, the `T*` of the proof of
    Result H.7 (c). `PROVED` here · level 2.
  - (d) Along the trajectory: `T_rec(t)` is continuous and strictly
    increasing in the time `t` at which the brake starts, and the least
    safe start `t_crit(T)` is given. `PROVED` here · level 2.
  - (e) With the detector of Model 4.11 (Addition of v2.4, a detector over
    time): `P(harm) = Ξ(t_crit(T))`, falling strictly with `d` if
    `T > T_rec(0)` and `0` if `T ≤ T_rec(0)`, and the longest `T` for a
    declared level of harm. `PROVED` here, given the declaration, level 2;
    that the alarm time is independent of `T` and of the state of the motion
    is `DECLARED`.
  - (f) Reading the plasticity rate `γ̄` from the record on the slice, and
    its units. `PROVED` here · level 2.
  - (g) `T_rec` and `T*` fall strictly with `γ̄`. `PROVED` here · level 2.
  - An example with numbers and a closing paragraph: `DECLARED` for the
    numbers, each with its statement at level 2. Definition 10.3's "no
    safety guarantee is proved" stays; (c) says only when the brake is
    harmless in the model. With noise, none of these results is claimed.
    Nothing says that any person, organism or system brakes or has a
    detector.
  - No result is at level 3 and none is at level 1. Result H.7 and Result
    H.8 do not change by a word, and nothing is renumbered.
- §H.0 (the list of note families gains CX-, one sentence reworded to hold
  it), the Notation of Part H (one sentence for the local symbols of the
  paragraph) and the Sources read of Part H (the note, with the commit at
  which its adjudication read it, not deposited: its proofs are written in
  the paragraph).

**What v2.3 added** (2026-11-09), as v2.3's header described it, with the corrections it made.

v2.3 adds exact results on declared objects
from four adoptions, each adjudicated result by result before it entered
(see "How it was checked"); it corrects five errata of v2.2.1 and one in
Model 4.7; and it moves four statements, or parts of them, to level 1. No
statement is removed or renumbered, and no result of v2.2.1 is withdrawn:
the errata write out hypotheses that the proofs already used, or correct a
count. Two statements are numbered anew, Definition 2.10 and Result 2.11,
after the last of §2; the other additions are named paragraphs or bullets
inside or after existing statements, cited by their names (for instance
"Model 4.10, Reserve and inflow (d)").

Additions, by place:

- §2, the two rules of action. v2.2.1 said that the agent acts "by one
  control law". The core's action is still the control law `u*` of
  Result 2.5, but Model 4.7 and the models of Part H run another rule, the
  one-step update of CT-12. It is now named and related to the control law.
  - Definition 2.10 (The myopic rule): the action that minimizes the effort
    plus `βτ_m` times the rate of a declared seen error `E_model`,
    `u_my = −(βτ_m/λ_effort)Bᵀ∇_qE_model`, with a declared time `τ_m`.
    `DECLARED`; its minimizer `PROVED` · level 2.
  - Result 2.11 (The two one-step rules). (a) With `G_reg ≻ 0`, the
    myopic rule is the control law for one demand, built from the rule
    itself; this does not single it out, since every action that spends
    nothing where the action has no effect is the control law for some
    demand. (b)
    With the demand that gives the two objectives the same linear term, the
    myopic rule takes a gradient step where the control law takes the
    Newton step, so the control law acts less; in Model 4.7 with
    `G_reg = βτ_m` and `F_req = −∂_xE_model`, `u* = u_my/(1 + k)`, and one
    start can recover under one rule and collapse under the other. (a) and
    (b) `PROVED` · level 2. (c) Which rule runs is declared by each model;
    (d) a rule that looks beyond one step is another object. (c), (d)
    `DECLARED`.
  - The opening paragraph, Definition 2.1 and the note after Result 2.5
    say which rule runs where; Result 2.8 charges the acting side of the
    switch with the action of the declared rule (with the myopic rule,
    `c_act` also carries `β`); its status and level do not change.
- §2, after Definition 2.4, "One step in one dimension": with quadratic
  effort the best action closes the share `G_reg/(G_reg + λ_effort)` of the
  gap, whatever its size (a); with effort paid by its size it is zero in a
  dead zone and above it closes all of the gap but a fixed length (b); and
  Model 4.7's myopic action is the limit of (a) over a vanishing step of
  its territory (c). Each `PROVED` · level 2.
- §2, after the note that follows Result 2.5, two paragraphs: "Three ways
  to a near-zero action" (a high effort weight, a low weight on the gap, a
  small demand seen: the action does not tell them apart, the cost left and
  the action after the weight returns do), `PROVED` · level 2; and "A part
  of the demand the action does not reach" (a part out of the action's
  reach that the weight mixes with what it reaches moves the action, and
  the error in the unreached part stays), `PROVED` · level 2.
- Model 4.4, "First order, for comparison": in a first-order model with
  effort paid by its size, a pulse and a constant rate tie when the base
  does not move (i), and otherwise the infimum of the cost is approached by
  pushing at the start or at the end (ii), level 2; an action that changes
  sign costs more than one that does not, so there is no braking (iii), and
  no admissible action attains the infimum of (ii), level 4 (the general
  argument written only; its random cases checked by machine, level 2); a
  reading of the three-phase shape, `DECLARED`.
- Model 4.5, "Threshold by accumulation": with a constant drift `v` and no
  well, the time to a threshold `q_th` has the inverse Gaussian law and the
  mean `q_th/v` whatever the noise (a, `STANDARD_FACT` · level 3, its mean
  and variance recomputed by machine, level 2); a lens that sees the drift
  as `sv`, `0 < s < 1`, expects the crossing `1/s` times later (b,
  `PROVED` · level 2); with a leak at a rate `k` (local to this bullet,
  U-15's `k`), a threshold above the level `v/k` that the noiseless
  motion approaches is not reached without noise (level 2) and is
  reached with it, at a mean that depends on the noise (c,
  `STANDARD_FACT` · level 3, its two values level 2).
- Model 4.7, a last bullet on the time `τ_m` of the myopic step (the
  correction below).
- Model 4.10, two bullets on the Budget. "Reserve and inflow": persistence
  holds exactly when the initial reserve exceeds the largest cumulative
  deficit, which the net deficit bounds from below only (a, c); a dry
  stretch asks for its whole spending on entry (b); with constant rates and
  `c > ι` the reserve lasts `b_0/(c − ι)` and over an infinite horizon only
  the rate
  counts (d); inflow that comes after the first time of the largest deficit
  saves no reserve on that horizon (e); with a constant spending, the
  uniform inflow of a given mean needs the least reserve (f); the reserve
  depends on inflow and spending only through their difference (g); and,
  since over a dry stretch only the reserve counts and over an infinite
  horizon only the rate, neither the rule of inflow nor that of spending
  dominates the other (h; that last clause is a reading). "Feedback inflow": a
  declared linear feedback of the inflow on itself (a), the exact threshold
  between collapse and growth (b), one way to obtain it (c), the comparison
  with a fixed inflow (d) and a dry stretch first (e). Levels as stated in
  each item: 2 where the decisive calculation was redone by machine, 3 for
  (a), 4 where the step is written only; for a general spending, the first
  sentence of Reserve and inflow (b) is at level 4 and, for a constant one,
  at level 2. The proofs of Reserve and inflow (e) and of Feedback inflow
  (b) to (e) are in the research note, deposited with this record (see
  "Proofs").
- Part H. A sentence in Model H.9: moving spending between the three parts
  with the total fixed leaves Model 4.10's reserve unchanged, `PROVED` ·
  level 2. A paragraph after Result H.7, "A brake or a low authority": the
  action does not tell a brake from a low authority, the release and the
  ratio `E_model/E_base` do; the step · level 4, the illustration · level 2.
  A paragraph after Result H.11: its fixed gain is a third rule, the myopic
  rule at one authority, which reads the territory's rate, `PROVED` ·
  level 2. Result H.4 gains a row for Definition 2.10 and Result 2.11, and
  its row on Definition 2.4 and Results 2.5, 2.6 says "the control law"
  where v2.2.1 said "one control law"; the policy row of Σ_H and Model H.5
  name the myopic rule, and §H.0 cites Definition 2.10 for the time `τ_m`.
- §0.2 (and, for ML- and FA-, §H.0), §0.3 and the References: the
  families ML-, FA- and UA- of the research notes; notation rows for the
  new symbols, and the rows of `β`, `u` and `τ` extended; Wald 1944 and
  Chhikara–Folks 1989; the three
  notes, each with the commit at which its adjudication read it, and the
  file of this record that holds the copy of motivacion-y-liquidez,
  `RESEARCH-NOTES-v2.3.pdf`, which the opening paragraph also names.

Corrections:

- Model 4.7 and CT-12 (`BLOCK-C-THEOREMS`). v2.2.1 wrote
  `k := β/λ_effort`, one `β` in two places: in the running cost it weighs
  the seen error per unit time, and in the myopic step it weighs its rate;
  the two differ by a unit of time. The step now weighs the rate with
  `βτ_m`, and `k := βτ_m/λ_effort`, with `τ_m` equal to one unit of time in
  Model 4.7, CT-12 and Part H: `k` is the same number, and no number of
  CT-12, CT-13 or Part H changes. With `τ_m`, a change of time unit maps `k`
  as a rate, as Part H's equivalence row says. Part H's notation, that row
  and the instances given for Conjecture H.13 and in Result H.14 write `k`
  so.
- Result 3.3 (g), a uniform paired speed-up only rescales time: it now
  states `A = 0`, which its proof (B-11 (g)) uses; with a circulating part
  the faster arm is not the base at a rescaled time.
- Model 4.2, the warning case: it now gives the data of CT-03 (`d = 1`,
  `G_model = M_cog = 1`, `μ = 1`, `y* = 0`); with `G_model = 4` the same
  margin gives one minimizer, not two.
- Model 4.6, the bullet on full coherence: the probability `0` or `1` of
  full correction holds when the space of the intents has dimension at
  least 2, as CT-10 (e) states; in dimension 1, with a symmetric density,
  full coherence gives `½`.
- Result 1.4, the row of U-11: the correction `εG'` of the limit holds with
  the noise paired to the coefficient (`σ² = 2εγ`), as U-11 (c) states.
- Part H, after the table of Σ_H: five rows are `OPEN`, not four (the
  boundary row: a person's boundary is not declared).

Level 1. Result 2.7 (holding a point), the holding cost of Model 4.1's
first bullet, the first clause of Model 4.3's frequency response (the
modulus of the ratio of B-08 (a), in the closed form that B-08 (a)
derives; that step stays at level 2) and the noiseless bound of
Model 4.5, `λ_effort ∫|u|² ≥ 4λ_effort ΔJ` for `C¹` paths, are formally
checked in Lean (`GtpaHoldResonanceWell.lean`, deposited with this
record); the rest of
those statements keeps its level (see "How it was checked"). Result 2.7
now says that the cost is zero at `u = 0`, as the Lean theorem assumes and
its last sentence used. Result H.4's rows on Result 2.7 and Model 4.5 cite
this level 1.

**What v2.2.1 corrected** (2026-10-14). v2.2.1 was a correction of v2.2,
with no result changed in its hypotheses, conclusion or level and no
statement added, removed or renumbered: an assurance pass of the published
v2.2 by independent AI contexts confirmed points in the citations (among
them, the prefactor `π` of the mean time spent in a well of Model 4.5,
`PROVED` in the note by Laplace's method, with Berglund 2013 cited for the
`2π` form past the saddle), the summaries, some wording, the notation table
and the typesetting, and v2.2.1 corrected them in place. Result H.4 gained
two citations in its row on Model 4.5.

**What v2.2 added** (2026-10-13), as v2.2's header described it, with the
corrections of v2.2.1. v2.2 is a focused edition. It adds a few exact
results on declared models to four worked models of §4, under three
themes, and it fixes two omissions. Each addition comes from a research
note and was adjudicated result by result before it entered.

- Information and action (Model 4.11, the value of calibrated
  information). v2.1 left out a restricted action, a random action coupling
  and information that arrives over time. Four declared variants now cover
  them: a fixed action subspace, with the exact part of the value of finer
  information that it loses and when it loses none; a menu of subspaces
  chosen on the information; an uncertain coupling, where acting on the
  mean coupling is not enough; and a hidden mode read through a noisy
  channel, where, when the mode matters for the action (`κ_F > 0`), the
  value of a new window of observation tends to zero if the mode is fixed
  and stays above an explicit positive bound if it switches. The Scope
  bullet now gives the exact net value of the option to observe at a known
  cost.
- Wells and terrain (Models 4.5 and 4.1). v2.1 said only that leaving a
  well needs an added control (CT-08 (b)). In a declared one-dimensional
  gradient well with constant noise (`A = 0`, `G = 1`, `Σ = √(2ε)`), as
  the noise level `ε` tends to zero the barrier sets the exponential rate
  of the mean time spent in the well; the curvature at the bottom sets
  only the return rate and the variance, and the curvatures enter the mean
  time only through the prefactor. Without noise, the least effort to
  leave (`4λ_effort ΔJ`, approached but not attained) is set by the barrier
  alone. Redesigning the base, paid once, is set against holding against
  it, paid at every instant: in a declared model the redesign is cheaper
  exactly past the horizon `T_red = C_red/c_hold`; and cancelling part of
  a landscape gives the same motion as removing it.
- Coupling between two and collectives (Model 4.6). v2.1 had collectives
  through coherent intents (CT-09 to CT-11) and through a joint landscape
  (CO-10, CO-11). A common order is a
  fixed subspace of actions, with a witness where it halves the value of
  information. Calibrated self-models of the members compose into the
  group's calibrated model exactly when, given all the records, the
  members' parameters are independent with those laws; otherwise the
  composition can do worse than no action, and neither the members' models
  nor the law of their records fixes the group's model. Two coupled phases
  are a base motion, with the condition to lock, the common rhythm and what
  a third phase that does not respond can and cannot break. Part H gains
  only pointers to these bullets: two rows of its sector signature and one
  row of its annex.
- Two fixes. §0.2 names the ID families of the research notes and says
  that they are never renumbered (two notes share AC-, so those IDs are
  cited with their note). The References list every research note that the
  text uses, among them the VIDA note that §4 cites and v2.1 did not list,
  and five more cited works.

No result of v2.1 changed in v2.2. Of its declarations, only the Scope
bullet of Model 4.11 is rewritten, for its variants, §0.2's status rule
and the opening paragraph now say that some proofs are in research notes,
which are deposited with the records of v2.2, v2.2.1 and, for the note
added in v2.3, this one, §0.1 and Definition H.1 name Part H as added in
v2.1, and two rows of Definition H.3 gain their pointers; §0.3 gains rows
for the new symbols and extends its rows on Model 4.11 and on `τ`. Every
new result holds for its declared model only.

**Base.** The base motion is that of UFD v2.0 (2026-10-05,
10.5281/zenodo.23171454), unchanged since GTPA v2.0. This text cites UFD
by the IDs of its working nucleus `ufd/UFD-NUCLEO.md`: the convention C1–C6
and the statements U-01 to U-15 are reproduced unchanged in UFD v2.0 (its
Sections 3 and 4); "UFD §0", "UFD §8" and "UFD §9" below are UFD v2.0's
Sections 2, 7 and 8.

**Scope.** The core: base, agent, control, efficacy and worked models.
Part H: the human sector, a class of declared models of the core read
under written mapping assumptions; a typed candidate sector, not admitted
(Definition H.3). Nothing here is physics, nothing here is about any
person, and nothing here is a claim of the author's claim ledger: admitted
ledger records are cited by C-ID, read only, with their own status. No
result of the author's mathematical corpus (MATH) is used as support for
GTPA.

**How it was checked.** Check levels, strongest first: (1) formally
checked in Lean; (2) the decisive calculation recomputed by machine; (3)
read by an independent AI context; (4) written only. Every cited result
carries its level (§0.2, §H.0). The text was drafted by AI systems
(Claude, by Anthropic) working for the author; the first form of
Model 4.11 and the two short additions in §2 were adapted by the theory
lead from research notes produced by Codex, the additions of v2.2 were
written for the theory lead from research notes produced by Codex and by
Claude, and those of v2.3 by Claude workflow agents for the theory lead,
from three research notes and, for the two rules, from the text of v2.2.1.

The additions of v2.3. Each adoption passed four gates, each run by a
different AI context of the same provider: its own text (P1); an
independent read of the delta (P2), whose findings were checked against the
source and applied (for motivacion-y-liquidez, its fixes; for the two
rules, 24 findings, 22 applied and 2 in part, with the reason; for
forma-de-la-mejor-accion, 17, all applied; for umbral-por-acumulacion, 12,
all applied); a notation pass against the notation tables of UFD, of the
core and of Part H, and against the texts that cite them (P3); and an adjudication result by result by a context that wrote none of
the earlier gates and did not read their scripts (P4), which read every
proof, recomputed the decisive calculations with its own scripts and could
admit a statement at the level proposed or below, never above. The
adjudications admitted every statement and rejected none:

- motivacion-y-liquidez (Model 4.10 and Model H.9; P4 on 2026-11-02): 18 of
  18 admitted, 54 machine checks in agreement; one lowered in part, the
  first sentence of Reserve and inflow (b), at level 4 for a general
  spending and level 2 for a constant one;
- the two rules (Definition 2.10, Result 2.11, Result 2.8, Model 4.7, CT-12
  and Part H; P4 on 2026-11-08): 15 of 15 admitted at the level proposed, 66
  machine checks in agreement (the identities of Result 2.11 (a) and (b)
  also with matrices of symbolic entries); one fix asked and applied (the
  sentence of Result 2.8 on `β`);
- forma-de-la-mejor-accion (§2, Model 4.4 and Part H; P4 on 2026-11-08):
  12 of 12 admitted, 24 machine checks in agreement; one lowered, First
  order (iii) of Model 4.4, from level 2 to level 4, since it has no
  calculation to redo (its cases stay at level 2), and one sentence of the
  paragraph after Result H.7 corrected;
- umbral-por-acumulacion (Model 4.5; P4 on 2026-11-08): 8 of 8 admitted at
  the level proposed, 20 machine checks in agreement; two dates of level 2
  completed with that of P4.

The decisive calculations of each addition were recomputed by machine on
the dates the text states, symbolically, in exact arithmetic or
numerically; random cases check a statement and do not raise a general
argument above level 4. The errata were found by the theory lead's own
review of v2.2.1 (2026-10-26: each statement of the core and of Part H
redone before reading its proof, about 70 symbolic, exact and numeric
checks, no false result), by a reading of the architecture (2026-11-02,
the count of `OPEN` rows) and by a pass of the core against UFD
(2026-11-07, the row of U-11); each was checked by machine when this text
was prepared. The v2.3 text as a whole, with this header, was not read
again by an independent context before it was assembled. After it was
assembled, two more independent AI contexts of the same provider read the
v2.3 delta and this copy (2026-11-09): a mathematics read, which
recomputed the decisive steps with its own scripts and compiled the new
Lean file again (three real errors, thirteen minor points), and a
publication read (four real errors, thirteen minor points); one real error
was found by both. The six real errors are fixed: two summaries in this
header that left out a hypothesis of the text (Result 2.11, the threshold
of Model 4.5), a pointer of Part H to its instances, the build of
`BLOCK-C-THEOREMS.pdf`, which had stopped on a character of its status
block, the same line's "in preparation", and a research-internal file.
All the minor points but one are applied; the header of the new Lean file
is left as it was compiled. No fix changes a result in its conclusion or
level; two write out a hypothesis that the statement used (Result 2.7, a
cost zero at `u = 0`; the instance in Model 4.7's last bullet, with `s` and
`θ` held). These fixes were re-read once by one more independent AI
context of the same provider (2026-11-09), which recomputed their decisive
steps with its own scripts. It found one real error, in a
research-internal file outside this record, now resolved, and eight minor
points, among them two summaries in this header that left out a
hypothesis or a qualification of the text (Result 2.11 (a), the level 1
of Model 4.3); all eight are applied, and this copy was assembled again.

These fixes and the theory lead's decisions of 2026-11-09 (the gloss of
`E_model` in §0.3, the wording of the Model 4.6 erratum and the setting of
two subscripts) were checked once more by two more independent AI contexts
of the same provider (2026-11-09). They found seven real errors, all in
research-internal files outside this record, which are fixed, and
seventeen minor points, two of them the same as real errors. Sixteen are
applied, among them the bullet on Model 4.6 in the list of corrections
above, which now says that in dimension 1 it is full coherence that gives
`½`; one, the name "perceived error" that Definition 2.10 also gives to
CT-12's `ê = sx`, was left to the theory lead. One more independent AI
context checked these last fixes (2026-11-09) and found no real error and
six minor points, all in research-internal files. The theory lead applied
them and settled the name: §0.3 now says that `E_model` is the cost put on
the perceived error `ê`, the name Part H's Σ_H also gives it. These last
edits are checked by machine only.

The additions of v2.4 (the detector). The addition passed the same four
gates, each run by a different AI context of the same provider: its own text
(P1); an independent read of the delta (P2), whose seven findings were
checked against the sources and applied; a notation pass against the
notation tables of UFD, of the core and of Part H (P3), which renamed five
local symbols that clashed with them or with the Reino; and an adjudication
result by result (P4, 2026-12-13) by a context that wrote none of the
earlier gates and did not read their scripts, which read every proof,
recomputed the decisive calculations with its own scripts (46 machine
checks in agreement, and 143 of 143 checks of the citations) and could
admit a statement at the level proposed or below, never above. It admitted
13 of 13, rejected none, and neither raised nor lowered any; five of them
entered with an exact fix of wording, none of which changes a formula: the
strict statements of Look (a) take `κ_F > 0`; Detector (d) takes `c > 0`
and says that the model does not fix `Λ*`; Detector (e) says that the
deadline `T` and the required detection `h` are declared and gives the
strictness of the bound in `d` by the strong Markov property; Detector (f)
says that `ν_sh` is a number, as in CT-14, and rounds `p_int` to `0.335`;
and the example says that the frontier level is taken only to have
numbers. The decisive calculations of the addition were recomputed by
machine on 2026-12-13. The level 3 of Detector (b), (c) and (d) is that of
the source note for `T = ∞`; the paths with a finite `T` and the delay
under `χ = 1`, which the second note derives, stay at level 2, since that
note was not read by an independent context before.

The addition of v2.4 to Part H (the brake). The paragraph "A brake that is
too long" passed the same four gates, each run by a different AI context of
the same provider: its own text (P1); an independent read of the delta (P2),
whose findings were checked against the sources and applied; a notation pass
(P3), which renamed local symbols that clashed with those of the core, of
Part H and of the Reino; and an adjudication result by result (P4,
2026-12-13) by a context that wrote none of the earlier gates and did not
read their scripts, which read every proof, recomputed the decisive
calculations with its own scripts (86 machine checks in agreement, and 59 of
59 checks of the citations) and could admit a statement at the level
proposed or below, never above. It admitted 14 of 14, rejected none, and
neither raised nor lowered any; three entered with an exact fix of wording,
none of which changes a formula or a number of the example: in (e), `P(harm)`
falls strictly with `d` only if `T > T_rec(0)` and is `0` otherwise; in the
proof of (d), the step `r_+ > ϖ_0`; and in the closing paragraph, "none of
these results is claimed" with noise, where the text had said that none
holds. No result is at level 3: the research note was not read by an
independent context before, and the level the adjudication supports is the
recomputation, level 2. The independence of the alarm time from the length
of the brake is `DECLARED`, and the paragraph takes it from the detector, not
from a proof that the detector is the monitor of Definition 10.3, whose "no
safety guarantee is proved" stays.

The v2.4 text as a whole (2026-12-13). After it was assembled, two more
independent AI contexts of the same provider read it and its package. A
mathematics and wording read checked every changed sentence of the core and
of Part H against the texts of the two additions and their adjudications, and
recomputed the decisive steps with its own scripts, written without reading
those of the gates: it found no real error in the admitted text or in the
numbers, and five minor points. A publication read checked the package
against the living texts, this header, the note and the metadata, the byte
copies, the PDFs and the records of the adoptions: it found five real errors,
none in the admitted text, and four minor points. The nine minor points are
eight distinct ones: the sentences that list the families were raised by both
reads (and the slots still open when they were read repeat a real error of
the publication read). The five real errors are fixed: this header, the note
and the metadata said that v2.3 had said that the interrupt signal has no
emitter and no law that answers it (v2.3 listed it among the declared rules
with no theorem); the note and the metadata said that none of the eight fixes
of wording changes a number, when one corrects a rounded figure (`0.336` to
`0.335`); the slot of this paragraph and the missing clear test were open;
and two research-internal records of the adoptions still said what an earlier
state of the notation was. Of the eight, six are applied (the short names of
the two bullets of Model 4.11 in the pointers; the two sentences that list
the families, in this header, the note and the metadata; Part H's block,
which had lost the wording of v2.3's block on where the myopic rule is named
and where `k` is written, now as v2.3 published it with the v2.4 sentence
added; the sentence on the base motion of UFD v2.0 in the note; the
research-internal list of stale phrases; and the open slots), and two are
left as they were: the wording of the head of the brake, which no one is
misled by and which belongs to the admitted text, and the local path in the
headers of the two Lean files, byte for byte v2.3's. No fix changes a word of
what the adjudications admitted, a result in its conclusion or level, a
formula or a number, and no level is raised. These fixes were then read again
by one more independent AI context of the same provider, which found no real
error and five minor points. A final check by two more independent contexts
followed: one recomputed with its own scripts every number, closed form and
inequality of the additions and checked each status and level against the
records of the gates, and one re-checked the package (the assembler's test,
the text checks, the md5 list, the byte copies, the metadata, the privacy and
physics scans, the guards); neither found a real error. Their minor points
were applied (the wording of this header and of the clear test, Part H's
block sentence restored as v2.3 published it, the counts), and those edits
were read again by independent contexts twice: the first found one count in
this paragraph that did not add up, now fixed; the second found no real
error.

Lean. Since v2.0, the core of Result 2.5 (`Z ⪰ λ_effort I` and its
invertibility whatever the rank of `B`, the unique minimizer with its
quadratic expansion, and `⟨v, u*⟩ = 0` on `ker B`) is formally checked in
Lean (level 1; `GtpaControlLaw.lean`, deposited with this record): 18
theorems, no `sorry`, only Lean's standard axioms, compiled again by an
independent context (PASS); the gradient and Newton forms and the bound on
`|u*|` stay at level 2. Since v2.3, `GtpaHoldResonanceWell.lean`, also
deposited with this record, checks four more: Result 2.7, whole; the
holding cost of Model 4.1's first bullet (its condition `HGH = 2kI` stays
at level 2); the modulus of the ratio of the input to the response of the
rate in Model 4.3's frequency response, in the closed form that B-08 (a)
derives (that step stays at level 2), which is at least the coefficient
of the first derivative, equal to it exactly at the mode's own frequency,
and zero there exactly when that coefficient is (B-08 (a); the rest of
that bullet stays at level 2); and the
noiseless bound of Model 4.5 for `C¹` paths, which the file proves for every
path and every landscape with a continuous derivative, not only on the
declared well (the infimum stays at level 2). Its 13 theorems were compiled
on 2026-10-26 and again, for this text, on 2026-11-09 (Lean
v4.32.0-rc1, mathlib 360da6fa): no errors, no `sorry`, each depending only
on Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

The core, as in v2.1: the decisive calculations in UFD and in the cited
block files were recomputed by machine on 2026-09-26 with 0
disagreements; the remark in Model 4.4 and the expansion in Model 4.11
were recomputed on 2026-10-05 and agree. The items with no machine
computation (B-10 (e), (f); B-11 (b), (d); CT-04 (c); the converse in
CT-08 (a); CO-02 (c); CO-12 (c); Model 4.11's conditioning step), the
readings and the cited facts stay at level 3. The core was read three
times by independent AI contexts of the same provider: the text and its
declarations (2026-09-26: three real errors, fixed; eight minor points,
applied), the additions of 2026-10-05 (one real error, fixed; five minor
points, applied) and the v2.0 publication copy (release read of
2026-10-05: one real error, fixed; seven minor points, applied).

The additions of v2.2 (2026-10-13): seven research notes were adjudicated
result by result by three independent AI contexts of the same provider,
none of which wrote the notes it judged. They gave 61 verdicts (two
results were judged under two themes): 46 enter (28 as they stood, 18
with a correction), 14 are left for a later edition, and one is not a
mathematical statement and enters no theory text. The contexts recomputed
the decisive calculations by machine on 2026-10-13 with their own scripts,
not the notes' checkers: over 20,000 symbolic, exact and numeric checks,
with no disagreement with any note (level 2 where the text says so). The
general arguments marked level 3 in Models 4.1, 4.5 and 4.6, and the
conditioning steps, the martingale property and the comparison principle
of Model 4.11, were read by those contexts (level 3). The text of these
additions and the v2.2 publication copy were then read by two more
independent AI contexts of the same provider (2026-10-13), a mathematics
read (four real errors, thirteen minor points) and a publication read
(five real errors, twelve minor points), two real errors found by both;
all real errors were fixed, and 23 of the 25 minor points applied, one in
part and one not.

The corrections of v2.2.1 (2026-10-14): after v2.2 was published,
independent AI contexts of the same provider read its record again area by
area, and one or two more contexts checked each finding, trying to refute
it: 75 findings were confirmed and 3 refuted, with no false result. These
corrections and the v2.2.1 copy were then read by two more independent AI
contexts of the same provider (2026-10-14), which found five real errors in
all, fixed, and the fixes were re-read once by one more context, which
found no real error and nine minor points, all applied.

Part H: the decisive calculations of Results H.6, H.7, H.8 and H.11, the
identity of Model H.9, the two equivalences of Definition H.3 and two
small computations of Annex H-A (H-36, H-42) were recomputed by machine
on 2026-10-05: 33 symbolic and numeric checks, 0 disagreements (level 2).
For Result H.14 (2026-10-06): 23 symbolic checks, the exact isolation of
`g*` at four rates and at one more instance, and 31 interval-certified or
exact signs, 0 disagreements (level 2); the argument of its step (1) off
the stable set, the estimates of its step (3) and the argument of its
step (4) were checked by hand by independent readers (level 3). The
dispositions of Annex H-A are a reading (level 4). Part H was read once by
an independent AI context of the same provider (2026-10-05), which found
four real errors and nine minor points, all fixed, and Result H.14 once
more (2026-10-06), with no real error and thirteen minor points; the
release read of the v2.1 copy (2026-10-06) checked by hand the argument of
its step (1) off the stable set (now level 3). In v2.2 and v2.2.1 Part H
changed only in pointers and citations; in v2.3 it gains the sentence and
the two paragraphs above and names the myopic rule, and no result of Part
H changes in its hypotheses, conclusion or level.

No AI system of another provider has checked any of this text.

**Proofs.** The core's proofs are cited by ID (the short proofs of
Model 4.11 and most proofs of the v2.3 and v2.4 additions are written out in place).
They are in three files published with this record:
`BLOCK-B-ANSWERS.pdf` (B-nn), `BLOCK-C-THEOREMS.pdf` (CT-nn) and
`BLOCK-C-OBJECTS.pdf` (CO-nn). v2.4 changes none of the three. In `BLOCK-C-THEOREMS`, v2.3 changed only
CT-12's declared model 𝔄, which now writes the time `τ_m` of the myopic
step, its opening record, which no longer quotes the words of a go-ahead
(as `BLOCK-C-OBJECTS` since v2.2.1), and its status block, which records
both; no proof, number or verdict changed, and its PDF is v2.3's.
`BLOCK-B-ANSWERS` is unchanged since v2.0 (its PDF is v2.1's), and
`BLOCK-C-OBJECTS` since v2.2.1; the three PDFs of this record are byte copies
of those of v2.3. The additions of v2.2 marked "`PROVED` in the note" rest on
the proofs of five research notes (revisable notes, four in Spanish and one
in English, not part of this text); public copies of the five are
deposited with the v2.2.1 record as `RESEARCH-NOTES-v2.2.1.pdf`, and
again, unchanged, with the v2.3 record in `RESEARCH-NOTES-v2.3.pdf` and in this
record's `RESEARCH-NOTES-v2.4.pdf`, as the adjudication read them, omitting their provenance line, their pointers to
unpublished working files and, in one note, a closing remark on internal
use; their status lines, check levels and what they say GTPA contains are
those of the notes before the adjudication (their base is GTPA v2.1), and
where this text states a result with other hypotheses, wording or level,
this text governs. The additions of v2.3 marked "`PROVED` in the note"
(Model 4.10, Reserve and inflow (e) and Feedback inflow (b) to (e)) rest on
the research note motivacion-y-liquidez (revisable, in Spanish, not part
of this text), of which a public copy is deposited with the v2.3 record in
`RESEARCH-NOTES-v2.3.pdf` and again, unchanged, with this record, in the same
`RESEARCH-NOTES-v2.4.pdf`, under the same rule: as the adjudication read it, without its provenance
line and its pointers to unpublished working files; its status lines,
levels and what it says GTPA contains predate the adjudication (its base
is GTPA v2.2.1), and this text governs where it differs. The other two
notes of v2.3, and the two of v2.4 (modo-manual-como-modo-meta and
conexiones-de-lo-declarado), are cited, not deposited: no result rests on
them alone, and v2.4 deposits no new note. The
References give each note's path and the commit at which it was read.
Every PDF of this record is compiled with LaTeX (Tectonic, XeTeX engine),
with the formulas set as mathematics. Part H's proofs are written out in
place. The two Lean files are deposited with this record; their headers
name the Lean toolchain and the mathlib revision they were compiled with.
The errata annex is `CROSSWALK-v1.2.md`, deposited with this text as
`CROSSWALK-v1.2.pdf`, unchanged since v2.1. The names of the author's
internal consumers, repository paths and commit hashes in the text are
provenance only.

**Reading one document.** "GTPA v2" in the text names the core (§0–§5),
which v2.0 published and v2.1, v2.2, v2.2.1, v2.3 and v2.4 keep, v2.2, v2.3
and v2.4 with their additions and v2.2.1 with its corrections; where the text says
"Part H of GTPA v2.1", it names Part H as v2.1 introduced it, which the
later editions keep; where Part H says "GTPA v2.0", it means that core as
v2.0 published it. Part H follows §5: its sections are §H.0–§H.6 and Annex
H-A, and its statements are numbered H.1–H.14 (Definition H.1, ...,
Result H.14); the core's are numbered by section (Definition 2.1, Model
4.7, Definition 2.10). The errata annex and the references of both parts
close the document.

```text
physics = CLOSED     MATH<->GTPA = UNBOUND
```

GTPA v2 states what can be said exactly, under written hypotheses, about an
agent that acts on a noisy base motion. The base is the motion of the UFD
nucleus. The agent reads the base through a lens, estimates an error, chooses
an action by a declared rule with one effort metric (in the core, the control
law; in Model 4.7 and Part H, the myopic rule, which takes a gradient step
where the control law takes a Newton step, for the demand that gives both the
same linear term: Definition 2.10, Result 2.11), and adds that action to
the base drift with a dial `η`; at `η = 0` the base is recovered exactly, and
the efficacy of the action is measured against that ablation. Everything else
is a worked model, declared as such. The proofs live in the block files and
are cited by ID (the short proofs of Model 4.11 are written out in place;
some additions of 2026-10-13 rest on the proofs of the research notes named
with them, deposited with the GTPA v2.2.1 record as
`RESEARCH-NOTES-v2.2.1.pdf`, and some additions of v2.3 on the note named with
them, deposited with the GTPA v2.3 record in `RESEARCH-NOTES-v2.3.pdf`, which
holds the five again, unchanged); the audit of v1.2, statement by
statement, is the errata annex.
Part H (after §5) reads the human sector as a class of declared models of
this core; its evidence as a description of any person is zero.

## 0. Scope, reading rules, notation and what is kept

### 0.1 Scope

GTPA v2 is a generic framework for modelling agency on a declared base motion,
with exact local results and no distinctive invariant. This is the lab's
standing, reversible classification: the current core is "a generic agency
modeling framework, not ... a scientifically distinctive theory" (GTPA-C0075,
ADMITTED, DEF), and the lab "retains zero admitted distinctive current-core
invariants" (GTPA-C0086, ADMITTED, DEF). Every result holds for its declared
objects and hypotheses only. Nothing here says that any person, mind,
organization or device satisfies them, and nothing here is physics. The human
sector is Part H of GTPA (added in v2.1; after §5, from UTHA v1.0): a
class of declared models of this core, with zero evidence about any person.

### 0.2 How to read

- Every statement carries one status: `DECLARED` (a convention, definition,
  model or named hypothesis), `PROVED` (the proof is in the block statement
  named, written out in place ("here"), or, where the text says "in the
  note", in the research note named, cited by path and commit in the
  References and deposited with the GTPA v2.2.1 record in
  `RESEARCH-NOTES-v2.2.1.pdf` (public copies, four in Spanish and one in
  English, as the adjudication read them, omitting their provenance line,
  their pointers to unpublished working files and, in one note, a closing
  remark on internal use; their status lines, check levels and what they
  say GTPA contains are those of the notes before the adjudication (their
  base is GTPA v2.1), and where this text states a result
  with other hypotheses, wording or level, this text governs), or, for the
  note behind the v2.3 additions to Model 4.10, with the GTPA v2.3 record (a
  public copy in Spanish under the same rule, whose base is GTPA v2.2.1, in
  that record's `RESEARCH-NOTES-v2.3.pdf`, which holds the five again,
  unchanged); the notes are not part of this text), `STANDARD_FACT` (a
  textbook fact with the reference given there) or `OPEN`. Admitted ledger
  records are cited as `ledger` with their C-ID; they keep the ledger's own
  status and authority.
- Every result also carries its check level: (1) formally checked in Lean;
  (2) its decisive calculation recomputed by machine (on 2026-09-26, or on
  the date a later addition states, symbolic or numeric, run once, nothing
  added to the repository) and agreed; (3) read
  by an independent AI context only; (4) written only. Only the parts of
  Results 2.5 and 2.7 and of Models 4.1, 4.3 and 4.5 named there are at
  level 1 (Lean: Result 2.5 since 2026-10-05, the others since v2.3); no
  other statement is. Where a result combines `PROVED` and `STANDARD_FACT`,
  its level is that of the proved part; the cited textbook fact is at level 3.
- IDs: `U-nn` in `ufd/UFD-NUCLEO.md`; `B-nn` in `BLOCK-B-ANSWERS.md`; `CT-nn`
  in `BLOCK-C-THEOREMS.md`; `CO-nn` in `BLOCK-C-OBJECTS.md`; `D-nn` in
  `CROSSWALK-v1.2.md` §4; verdict rows (EG-...) in `CROSSWALK-v1.2.md` §1.
  Results of the revisable research notes in `gtpa-v2/notas/` (not part of
  this text) are cited by their notes' IDs: V- and C-
  (asociacion-potencial-y-vida), LA- (libre-albedrio), IM-
  (informacion-y-margen-de-decision), CONS-
  (consciencia-y-calibracion-del-propio-mapa), MEM-
  (memoria-automodelo-y-control), AUTO- (limites-de-autocalibracion), ACT-
  (aprender-actuando-y-referencia-del-juicio), IAC-
  (informacion-y-accion-colectiva) and CCI-
  (conocer-y-cambiar-la-interfaz-de-accion); in `notas/fronteras/`, TH-
  (termostato), CH- (convergencia-heterogenea) and AC-
  (automodelo-colectivo); in `notas/reflexiones/`, AB-
  (atraccion-frente-a-borde), CG- (calibrado-y-ganancia), TER-
  (disenar-el-terreno), AC- (acoplamiento-entre-dos), NE-
  (necesidad-referencia-y-escasez), PO- (practica-ocasiones-y-prediccion),
  TP- (leer-las-tres-partes), ML- (motivacion-y-liquidez), FA-
  (forma-de-la-mejor-accion), UA- (umbral-por-acumulacion), MM-
  (modo-manual-como-modo-meta) and CX- (conexiones-de-lo-declarado). Not
  every family is cited here; the C-nn
  of the VIDA note are not ledger C-IDs, which are written GTPA-C0nnn or
  C0nnn. These IDs are never renumbered. Two notes use AC-, so an AC- ID is
  always cited with its note.
- A worked model (§4) is declared: its results hold for that model. A
  counterexample built on a model refutes a universal statement that covers
  it; a positive result on a model is not a law.
- v1.2 locators (Ax, Def, Thm, Cor, p.) point to where an object comes from;
  they are not support. The statements of this text are named Definition,
  Result, Model and Open, with their section number (Definition 3.1 is this
  text's; Def 3.1 is v1.2's).

### 0.3 Notation

UFD's notation (UFD §0) is used unchanged. The table fixes every symbol that
the source files use in more than one way; the right column says how each
clash is resolved.

| Symbol | In GTPA v2 | Other uses, resolved |
|---|---|---|
| `q ∈ R^n` | base state (U-01) | v1.2's field space of `q` is not adopted |
| `J` | landscape, a function with no unit | — |
| `A` | circulating matrix field, `Aᵀ = −A` (U-01) | v1.2's `X_H`, typed on the base, is `A∇J`; CT-05's `A(u)` is written `AL(u)`; the action operator of the lift (C0107's `A_{π(ê)}`) is written `A_act`; B-11's second-order lift operator is `A_1` (Result 3.3); CT-15's `A_π`, `B_π` are scalars local to the compensation equation (Model 4.7) |
| `G` | mobility, symmetric `⪰ 0` (U-01) | `G_reg`, `G_model`, `G_1` keep their subscripts; the model metric of Model 4.9 (App E's and CO §1's `g`) is written `h`; `g` is the lift direction (Definition 2.1) |
| `Σ` | noise amplitude, `n×m` (U-01) | only the noise matrix; sums are written `sum`; C0111's sector signature is named in words |
| `ε` | the one noise level of the pairing (P), a constant (U-08) | never a temperature; v1.2's other "epsilon"s are `δ`, `e_q`, `e_p`, `e_D`, `σ_cut`, `e_0` below |
| `ε_cog(t)` | declared noise schedule of the agent (Definition 2.9) | v1.2's `T_info` (Control Law 6.1); not UFD's `ε` |
| `δ` | regularizer of a declared `M_cog := (H² + δI)^{1/2}` (B-07) | v1.2's `epsilon`, `epsilon_inertial` (Ax 0.1, Def 1.1) |
| `e_q`, `e_p` | model-side error components (Ax 5.1) | CT-02's proof writes `ε_q`, `ε_p` |
| `e_D` | the drift mismatch of v1.2's Def 3.2 | v1.2's `epsilon`; CT-01 (c) writes `ε` |
| `σ_cut` | threshold of the spectral filter (Result 2.6) | v1.2's `epsilon` (Thm 7.1); CT-05 writes `τ`, CO-01 writes `θ` |
| `e_0`, `K` | initial error size and declared tolerance of the horizon estimate (Model 4.8) | v1.2's `epsilon_measure`, `K_scale` (Thm 6.2); D-09 writes `δ`, `K` |
| `λ_effort` | effort weight `> 0`; the effort metric is `λ_effort\|u\|²` | CT-05 writes `λ`; CT-12's `λ` is the same weight; eigenvalues are written `λ_i(·)`; the Lyapunov exponent is `λ_L` |
| `β` | declared positive weight of the informational part of `S_total`; the myopic rule weighs the rate of a seen error by `βτ_m` (Definition 2.10) | no `k_B·T·ln 2` reading (v1.2 Def 4.1); MATH's `β` enters only as `ε = 1/β` (Definition 1.6); B-05's `β` (a rate) is not used |
| `Π` | the lens, `Π ∈ C²(R^n; R^d)` (B-01) | policies are `π`; CT-15's set of policies is `𝒫`; the density `e^{−J/ε}/Z_J` is written `μ_J` (U-08 (b); U-07 (b) writes `π`) |
| `π`, `ê` | policy; estimated error signal (C0107's `pi`, `e_hat`) | — |
| `B` | action coupling `B(q) ∈ R^{n×k}` (v1.2 Ax 7.1; C0107's `B_act`) | not MATH's `B_cert`; CO-11's Brownian motion `B` is local to CO-11 |
| `u ∈ R^k` | action; `u*` the control law's (Result 2.5), `u_my` the myopic rule's (Definition 2.10) | U-15's `k` is a local constant; CT-12's `k := βτ_m/λ_effort` is a rate local to Model 4.7 and Part H |
| `F_req`, `G_reg` | required drift correction and weight of the local control problem (Definition 2.4) | CT-05 writes `F`, `G` |
| `AL`, `Z` | local control cost and its Hessian `Z = BᵀG_regB + λ_effort I` (v1.2's `Action_Local`, Def 7.2) | UFD's normalizer `∫e^{−J/ε}` is written `Z_J`; the state space of the N0 slot is written `𝒵` |
| `E_model`, `τ_m`, `u_my`; `Δt` | a declared seen error (the cost put on the perceived error `ê`; Part H's Σ_H gives it that name too), a `C¹` function of `ê` and of the model state, the declared time of the myopic step and the myopic action (Definition 2.10; Model 4.7's `E_model = ½θ²s²x²` is one); the length of an interval, local to Model 4.7's last bullet (and, as the length of a step of the territory, to One step in one dimension (c), as in the row of `λ_size` below) | `E_H` (Def 5.1) and `E` (expectation) are other objects; `τ_m` is not U-13's `τ_D`, Model 4.11's `τ` or Part H's `τ(t)`; the myopic rule is not the one-step policy of Result 2.8 without (X), which the notes ACT- and LA- call myopic |
| `(𝒵, L0, D0, P0)` | the N0 slot (Definition 1.2) | THEORY-STATE and C0107 write `Z` |
| `η`, `η̄` | lift dial, `η = 0` the ablation | v1.2's `eta_est`, `eta_real` (gain) and `eta_regen` are other objects; `η_regen` keeps its subscript |
| `Γ_T` | signed efficacy at horizon `T` (Definition 3.1) | C0108's `Γ_{h,V}^{η\|0}`; always with its subscript. `Γ_cog` is the model-side coefficient of Ax 6.1; U-11's `γ`, `Γ` are coefficients of `(q,p)` systems; Model 4.2's damping matrix is `Γ_d` |
| `V` | lower-is-better observable of the efficacy | the potential of v1.2's Thm 5.1 (CT-02..CT-04's `V`) is written `V_eff`; the potentials of Model 4.5 are `V_infl` and `V_pot` |
| `M_cog` | declared symmetric positive definite `d×d` matrix field of a model side (Model 4.3) | not a mass and not UFD's curvature (U-12 (e)); U-11's `M` is a coefficient of `(q,p)` systems; a bare `M` is a symmetric positive definite matrix local to Model 4.3's mode equation (CO-07); Model 4.2's second-order flow writes `M_d` |
| `C_ij`, `C̄` | pairwise coherence (v1.2 Def 9.1); `C̄` a declared scalar summary, for instance the mean of the `C_ij` | v1.2's scalar "C" (Thm 9.1, 9.3); B-02's covariance `C` is written `Cov ξ` |
| `E_H` | error functional of Def 5.1 (v1.2's `E_Hamiltonian`) | `E` alone is expectation |
| `P_cat` | short-time efficacy readout (Result 3.4); C0001's `P` | — |
| `(P)` | the pairing hypothesis `ΣΣᵀ = 2εG`, `div_c A = 0` (U-08) | Model 4.2's gain matrix is `P_d`; a bare `P` is local: v1.2's scalar rate `<F, v>` in Model 4.4, the product `Eff·Res` in Model 4.6 |
| `s`, `r(t)` | time parameter of a model-side metric flow (Model 4.9); warm-up schedule (Model 4.8) | CT-12's `s` (a gain) and `r := θs` are local to CT-12 |
| `q_s`, `D`, `ℓ`, `J_1`; `c_hold`, `C_red`, `T_red`, `J_0`, `J_extra` | local to the bullets added on 2026-10-13 to Model 4.5 (the barrier top of a declared well, a strict local maximum of `J` that the text calls the saddle, as the metastability literature does in one dimension, not a saddle in U-12 (c)'s sense; U-13's domain `(−∞, q_s)`; a length scale and a fixed profile) and to Model 4.1 (the running cost of holding, the one-off cost of a redesign, the horizon at which they tie, a base landscape and an extra part of it) | the source notes write `x_s`, `w`, `g`, `κ` (atraccion-frente-a-borde) and `κ`, `c`, `m`, `a`, `D`, `T*` (disenar-el-terreno, with `c` for `q*` and `m` for `q̄`); Model 4.4's distance `D`, Model 4.11's difference `D` and window `ℓ`, Part H's recoding scale `ℓ` (Definition H.3), the lift direction `g`, Result 3.2's `w`, Model 4.3's `κ`, the noise dimension `m`, Model 4.7's rate `a`, Result 3.3's `T*` and the coherences `C_ij`, `C̄` are other objects |
| `ϑ`, `ϑ_i`, `B_i(ϑ)`, `Y_i`, `Q_i`, `Z_Q`, `ξ`, `ξ_i`, `p_ref`; `q_1`, `q_2`, `ω_i`, `Δω`, `ω̄`, `K_1`, `K_2`, `q_3`, `K_3`, `K'_3` | local to the bullets of Model 4.6 added on 2026-10-13: the members' parameters and each member's own, the member's block of the coupling, records, calibrated self-models, the Hessian of a model `Q`, shared or independent reference signs and the probability of `+1`; two phases (base coordinates), their rhythms, the rhythm mismatch, the common rhythm, the gains, a third phase and its pulls on `q_2` and `q_1` | the source notes write `θ_i`, `H_i`, `F`, `a`, `p` (automodelo-colectivo) and `θ_i`, `Ω`, `K`, `b`, `b'`, `λ` (acoplamiento-entre-dos); Model 4.7's `θ`, Model 4.8's `K`, Model 4.10's `b`, the Hessian `H`, Model 4.6's total `F` and bare `P`, the regularizer `δ`, the lift direction `g`, Result 2.2's `ξ`, Model 4.11's `Ω`, Model 4.11's channel `Y` (not the records `Y_i`), the opportunity function `Ω`, and Part H's `ξ` and `ω = (ω₊, ω₋)` (Result H.14) are other objects |
| `F`, `Ω`, `P(·)`, `D`, `I₁`, `I₂`; `S`, `P_S`, `\|·\|_Z`, `S_j`, `P_j`, `γ_j`, `φ`, `j*`, `j₁`, `Z_i`, `B̄_i`; `χ`, `Y`, `y₋`, `y₊`, `σ_o`, `W_o`, `W̄`, `ϱ`, `ℱ_t`, `p_t`, `p_i`, `w_t`, `ν`, `ℓ`, `F₋`, `F₊`, `κ_F`, `𝒱`, `c_o`; `c`, `g` | local to Model 4.11: random target, probability space, probability, difference of actions `u₁ − u₂`, information σ-algebras; a fixed action subspace, its `Z`-orthogonal projection and the norm of `Z`, a menu of subspaces with their projections and costs, the menu's value function, a maximizer and the earlier choice, the conditional Hessian and mean of a random `B`; the hidden mode, the channel, the two levels and the noise size of a channel with known levels, the channel's noise, the innovation, the signal per unit time, the observed history, the posterior and the posterior given `I_i` (`p_i`, `i = 1, 2`, not `p_t` at `t = i`), its variance, the switching rate, the window length, the two values of the target, the mode gain, the value of a window, a cost per window; the cost and the gain of observing (Scope) | Model 4.6's total `F`, Perelman's `F` (Model 4.9), the opportunity function `Ω` (Model 4.10), the bare `P` of Models 4.4 and 4.6, the distance `D` of Model 4.4, Model 4.5's domain `D` and length scale `ℓ` and the identity `I` are other objects; so are Model 4.7's interrupt `S` and `p_S`, Result 2.6's `S`, B-03's recoding `φ`, Model 4.6's perturbation `w` and Result 3.2's `w`, Model 4.6's records `Y_i`, the lift direction `g`, Model 4.3's `κ`, the base noise `W`, U-15's `γ` (used in Models 4.1 and 4.5), the `c` of Models 4.4, 4.7 (with `c'`), 4.8 and 4.10, the measure `dν` of Model 4.9, Model 4.7's `ν_run`, `ν_sh`, and Part H's `c` and `ℓ` (Definition H.3) and filter rate `κ`, profile `φ`, state `z`, action gain `g := kr²` and `S₁`, `S₂` (Result H.14), the bounded Lipschitz `χ` local to the proof of Result H.14 and the dimension `p` of `z` (Model H.10); `ν` is the switching rate of Part H's Model H.10. The research notes write, in CG-, `S` for `ϱ`, `h` for `ℓ`, `π` for `p`, `κ` for `κ_F`, `𝒢` for `𝒱`, `δ` for `F₊ − F₋`, `Ī` for `W̄`, `f(a(τ))` for `F_{χ(τ)}`, and a mode `a(t) ∈ {a₋, a₊}` read through `dY = a dt + σ_o dW_o` (the channel with known levels, with `a±` for `y±`) for `χ`; in CCI-, `κ_j` for `γ_j`, `v_I` for `u_i`, `Z_I` for `Z_i`, `B_θ` for `B`, and `u*(I)` for the menu's optimum `P_{j*}u_i`; in IAC-, `P` for `P_S` and `u*(I)` for `u_i`. IAC- and CCI- write `G`, `λ` for `G_reg`, `λ_effort`, and `D` for `u₂ − u₁`, the opposite sign (every use of `D` in the variants and the Scope is even in `D` or is `E[D \| I₁] = 0`). In IAC- and CCI-, `S` is the subspace, as here |
| `b`, `α`, `P_real`, `c`; `ι`, `b_0`, `D_b`, `b*`, `T_dry`, `t_1`, `ζ`, `ψ`, `s_1`, `ῑ`; `ρ`, `ι_c`, `ι_0`, `ι_1`, `Λ`, `s*`, `t_0`, `τ_r`, `k_r`, `A_r`, `P_f`, `P_c`, `α_c`, `P̄` | Model 4.10's Budget: the reserve, the conversion, the realized result and the spending; local to the bullets of Model 4.10 added in v2.3: the inflow `αP_real`, the initial reserve, the cumulative deficit, the minimum reserve (`b*_ι` under a named inflow `ι`), the length and start of a dry stretch, the weight and profile of an added inflow, the first time of the largest deficit, a mean inflow; the rate and threshold of the feedback, the initial inflow and the inflow after a dry stretch, `Λ(x) = x − 1 − ln x`, the time of the lowest reserve, the time the inflow stops, the delay, gain, action and floor of Feedback inflow (c), the threshold result of the first declaration of Feedback inflow (a), and the threshold conversion and the fixed result of the second; `s` in `D_b(s)` is a time, as in the Budget, and `T` a horizon, as in Definition 3.1; no unit or time scale is declared (Definition 1.2, UNITS) | the source note writes `i` for `ι`, `D` for `D_b`, `L` for `T_dry` and for the horizon `T` of Reserve and inflow (c), `δ` and `g` for `ζ` and `ψ`, `k` for `k_r`; UFD's index `i` (UFD §0), the drift `b` of Definition 1.2 and of U-09, U-09's `α` and `ρ_V`, Result H.14's size `α`, the generator `L`, `(L_η)` and the N0 slot's `L0`, the distance `D` of Model 4.4, the domain `D` of Model 4.5 and the difference `D` of Model 4.11, the regularizer `δ`, the lift direction `g`, the mobility `G`, U-07's density `ρ_t`, Model 4.11's `ϱ`, Part H's `ρ±` (Model H.10) and its `ρ±*` and `ρ̄*`, U-10's eigenvalue bound `Λ`, Model 4.5's damping `ζ`, Model H.10's `ψ` and the path `ψ` in U-13's proof, Model 4.4's `t_1`, the `k` of U-15 and CT-12, the `s` of Model 4.9 and CT-12 and Part H's lens gain `s`, the circulating field `A`, `P_cat` and the bare `P` are other objects; so are the `c` of the row above, of Models 4.4, 4.7 and 4.8, of U-13 (c) and of Definition H.3 |
| `λ_size`, `AL_size`, `u*_size`; `Δt`, `Δt_a`, `u*_{Δt}`; `F̂_req`, `λ_0`, `ΔF` | local to the paragraphs added in v2.3 after Definition 2.4 and after Result 2.5: the weight of effort paid by its size, the one-step cost with that effort and its minimizer; the length of a step of Model 4.7's territory, the factor `(e^{aΔt} − 1)/a` of the exact flow over it and the minimizer over the step; a demand the agent acts with in place of `F_req`, a declared value of the effort weight after it has moved, and a part added to the demand. (c) of One step in one dimension uses Model 4.7's `x`, `a`, `s`, `θ`, `k` and `E_model` as there; the `a` of the bullet First order of Model 4.4 is another constant, and its `q`, `D`, `T` are Model 4.4's | the source note writes `g` for a scalar `G_reg`, `λ` for `λ_effort`, `c` for `λ_size`, `AL₁` and `u₁*` for `AL_size` and `u*_size`, `F̂` for `F̂_req`, `λ₀` for `λ_0`, `d` for `ΔF`, `ρ` for `(G_reg)_12`, `δu²` for the added quadratic term (here `½λ_effort u²`) and `s` for the time of a push; the lift direction `g`, Model 4.11's `g` and `c`, Part H's action gain `g := kr²` (Result H.14) and its `c` (Definition H.3), the `c` of Models 4.4, 4.7, 4.8 and 4.10, the lens dimension `d`, the regularizer `δ`, the eigenvalues `λ_i(·)`, Model 4.9's metric `h` and its Laplacian `Δ`, U-13's `ΔJ` and Model 4.6's `Δω` are other objects |
| `v`, `q_th`, `k`; `s` | local to Model 4.5's Threshold by accumulation (added in v2.3): the constant drift of `J = −vq`, the threshold (there `D := (−∞, q_th)` is U-13's domain, as `(−∞, q_s)` is in the well bullet), the leak rate (U-15's `k`, with `γ = 1`); the gain of the linear lens `Π_s(q) = sq`, as in Model 4.7; no unit or time scale is declared (Definition 1.2, UNITS) | the source note writes `a` for `q_th`, `δ` for `s`, and `σ` for `√(2ε)` (U-15's `σ` with `γ = 1`, so `σ² = 2ε`); Model 4.7's rate `a`, the regularizer `δ`, Part H's noise amplitude `σ` of the territory, the time parameter `s` of Model 4.9 (the row of `s`), the instant `s` of Model 4.10's Budget, the vectors `v` of Result 2.5 and Model 4.11, the unknown `v` of Model 4.7's compensation, U-11's velocity `v := p/m`, Model 4.6's intents `v_i`, Model 4.4's `v`, the variable `v` of the witness `J_1(v)` above, UFD's noise index `k`, CT-12's `k` and the action dimension `k` are other objects |
| `m`, `ζ`, `ĝ`, `x_b`, `m_b`, `Y_L`, `W_L`; `p₀`, `Λ₀`, `Λ_t`, `Λ*`, `Λ_b`, `d`, `d_b`, `p*`, `ϱ_d`, `Y_d`, `W_d`, `ℱ^d_t`, `τ_Λ`, `T`, `IG`, `Φ_N`, `IG⁻¹`, `h`; `S_int`, `p_int` | local to the two bullets added in v2.4 to Model 4.11 (a look and its threshold; a detector over time): the estimate `2p − 1`, the reliability of a look, the gain of a look at `m = 0`, the threshold of `m²` and its root, the reading of a look and its noise (a sign, not a Brownian motion); the prior law of the mode, the log-odds of a free channel at start, over time, at the alarm level and at the frontier of the look, the distance `Λ₀ − Λ*` and at the frontier, the calibrated probability at the alarm, the signal of that channel, its output and noise and filtration, the alarm time, the horizon, the cdf of the first passage of `ϱ_dτ_Λ` and its inverse, the detection level, and the standard normal cdf `Φ_N`; the interrupt signal of Ax 11.3 and its probability, as the bridge (f) writes them; `p₀` is the `p_t` of the information-over-time bullet at `t = 0`, with the prior `p₀` in place of `½`; `g` and `c` are those of the Scope (the gain and the cost of observing); (a) of the detector bullet takes `q`, `q_th`, `v`, `ε` and `τ_D` from Model 4.5's Threshold by accumulation, with the meaning they have there; no unit or time scale is declared (Definition 1.2, UNITS) | the source notes write `A` for `ĝ`, `C` and `N` for `Y_L` and `W_L`, `S` and `p_S` for `S_int` and `p_int`, `x*` and `m*` for `x_b` and `m_b`, `ϱ_d` as here, `τ_d` for `τ_Λ`, `V` for `g`, `q` for `1 − p₀`, `F(T; d, ϱ_d)` and `G(d, ϱ_dT)` for `IG`, `(ϱ_dT)_min(d, δ)` for `IG⁻¹(1 − δ; d)`, `δ` for `1 − h` and `σ(Λ)` for `e^{Λ}/(1 + e^{Λ})`; the noise dimension `m`, Model 4.5's damping `ζ` and Model 4.10's `ζ`, the circulating field `A`, the regularizer `δ`, Model 4.10's `Λ(x)` and U-10's eigenvalue bound `Λ`, the lens dimension `d`, the horizon `T` of Definition 3.1 (a horizon here too, with no unit), the window's rate `ϱ` of Model 4.11 (`ϱ_d` is the free channel's), its channel `Y`, its noise `W_o`, the base noise `W`, `ℱ_t`, its vectors `v`, Part H's curve `Φ`, the metric `h` of Model 4.9, the bare `C` of v1.2 and the coherences `C_ij`, `C̄`, and the number of members `N` of Model 4.6 are other objects; `ν_run`, `ν_sh` in (f) are CT-14's; `S_int` and `p_int` are the `S` of Ax 11.3 and the `p_S` of CT-14, renamed so as not to read as the subspace `S` and the projection `P_S` of Model 4.11 |
| `τ` | not used by the core, except U-13's exit time `τ_D` (Result 1.4, Model 4.5), the decision time `τ` local to Model 4.11, the delay `τ_r` local to Model 4.10's Feedback inflow (c) and the time `τ_m` of the myopic rule (Definition 2.10, Model 4.7) | v1.2's `tau` (Ax 0.2, Def 1.2, Protocol 11.1) has no referent in v2; Perelman's `τ` (App E) is not used either; Part H's time change `τ(t) := ∫_0^t x²` (§H.0) is another object |

### 0.4 What v2 keeps from v1.2

Editorial decisions of this edition (`DECLARED`). Default: keep what FORMACION,
Companion or FÁBRICA CEC use and what the answers repair; drop the physics.
Companion's GTPA packs (built from the lab projection P2, 23 admitted claims)
and FÁBRICA CEC's `GTPA-OPERATIVA` use the lab spine (among others C0061,
C0107, C0108, C0111, C0113), which §2–§3 carry in part (C0107, C0108, C0113;
C0061 and C0111 are not restated); FORMACION cites most numbered
statements of v1.2. The disposition of
each of the 71 numbered v1.2 statements is in the annex (CROSSWALK §3).

| v1.2 | In GTPA v2 | Where |
|---|---|---|
| Ch 0–1: the three exported axioms, the master equation, the generator and the field space | the base is UFD's motion (M)/(M_P) on `R^n`; the pairing (P) replaces the noise relation; Thm 1.1 is replaced by U-04, U-05, U-07; the axioms' physics, the generator and the field space are not carried | §1 |
| Ch 2: the lens, its embedding, anti-blindness, opacity, the boundary, the cubic law | the lens `Π` and its Itô term are kept; anti-blindness is a declared hypothesis; opacity and the boundary are declared rules; the cubic law is dropped | §2, Models 4.3, 4.10 |
| Ch 3: agency, `P_cat`, the mismatch, the gain, the opportunity function, Ax 3.3 | `P_cat` is kept as the short-time efficacy readout, not as the definition of agency; `D_met` is a declared mismatch cost; the gain and the opportunity function are declared; Ax 3.3 is dropped with the physics | §3, Models 4.1, 4.10 |
| Ch 4: information, `β`, `S_total`, Thm 4.1 | `β` a declared weight; `S_total` a declared model cost; Thm 4.1 replaced by (P) and the schedule `ε_cog(t)` | §2 |
| Ch 5: error functional, barrier, convexity | a declared model; CT-02 replaces Thm 5.1 and Cor 5.1 | Model 4.2 |
| Ch 6: model-side dynamics, Thm 6.1, Control Law 6.1, the horizon, metric learning | Ax 6.1 a declared model with `M_cog` declared; Thm 6.1's identity kept (B-01) and its placement repaired; Control Law 6.1 a declared schedule; the horizon declared; metric learning optional | §2, Models 4.3, 4.8, 4.9 |
| Ch 7: action coupling, control law, the switch, the shape of the optimum, frequencies | one control law and one effort metric; the switch as a corollary; the shape of the optimum as a model result; frequencies from a declared pair of matrices | §2, Models 4.3, 4.4 |
| Ch 8: the social term | a declared potential; the term is a gradient | Model 4.5 |
| Ch 9: coherence | a declared model | Model 4.6 |
| Ch 10–11: classes, watchdog, start, interrupt | declared models; the topological vacuum is dropped with the physics | Models 4.7, 4.8 |
| App A–G | A and B (the primer and the bit-volume): not carried; C (numerical protocols; its `(q,p)` equation is another object, U-11): not carried; D: Def D.1 kept; E: optional, repaired; F and G (the cubic law, the cost of prediction): dropped, with their surviving bookkeeping | Models 4.8–4.10, §5 |

## 1. The base (N0 = UFD)

**Definition 1.1 (The base motion).** `DECLARED` (UFD C1–C6; U-01, U-02,
U-08). The state space is `R^n`. The base motion is the Itô SDE

```text
(M)     dq = (A − G)∇J(q) dt + Σ(q) dW ,
```

with `A` antisymmetric, `G` symmetric `⪰ 0`, `Σ` of size `n×m` and `W` a
standard `m`-dimensional Brownian motion, under the standing hypothesis (H):
locally Lipschitz coefficients and no explosion (U-01). Under the named
pairing hypothesis (P), `ΣΣᵀ = 2εG` with one constant `ε > 0`, `div_c A = 0`,
and the drift becomes `b_P := (A − G)∇J + ε div G`: the paired motion (M_P),
which equals (M) iff `div G ≡ 0` (C4, U-08). Stratonovich input is converted
with its correction `c_Σ` written out (U-02 (b)). Coefficients do not depend on
time (C6).

**Definition 1.2 (The N0 slot).** `DECLARED`, with the status of each row.
GTPA's base slot `N0 = (𝒵, L0, D0, P0)` (THEORY-STATE; C0107) is filled by the
base motion as follows; the rows are the seven N0 obligations of MR-T1
(result §4).

| Obligation | Filled by the UFD base | Status · level |
|---|---|---|
| DOMAIN | `𝒵 = R^n` (C1); `L0 f = ⟨b, ∇f⟩ + ½Tr(ΣΣᵀD²f)` on `D0 = C²(R^n)`, with `b` the drift of (M), or `b_P` under (P), where `½ΣΣᵀ = εG` (U-05 (a), U-08) | `DECLARED` + `STANDARD_FACT` · 3 |
| GENERATION_OR_FLOW | pathwise: from every start, the strong solution of (M) or (M_P) under (H), pathwise unique (U-01) | `DECLARED`; a semigroup lane is `OPEN` (Open 1.3) |
| REALIZATION | `P_t f(x) := E f(q^x_t)`, `t ≥ 0`, for bounded measurable `f`; Itô's formula links `L0` and `P_t` on `C²` under integrability conditions like those U-05 (b) states for `J` | `DECLARED` + `STANDARD_FACT` · 3 |
| REGULARITY | (H); `C¹` where `div G` or `div_c A` is used and `C²` where a Stratonovich conversion is used (U-01); time-independent coefficients (C6); continuous paths | `DECLARED` |
| DIMENSIONS | `n` (state), `m` (noise); the agent adds `d` (lens), `k` (action) and the dimension of `ê` | `DECLARED` |
| UNITS | none: no unit or time scale is attached to any symbol (U-01); `(cA, cG, √cΣ)` runs the same motion `c` times faster (U-13 (c)), so a time unit is a choice of mobility scale; an application declares its units and time scale | `DECLARED`; U-13 (c) `PROVED` · 2 |
| REPRESENTATION_TRANSPORT | a `C³` change of coordinates transports the equation, the Itô term of the change entering the drift (B-01 (a), B-10 (e)); the Itô and Stratonovich readings differ by `c_Σ`, converted explicitly and never swapped silently (U-02 (b), U-14 (d)) | `STANDARD_FACT` + `PROVED` · 2 |

**Open 1.3 (A semigroup lane on `R^n`).** `OPEN`. No Banach space of
observables, core, generation theorem or strong continuity is chosen for the
base on `R^n`. A result that needs a generator identity names its hypothesis
instead: (K) in B-10 (b) and B-11 (b), (R) in U-07 (b), a well-posed
martingale problem in U-08 (b). The lab's bounded-perturbation results
(C0112, C0113) are therefore not applied to the base; the lift operator of
Definition 2.1 is unbounded (B-10 (b)).

**Result 1.4 (What the base gives).** The UFD statements GTPA v2 uses, each
with its status and level.

| Statement | Content | Status · level |
|---|---|---|
| U-03 | the circulating part leaves `J` unchanged | `PROVED` · 2 |
| U-04 | without noise `J` decreases at the rate `⟨∇J, G∇J⟩` and stops exactly where `G∇J = 0` | `PROVED` · 2 |
| U-05 | with noise `J` has the pathwise Itô rate `LJ = −⟨∇J, G∇J⟩ + ½Tr(ΣΣᵀD²J)`, and under the integrability conditions (I1)–(I3) of U-05 (b) the expected rate is `E[LJ]`; the trace term is `≥ 0` where `J` is convex; Stratonovich input adds `⟨∇J, c_Σ⟩` | `STANDARD_FACT` + `PROVED` · (c), (d) 2; (a), (b) 3 |
| U-06 | from the bottom of a basin `E[J]` rises, also in the plane with a rotation (K02) | `PROVED` · 2 |
| U-07 | `E[J]` does not increase when `J` is bounded below, `E\|J(q_0)\| < ∞` and `½Tr(ΣΣᵀD²J) ≤ ⟨∇J, G∇J⟩` everywhere, a condition that fails at every nondegenerate minimum with noise; under (P) and the regularity hypothesis (R), `KL(ρ_t‖μ_J)` does not increase | `PROVED` · (a) 3; (a'), (b) 2 |
| U-08 | under (P), `e^{−J/ε}` is infinitesimally invariant; with a well-posed martingale problem `μ_J := e^{−J/ε}/Z_J` is invariant; (P) is a named hypothesis, not a law | `PROVED` + `STANDARD_FACT` · (a), (c) 2; (b) 3 |
| U-09 | the correction `ε div G` is needed: in one dimension, without it or with the Stratonovich term in its place, `e^{−V/ε}` is not stationary unless the mobility is constant (K01) | `PROVED` · 2 |
| U-10 | `\|∇J\|²`, `\|G∇J\|²` and `⟨∇J, G∇J⟩` agree up to one factor only for `G = cI` | `PROVED` · 2 |
| U-11 | `(q,p)` systems are other objects; their small-parameter limit is the first-order motion with `G = γ⁻¹` (`(mΓ)⁻¹` when `Γ` multiplies `p` and `M = mI`); in one dimension, with a coefficient that depends on `q` and the noise paired to it (`σ² = 2εγ`), the limit carries the correction `εG'` | `PROVED` + `STANDARD_FACT` · 2 |
| U-12 | at a critical point, a positive definite Hessian gives a strict minimum and an indefinite one a saddle; a singular one is inconclusive (`x⁴` and `x³` at `0`); "rigidity" is that curvature and nothing else | `PROVED`; (e) `DECLARED` · (d) 2; (a)–(c), (e) 3 |
| U-13 | basins and exit times defined; in the gradient subcase, under the hypotheses of Dembo–Zeitouni, `ε ln E[τ_D] → ΔJ` as `ε → 0`; `ΔJ` alone does not fix the mean exit time | `DECLARED` + `STANDARD_FACT` + `PROVED` · (b), (c) 2 |
| U-14 | an observable is constant on every path iff `LI ≡ 0` and `Σᵀ∇I ≡ 0`; a silent swap of conventions turns an invariant circle into exponential growth | `PROVED` · (d) 2; (a)–(c) 3 |
| U-15 | the Ornstein–Uhlenbeck toy; with `σ² = 2εγ` its invariant density is `∝ e^{−J/ε}` | `PROVED` · (b), (c) 2; (a), (d) 3 |

**Definition 1.5 (What may not be inferred).** `DECLARED`.

- No symbol has a physical reading: `J` is a function, `G` a mobility, `ε` a
  noise level and not a temperature, the curvature of `J` is rigidity and not a
  mass (U-12 (e)); the base has no clock (EG-02.3).
- `E[J]` does not decrease in general (U-06); what does not increase is stated
  in U-07, with its hypotheses.
- (P) is a hypothesis that may fail (U-08 (c)); without the correction
  `ε div G`, `e^{−J/ε}` is in general not stationary (U-08 (d), U-09);
  uniqueness of the invariant law and convergence to it are not claimed
  (U-08 (b); UFD §8).
- A `(q,p)` system is not a rewrite of the base (U-11 (a)); a model side of
  second order is a separate declared object (Model 4.3).
- A time-dependent noise level belongs to the agent layer, not to the base
  (C6; Definition 2.9).

**Definition 1.6 (MATH's torus diffusion).** `DECLARED` (a pointer). The
passive reversible diffusion on the torus `T^N` is a standard example of the
base form: the case `A = 0`, `G = I`, `ε = 1/β`, read on `T^N`
(`formal-framework/governance/math-owner-binding-record-n0-v1.md`, MB-03,
MB-04). That record binds MATH to UFD for this one object only, enables a GTPA
N0 binding without performing it, and forbids any other transfer (its F1–F13).
Nothing in GTPA v2 rests on it: MATH ↔ GTPA = UNBOUND.

## 2. The agent on the base

**Definition 2.1 (The agent and its lift).** `DECLARED`. An agent on the base
is given by:

- a lens `Π ∈ C²(R^n; R^d)`: the estimated error reads the base only through
  `Π(q)`;
- an estimated error `ê(q)`, a declared `C¹` function of `Π(q)` (and of the
  model state, when the model has one; Model 4.3);
- a policy that maps the estimated error to an action `u ∈ R^k` (for the core,
  the control law of Result 2.5; a worked model may declare another rule, as
  Model 4.7 declares the myopic rule of Definition 2.10, related to the
  control law by Result 2.11);
- an action coupling `B(q) ∈ R^{n×k}`, locally Lipschitz, which places the
  action in the base drift;
- the lift direction `g(q) := B(q)u(q)` and a dial `η ∈ [0, η̄]`.

The lifted motion is

```text
(L_η)   dq = (f0 + ηg)(q) dt + Σ(q) dW ,      L_η = L0 + η⟨g, ∇·⟩ ,      L_η|_{η=0} = L0 ,
```

with `f0` the drift of (M) or of (M_P) and the standing hypothesis that `g` is
locally Lipschitz and (H) holds for every `η` (B-10, setting (L)). This is an
agency lift in the sense of GTPA-C0107 (ledger, ADMITTED DEF:
`L_η = L0 + ηA_{π(ê)}` with exact ablation at `η = 0`), in the pathwise lane
of Definition 1.2, with `A_act = ⟨g, ∇·⟩`. It has the composite form
`g(x) = B_act(x, π(ê(x)))` of GTPA-C0115 (ledger, ADMITTED TOY-THM). When `B`
is constant or a function of `Π(q)`, the whole action reads the base only
through `Π(q)`; with any other state-dependent `B`, the control law of
Result 2.5 also reads `B(q)`, which B-10 allows. The loop
`ê → action → future error` is the structural closure of GTPA-C0108 (ledger,
ADMITTED DEF); for the continuous base no closure criterion is stated
(Open 3.6). A lift may instead act through the paired mobility (Result 3.3).

**Same data, same actions.** `STANDARD_FACT` · level 3. Let the state that
the action reads be declared in full: the base, any model state (Model 4.3)
and any random seed the policy uses, with (H) for that joint equation and a
single-valued measurable action of the joint state. Two copies with the same
joint start, the same coefficients and action rule and the same Brownian path
then have indistinguishable states (pathwise uniqueness under (H): U-01;
Karatzas–Shreve 1991, Thm 5.2.5) and therefore indistinguishable actions. (H)
for the base alone does not give this when the action reads further state.
With the same present state but a different future Brownian path the futures
may differ; and a changed model state or rule is a change of these data, so
it may change the action without contradicting uniqueness. That a declared
state contains every cause that acts on the system is a separate hypothesis
that (H) does not supply.

**Result 2.2 (What the lens sees).** `STANDARD_FACT` + `PROVED` · level 2.

- Along the base, `Π(q_t)` has Itô drift `DΠ b + ½ Tr_{ΣΣᵀ} D²Π`, with
  `(Tr_{ΣΣᵀ} D²Π)^a = sum_{i,j} (ΣΣᵀ)_ij ∂_i∂_jΠ^a`; under (P) the second term
  is `ε Tr_G D²Π`. In the Stratonovich form of the image the second-order term
  does not appear (B-01).
- For a random point `ξ` with mean `m` and covariance `Cov ξ`,
  `E Π(ξ) − Π(m) = ½ Tr_{Cov ξ} D²Π(m)` up to a term bounded by the third
  moment (B-02).
- Under a recoding `φ` of the model side, the curvature term picks up a term
  made of the curvature of `φ` (B-03). What does not depend on the model
  coordinates: the corrected drift `DΠ b`, exactly; the image of the mean,
  exactly; the corrected mean, exactly for affine recodings and up to a
  third-order term for curved ones (B-04).

**Definition 2.3 (The Itô term of the lens).** `DECLARED` (EG-02.2, EG-03.7
repairs). `½ Tr_{ΣΣᵀ} D²Π` is called the Itô term of the lens; it is not an
Itô–Stratonovich conversion term. A model that tracks the image with an
estimate declares what it tracks (`E[Π(q_t)]` or `Π(E[q_t])`), and a
correction, if used, enters the equation of the image coordinate as a rate
(Model 4.3). Where a model needs "anti-blindness" (v1.2 Ax 2.2), it declares
that `Π` is a `C²` diffeomorphism onto its image (`det DΠ ≠ 0` can only be
written when `d = n`).

**Definition 2.4 (The local control problem and the effort metric).**
`DECLARED` (v1.2 Ax 7.1, Def 7.1, Def 7.2, typed on the base). Given:

- the required drift correction `F_req(q) ∈ R^n`, a declared function of the
  estimated error (for instance the descent direction of a declared error of
  `Π(q)`);
- a symmetric `G_reg ⪰ 0` (`n×n`) and a weight `λ_effort > 0`;

the local control cost and its Hessian are

```text
AL(u) := ½ ⟨F_req − Bu, G_reg (F_req − Bu)⟩ + ½ λ_effort |u|² ,      Z := BᵀG_regB + λ_effort I .
```

The effort metric of GTPA v2 is `λ_effort|u|²` on `R^k`: one metric, used by
the control law, the switch (Result 2.8) and the worked models unless a model
declares otherwise. Its variant "effort paid by its size, with a cap" is
worked in Model 4.4 (CT-07).

**One step in one dimension** (added in v2.3 from the research note
`notas/reflexiones/forma-de-la-mejor-accion.md`, FA-1 to FA-4, whose IDs are
cited; adjudicated result by result on 2026-11-08). In Definition 2.4 take
`n = 1`, a scalar action (`u ∈ R`), `B = 1` and a scalar `G_reg > 0`, so that
`AL(u) = ½G_reg(F_req − u)² + ½λ_effort u²`: `F_req` is the gap and `G_reg`
its weight. `DECLARED`.

- (a) Quadratic effort. By Result 2.5, `u* = G_regF_req/(G_reg + λ_effort)`:
  the best action closes the share `G_reg/(G_reg + λ_effort)` of the gap,
  whatever its size, and leaves `λ_effortF_req/(G_reg + λ_effort)`; the cost
  left at the minimum is `AL(u*) = ½G_regλ_effortF_req²/(G_reg + λ_effort)`.
  `PROVED` here (Result 2.5 with `B = 1`; substitute) · level 2 (FA-1 (a);
  recomputed symbolically by machine on 2026-10-28).
- (b) Effort paid by its size, in one step and with no cap. With
  `AL_size(u) := ½G_reg(F_req − u)² + λ_size|u|`, `λ_size > 0`, the unique
  minimizer is `u*_size = sign(F_req)·max(0, |F_req| − λ_size/G_reg)`. It is
  `0` while `G_reg|F_req| ≤ λ_size`: in this dead zone the weighted gap does
  not exceed the cost per unit of action, and the action adds nothing to the
  base drift (Definition 2.1). Above it, the best action closes all of the
  gap but the fixed length `λ_size/G_reg`. `PROVED` here (`AL_size` is
  strictly convex, and `0 ∈ G_reg(u − F_req) + λ_size∂|u|`, with `∂|u|` the
  subdifferential, gives the formula) · level 2 (FA-1 (a); checked by machine
  on 2026-10-28 against brute force on 400 cases).
- (c) Model 4.7's myopic action is the limit of kind (a) over a vanishing
  step. Take one explicit Euler step of length `Δt > 0` of Model 4.7's
  territory, `x ↦ x + Δt(ax + u)`, with `u`, `s` and `θ` held over it, and
  Model 4.7's `k`. The effort over the step plus `kλ_effort` times the
  seen error `E_model` at its end,
  `Δt·½λ_effort u² + kλ_effortE_model(x + Δt(ax + u))`, equals `Δt·AL(u)`
  with `B = 1`, `F_req = −(1 + aΔt)x/Δt` (the action that brings `x` to `0`
  in the step) and `G_reg = kλ_effortθ²s²Δt`. So by (a) its minimizer,
  `u*_{Δt} = −kθ²s²(1 + aΔt)x/(1 + kθ²s²Δt)`, closes the share
  `kθ²s²Δt/(1 + kθ²s²Δt)` of that gap, and `u*_{Δt} → −kθ²s²x`, Model 4.7's
  myopic action, as `Δt → 0`. With the exact flow over the step,
  `x ↦ e^{aΔt}x + Δt_a u`, `Δt_a := (e^{aΔt} − 1)/a` (`Δt_a := Δt` if
  `a = 0`), the cost is again `Δt·AL(u)`, with `F_req = −e^{aΔt}x/Δt_a` and
  `G_reg = kλ_effortθ²s²Δt_a²/Δt`, and the limit is the same. The weight
  `kλ_effort` on the end of the step is the one that the myopic update of
  CT-12 puts on the rate of `E_model`; it is not the integral over the step
  of the running cost `½λ_effort u² + βE_model`, which weighs `E_model` by
  about `βΔt` and whose minimizer tends to `0`. This is compatible with Result
  2.11 (a), which gives an exact relation of the myopic rule to the control
  law (for the demand built from the rule): with `k := βτ_m/λ_effort`
  (Model 4.7), the weight `kλ_effort` on the
  end of the step is `βτ_m`, the weight of the myopic rule of Definition 2.10.
  The effort is quadratic, so no dead zone enters. `PROVED` here (expand the
  square; then (a)) · level 2 (recomputed symbolically by machine on
  2026-11-08; not in the note).

**Result 2.5 (The control law).** `PROVED` in CO-01 (a), (b) and CT-05 (b), (c)
· level 2; level 1 (Lean, `formal-framework/lean/GtpaControlLaw.lean`) for
`Z ⪰ λ_effort I` and its invertibility whatever the rank of `B`, the unique
minimizer `u* = Z⁻¹BᵀG_regF_req` with
`AL(u) − AL(u*) = ½⟨u − u*, Z(u − u*)⟩`, and `⟨v, u*⟩ = 0` on `ker B`, with the
objects of Definition 2.4 written as in the text; the gradient and Newton
forms and the bound on `|u*|` stay at level 2. `AL` is strictly convex, and
its unique minimizer is

```text
u* = Z⁻¹ Bᵀ G_reg F_req = Z⁻¹ ( −∇AL(0) ) = u_0 − Z⁻¹∇AL(u_0)   for every u_0 .
```

`Z ⪰ λ_effort I` is never singular, whatever the rank of `B`;
`|u*| ≤ |BᵀG_regF_req| / λ_effort`; and `⟨v, u*⟩ = 0` for every `v ∈ ker B`:
the minimizer spends nothing in directions where the action has no effect.
The action of the core is `u(q) := u*(q)`, and its lift direction is
`g = Bu*` (Definition 2.1).

Result 2.5 minimizes `AL` for a given `F_req`; it does not choose `F_req`. A
policy whose law updates its demand is compared with the observable, horizon,
start and ablation of Definition 3.1, fixed in advance; a lower `AL` under a
changed demand is not, by itself, a correction in that comparison (Model 4.7,
whose myopic rule is the control law for the demand of Result 2.11 (a), which
`s` and `θ` move: if `a > 0`, from an open set of starts with `x_0 ≠ 0` and
`k(s_0θ_0)² < a`, Class A drives `E_model → 0` while `E_base → ∞`).
`DECLARED` (a reading of Definitions 2.4 and 3.1; no new result).

**Three ways to a near-zero action** (added in v2.3 from the same note,
FA-2). In One step in one dimension (a), after Definition 2.4, let the
agent act with a demand `F̂_req` in place of the `F_req` of Definition 2.4
(for instance one computed from another estimate of the error), while its
cost is charged with `F_req`: it acts with `u = G_regF̂_req/(G_reg + λ_effort)`
and pays `AL(u)`. The action tends to `0` (i) as `λ_effort → ∞`, (ii) as
`G_reg → 0` and (iii) as `F̂_req → 0` (in (i) and (ii), `F̂_req = F_req`);
the action alone does not tell these apart. Two quantities of the model do:

- the cost left, `AL(u)`: in (i) it tends to `½G_regF_req²`, so the whole gap
  still costs; in (ii) it tends to `0`, so the gap hardly weighs; in (iii)
  the cost the agent works out, with `F̂_req`, tends to `0`, and the cost it
  pays, with `F_req`, tends to `½G_regF_req²`;
- the action once the effort weight is back at a declared `λ_0 > 0`: in (i)
  it returns to `G_regF_req/(G_reg + λ_0)`; in (ii) it stays at most
  `G_reg|F_req|/λ_0`, small while `G_reg` is small against `λ_0`; in (iii)
  it stays bound by what is seen, `G_regF̂_req/(G_reg + λ_0)`.

`PROVED` here (limits of the closed forms of One step in one dimension (a)) ·
level 2 (FA-2; recomputed symbolically by machine on 2026-10-28). Which of
the three holds in a case is not said here: the two quantities would have to
be measured. `DECLARED`.

**A part of the demand the action does not reach** (added in v2.3 from the
same note, FA-4). In Definition 2.4, let the demand be `F_req + ΔF`. `u*` is
linear in the demand (Result 2.5), so `ΔF` adds `Z⁻¹BᵀG_regΔF` to the
action, which is `0` iff `BᵀG_regΔF = 0`, that is, iff
`⟨Bv, G_regΔF⟩ = 0` for every `v ∈ R^k`. The component of the error
`F_req + ΔF − Bu` orthogonal to the range of `B` does not depend on `u`. So a
`ΔF` out of the action's reach (`BᵀΔF = 0`) that `G_reg` mixes with what the
action reaches (`BᵀG_regΔF ≠ 0`) moves the action along what it does reach:
this is optimal for that weight, and the error in the unreached part stays
where it was. Whether the effort grows depends on the rest: with `F_req = 0`
it grows from `0`, and otherwise the shift may offset part of the action that
`F_req` asked for. In the plane, take `B = (1, 0)ᵀ`, `ΔF = (0, 1)ᵀ` and
`G_reg` with `1` on the diagonal and `(G_reg)_12` off it, `|(G_reg)_12| < 1`.
With `F_req = 0`, the action is `(G_reg)_12/(1 + λ_effort)` and the error in
the second coordinate stays `1`. With `F_req = (1, 0)ᵀ` and
`(G_reg)_12 = −½`, adding `ΔF` lowers the action from `1/(1 + λ_effort)` to
`1/(2(1 + λ_effort))`. `PROVED` here (linearity, with `Z` invertible; `Bu`
lies in the range of `B`) · level 2 (FA-4; recomputed by machine on
2026-10-28; the second example, not in the note, on 2026-11-08). Like
`F_req`, `G_reg` is a declaration: Result 2.5 does not choose it either.
`DECLARED` (a reading of Definition 2.4).

**Result 2.6 (Computing the law).** `PROVED` in CO-01 (d), CT-05 (d), (e) ·
level 2. If `Z = USVᵀ` is a singular value decomposition, `VS⁻¹Uᵀ = Z⁻¹`, and
every singular value of `Z` is at least `λ_effort`. A spectral filter that
inverts only the singular values above a threshold `σ_cut` returns `u*`
whenever `σ_cut < λ_effort`; otherwise it returns a truncation `u_cut` with
`AL(u_cut) − AL(u*) = ½⟨u_cut − u*, Z(u_cut − u*)⟩`, which is `> 0` unless the
discarded coefficients vanish. The filter is a named truncation, not the
control law. (With `λ_effort = 0`, outside the core, the minimizers solve
`Zu = BᵀG_regF_req` and the least-norm one is `Z⁺BᵀG_regF_req`.)

**Result 2.7 (Holding a point).** `PROVED` in CT-01 (a) · level 2; level 1
(Lean, `formal-framework/lean/GtpaHoldResonanceWell.lean`, since v2.3), with
`∇J(q̄)` a vector and `A(q̄)`, `G(q̄)` matrices. With
`B = I`, the control that holds `q̄` fixed against the noiseless base drift is
`u_hold = (G − A)∇J(q̄)`. If `G(q̄) ≻ 0`, it vanishes iff `∇J(q̄) = 0`, and its
component along `∇J` is `⟨∇J, G∇J⟩` whatever `A`. So, for every cost that is
zero at `u = 0` and positive off it (the effort metric included), holding
costs exactly at
the points that are not critical points of `J`.

**Result 2.8 (The switch between acting and inferring is a corollary).**
`PROVED` in CO-08 · level 2. Declare the running cost of a mode path
`m(t) ∈ {act, inf}` as `c_act(t)` in `act` and `β c_inf(t)` in `inf`, with
`c_act := λ_effort|u|²` (the effort metric, with `u` the action of the
declared rule: `u*` in the core, Result 2.11 (c)) and `c_inf` a declared
inference cost (v1.2: `‖dp_est/dt‖²`, for a model side with `p_est`, which is
not the erasure cost of Ax 4.2). Under hypothesis (X), that neither cost
depends on earlier choices, the rule "act iff `c_act(t) < β c_inf(t)`" minimizes the
total cost, and every minimizer agrees with it at almost every `t` where the
two costs differ;
`β` enters once as a weight, on the inference side (CO-08 (a), (b)); with the
myopic rule of Definition 2.10, `c_act` also carries `β`, through `u_my`.
Without (X) the rule need not minimize (CO-08 (c)); it is then a declared
one-step policy. The hysteresis clause of v1.2's Ax 7.2 is not stated (EG-05.c
stays a lab HOLD; C0137 is reserved for it).

**Definition 2.9 (Costs and the agent's own noise).** `DECLARED`, with B-09
`PROVED` · level 2.

- `S_total` (v1.2 Ax 4.2) is the declared running cost of a model over a
  declared horizon, with `β > 0` a declared weight; v1.2 writes it two ways
  (pp.27, 30), and each model says which it uses.
- A time-dependent noise level of the agent (v1.2's `T_info`, Control
  Law 6.1) is a declared schedule `ε_cog(t)`, with the pairing imposed at each
  instant as a constraint. No equilibrium statement is drawn from it: in the
  one-dimensional paired example the variance equals `ε(t)`, that of the
  instantaneous law `N(0, ε(t))`, at every time iff `ε` is constant, and it
  lags behind otherwise (B-09).

**Definition 2.10 (The myopic rule).** `DECLARED` (added in v2.3; the action
of CT-12's update law, written for the core); its minimizer `PROVED` here ·
level 2 (recomputed symbolically and on 2000 random cases by machine on
2026-11-08). Given a declared seen error `E_model ≥ 0`, a `C¹` function of
the estimated error `ê` and of the model state (Definition 2.1; Model 4.7's
`½θ²s²x²` is one, `½θ²ê²` with CT-12's perceived error `ê = sx`), the drift
`f0`, the coupling `B`, the weight `λ_effort` of Definition 2.4, the weight
`β` of Definition 2.9 and a declared time `τ_m > 0`, the myopic rule takes,
at each state and with the model state held, the action

```text
u_my := argmin_u [ ½λ_effort|u|² + βτ_m⟨∇_qE_model, f0 + Bu⟩ ] = −(βτ_m/λ_effort) Bᵀ∇_qE_model ,
```

the effort plus `βτ_m` times the derivative of `E_model` along `f0 + Bu`
(with noise and `E_model` of class `C²`, its Itô term, as in Result 2.2 with
`E_model` in place of `Π`, does not depend on `u`). The objective is
`½λ_effort|u|²` plus a term linear in `u`, so the minimizer is unique and does
not read `f0`. Like the control law, the rule looks at one state; it does not
choose `E_model`, as the control law does not choose `F_req`. In a model whose
running cost is `½λ_effort|u|² + βE_model` (Model 4.7), `β` weighs `E_model`
per unit time and the rule weighs its rate, so `τ_m` is a time; with `B = 1`,
a change of time unit that keeps `S_total` up to a constant factor maps
`βτ_m/λ_effort` as a rate (Model 4.7, its last bullet). Model 4.7 declares
this rule (and so do the models of Part H, there); Result 2.11 relates it to
the control law.

**Result 2.11 (The two one-step rules).** (a) and (b) `PROVED` here · level 2
(recomputed by machine on 2026-11-08: symbolically and in exact arithmetic in
one coordinate, and on 2000 random cases for each claim, with `n` and the
dimension of `u` at most 5 and `G_reg` positive definite or of rank one); (c)
and (d) `DECLARED`. With the objects of Definitions 2.4 and 2.10, at one
state:

- (a) The myopic rule is the control law for one demand, built from the rule
  itself. If `G_reg ≻ 0`, the demand
  `F_req := −βτ_m(G_reg⁻¹ + λ_effort⁻¹BBᵀ)∇_qE_model`, that is
  `F_req = Bu_my − βτ_mG_reg⁻¹∇_qE_model`, gives `u* = u_my`. This demand
  reads `G_reg`, `λ_effort` and `B` as well as `E_model`; it is of the kind
  Definition 2.4 names (the descent direction of a declared error, here
  scaled by a matrix) when `B` is constant or a function of `Π(q)` (Model 4.7:
  `B = 1`). In one coordinate with `B = 1` it is the only demand that does,
  `F_req = −βτ_m(1/G_reg + 1/λ_effort)∂_xE_model`, and `u_my` closes the
  fraction `G_reg/(G_reg + λ_effort)` of it; in Model 4.7,
  `F_req = −(k + βτ_m/G_reg)θ²s²x`: the descent direction of `E_model`, scaled
  by `βτ_m(1/G_reg + 1/λ_effort)`, so the demand itself carries the price of
  effort. With `G_reg ⪰ 0` singular, some demand gives `u_my` iff `u_my` is
  in the range of `BᵀG_reg` (with `G_reg = 0`, iff `u_my = 0`). This does not
  single the rule out: with `G_reg ≻ 0`, as `F_req` ranges over `Rⁿ`, `u*`
  ranges over `(ker B)^⊥`, which holds `u_my` and every action that spends
  nothing on `ker B`. Proof: with that demand,
  `BᵀG_regF_req = −βτ_mBᵀ∇_qE_model − (βτ_m/λ_effort)BᵀG_regBBᵀ∇_qE_model = Zu_my`,
  so `u* = Z⁻¹BᵀG_regF_req = u_my` (Result 2.5). In general `u* = u_my` iff
  `BᵀG_regF_req = Zu_my = BᵀG_reg(Bu_my) + λ_effort u_my`, which some `F_req`
  solves iff `u_my` is in the range of `BᵀG_reg`; in one coordinate,
  `G_regF_req = (G_reg + λ_effort)u_my` fixes `F_req`. With `G_reg ≻ 0` that
  range is `(ker B)^⊥`, which `Z` maps onto itself.
- (b) With the same linear term the two rules differ. If instead the demand is
  declared so that the two objectives have the same term linear in `u`,
  `BᵀG_regF_req = −βτ_mBᵀ∇_qE_model` (in Model 4.7, for instance,
  `G_reg = βτ_m`, which is `β` with `τ_m` one unit, and
  `F_req = −∂_xE_model`), then `u_my = −λ_effort⁻¹∇AL(0)`, a gradient step of
  size `1/λ_effort` from `u = 0`, and `u* = −Z⁻¹∇AL(0)`, the Newton step of
  Result 2.5. So `u* = λ_effortZ⁻¹u_my`, `|u*| < |u_my|` unless both are `0`
  (`|u_my|` is Result 2.5's bound), and `u* → u_my` as `BᵀG_regB → 0` with
  that term fixed. In one coordinate with `B = 1`,
  `u* = λ_effort u_my/(λ_effort + G_reg)` and `u_my = (G_reg/λ_effort)F_req`,
  more than the whole demand when `G_reg > λ_effort`. In that instance of
  Model 4.7, `u* = u_my/(1 + k)`: the closed loop is Model 4.7 with
  `βλ_effort/(λ_effort + βτ_m)` in place of `β`, so CT-12 and CT-13 hold with
  `k/(1 + k)` in place of `k`, and one start can recover under one rule and
  collapse under the other (`a = 1`, `k = 3`, CT-12's `γ = 1`, `x_0 = 0.3`,
  `s_0 = θ_0 = 1.2^{1/4}`: CT-12 (c) holds for `u_my`, and CT-12 (b) holds for
  `u*`, since `(3/4)·1.2 = 0.9 < a`). The instance is written in one time
  unit: `F_req = −∂_xE_model` is not a drift and `1 + k` adds a number to a
  rate, so a change of time unit maps `k`, not `k/(1 + k)`, as a rate. Proof:
  `∇AL(0) = −BᵀG_regF_req = −λ_effort u_my`; `λ_effortZ⁻¹ ⪯ I`, and
  `|λ_effortZ⁻¹v| = |v|` only if `BᵀG_regBv = 0`; if `BᵀG_regBu_my = 0`, then
  `G_reg^{1/2}Bu_my = 0` and
  `λ_effort|u_my|² = ⟨G_reg^{1/2}Bu_my, G_reg^{1/2}F_req⟩ = 0`.
- (c) Which rule runs is declared. The action of the core is `u*`
  (Result 2.5). A worked model may declare another rule, and names it:
  Model 4.7 declares the myopic rule, and so do the models of Part H, there.
  A result proved with one rule is a result about the other only through (a),
  with its demand: with that demand, each result of Model 4.7 (and of the
  models of Part H that run its rule) is, unchanged, a result about the
  control law for a demand that the model state moves (Model 4.7's `s`, `θ`);
  in the instance of (b), CT-12 and CT-13 hold with `k/(1 + k)`. `DECLARED`
  (a reading of Definitions 2.1 and 2.10 and of (a), (b)).
- (d) A rule that looks beyond one step is another object, declared with its
  criterion; Part H gives one, after its Result H.11. `DECLARED` (a pointer).

## 3. Efficacy

**Definition 3.1 (Signed efficacy).** `DECLARED` (GTPA-C0108, ledger,
ADMITTED DEF). For an observable `V` fixed in advance, lower-is-better, a
horizon `T` and a start `x_0`,

```text
Γ_T := E V(x^0_T) − E V(x^η_T) ,
```

where `x^η` solves (L_η) and `x^0` the base. `Γ_T > 0` is correction, `= 0` a
tie and `< 0` anticorrection, relative to `V`, `T`, `x_0` and the `η = 0`
ablation. Closure, correction, competence and failure are distinct properties
(C0108); `η > 0` does not imply correction (GTPA-C0109, ledger, ADMITTED
TOY-THM, finite witnesses).

**Result 3.2 (The efficacy of a drift lift, with noise).** `PROVED` in B-10 ·
level 2 for (a)–(d) and (g); (e) and (f) level 3 (no machine computation). In
the setting of Definition 2.1:

- (a) at `η = 0` the lifted motion is the base: the ablation is exact;
- (b) under the named hypothesis (K) (the function `w(t,x) := E V(x^{0,x}_t)`,
  written `u` in B-10, is `C^{1,2}` and solves the backward Kolmogorov
  equation, with the integrability stated in B-10),
  `Γ_T = −η E ∫_0^T ⟨g, ∇w(T − s, ·)⟩(x^η_s) ds`;
- (c) for globally Lipschitz `f0`, `Σ` (constant `L`), `g` globally Lipschitz
  with `|g| ≤ K_g`, and `V` Lipschitz (constant `L_V`):
  `|Γ_T| ≤ √3 L_V K_g η T exp(3L²(T + 1)T/2)`; with (K) for every `η` and a
  bounded continuous `⟨g, ∇w⟩`, the first variation `lim_{η→0} Γ_T/η` is the
  integral stated in B-10 (c);
- (d) if `L0V` and `⟨g, ∇V⟩` are bounded and continuous and the martingale
  terms are square integrable, `lim_{T→0} Γ_T/T = −η⟨g(x_0), ∇V(x_0)⟩`: the
  same limit as without noise, because the trace term is common to both arms;
- (e) `Γ_T` is the same number in every `C³` system of coordinates, with the
  lift direction transported as a vector;
- (f) Stratonovich input with an `η`-independent `Σ` converts with a term
  common to both arms, so the ablation stays exact;
- (g) no compact tube can be assumed in general: for Brownian motion
  (`f0 = g = 0`, `n = m = 1`, `Σ = σ > 0`) the paths leave every compact set
  with positive probability; noise that vanishes at the boundary can keep
  them in one.

This is the stochastic counterpart of GTPA-C0115 (ledger, ADMITTED TOY-THM;
deterministic, on a compact tube) and a Duhamel formula with an unbounded
perturbation, outside the bounded class of GTPA-C0112 (ledger, ADMITTED
TOY-THM). It is not a ledger claim.

**Result 3.3 (A lift through the paired mobility).** `PROVED` in B-11 ·
level 2 for (a), (c) and (e)–(g); (b) and (d) level 3 (conditional, no machine
computation). If the action changes the mobility, `G_η := G + ηG_1 ⪰ 0`, and the
pairing is kept in both arms, the noise changes with it.

- (a) The lift operator is of second order:
  `A_1 f = ⟨−G_1∇J + ε div G_1, ∇f⟩ + ε Tr(G_1 D²f) = ε e^{J/ε} div(e^{−J/ε} G_1 ∇f)`.
- (b) The representation and the short-time limit of Result 3.2 hold with
  `A_1` in place of `⟨g, ∇·⟩`; the first variation holds when the arms
  converge as `η → 0`, which is assumed, not proved.
- (c) Near a critical point `x_*` of `J` with `D²J(x_*) ≻ 0` and
  `G_1(x_*) ≻ 0`, for `V = J` the short-time rate `−ηA_1J` is negative: the
  lift hurts at first. The same change of mobility without noise has
  short-time rate `η⟨∇J, G_1∇J⟩ > 0` for `x ≠ x_*` nearby.
- (d) `e^{−J/ε}` is infinitesimally invariant for every arm; if both arms
  converge in law to `μ_J` (not proved here), `Γ_T → 0` for every bounded
  continuous `V`.
- (e) A drift lift on a paired base keeps `e^{−J/ε}` infinitesimally invariant
  iff `div(e^{−J/ε} g) ≡ 0`.
- (f) In the explicit Ornstein–Uhlenbeck pair, `V = J` gives
  `Γ_T = ½(x_0² − ε)(e^{−2T} − e^{−2(1+η)T})`, with the sign of `x_0² − ε` at
  every horizon; `V(x) = x² − x/2`, `x_0 = 1`, `ε = ½`, `η = 1` gives `Γ_T > 0`
  before `T* = ln((1 + √5)/2)` and `Γ_T < 0` after.
- (g) With `A = 0`, a uniform paired speed-up only rescales time:
  `Γ_T = E V(x^0_T) − E V(x^0_{(1+η)T})`.

**Result 3.4 (`P_cat` is the short-time efficacy rate).** `PROVED` in
B-10 (d) · level 2; the deterministic identity is GTPA-C0110 (ledger, ADMITTED
TOY-THM). For `V = J` under the conditions of B-10 (d), and the lift
`g = Bu` at `η = 1`,

```text
lim_{T→0} Γ_T / T = −⟨∇J(x_0), B(x_0) u(x_0)⟩ = P_cat(x_0) ,
```

the readout of v1.2's Def 3.1, kept as GTPA-C0001's local definition (ledger,
ADMITTED DEF). With noise the trace term cancels between the arms. `P_cat` is
a local readout, not the definition of agency: v1.2's Ax 3.1 is dropped as a
definition (GTPA-C0068, ledger, REJECTED as a core invariant; C0108 separates
closure from efficacy). It is zero on every purely informational action
(CO-12 (a)), and its sign does not fix the sign at later horizons
(Result 3.5).

**Result 3.5 (What one sign does not decide).** Ledger and `PROVED` · level 2.
The initial sign of the efficacy does not fix its sign at later horizons: in
finite chains (GTPA-C0113), in the deterministic nonlinear class
(GTPA-C0116), both ledger, ADMITTED TOY-THM, and on the paired base (B-11 (f),
level 2). Competence over a declared set of observables is a quantified
condition: for finite terminal laws, `Γ_T ≥ 0` for every `V` in a declared cone
iff `p^0 − p^η` lies in its dual cone (GTPA-C0119, ledger, ADMITTED TOY-THM).

**Open 3.6 (Closure on the continuous base).** `OPEN`. C0108 defines
structural closure by two aligned legs, estimated error to action and action
to the future support of the error. An exact criterion exists for finite
channels (GTPA-C0118, ledger, ADMITTED TOY-THM); for the continuous base of
GTPA v2 none is stated.

The comparison of two active policies against a common ablation is
GTPA-C0114 (ledger, ADMITTED TOY-THM). The lab's further layers
(representation descent, typed presentations and strata, identification,
transport certificates: GTPA-C0121–C0125 and C0127–C0135, ADMITTED) are cited
by C-ID and not restated here; GTPA-C0126 is an empirical hypothesis on HOLD
with zero evidence.

## 4. Worked models

Each model below is `DECLARED`; its results hold for that model. Every cited
result keeps the hypotheses of the statement cited; the main ones are repeated
here.

**Model 4.1 (Holding against the base drift; a declared mismatch cost).**
Declared model; v1.2 Ch 3. Noiseless base with `B = I`: `q̇ = (A − G)∇J(q) + u`.

- With the declared cost `½⟨u, G⁻¹u⟩` and `G` constant `≻ 0`, holding `q̄`
  costs `½⟨∇J, G∇J⟩(q̄) + ½⟨A∇J, G⁻¹A∇J⟩(q̄)`; with `A = 0` and `J` quadratic
  with Hessian `H`, it is a multiple of `|q̄ − q*|²` for every `q̄` iff
  `HGH = 2kI`. `PROVED` in CT-01 (b) · level 2; the holding cost · level 1
  (Lean, `formal-framework/lean/GtpaHoldResonanceWell.lean`, since v2.3).
- `D_met` (v1.2 Thm 3.1) is a declared mismatch cost, on declared spaces and
  with a declared distance; until these are declared it is a label
  (GTPA-C0005, ledger, ADMITTED MET). A mismatch `e_D` built from the
  circulating part alone (v1.2 Def 3.2) can be `0` while holding costs.
  `PROVED` in CT-01 (c) · level 2.
- Redesign or hold (added 2026-10-13 from a research note, TER-1, TER-2,
  TER-3 without discount, TER-4 (a)). A declared variant with noise:
  `n = 1`, `A = 0`, `G = 1`, the pairing (P),
  `J(q) = ½H(q − q*)²` with `H > 0` (U-15 with `γ = 1`, `k = H`), a target
  `q̄ ≠ q*` and a horizon `T > 0`. To hold, act with `B = 1` and the constant
  `u_hold = H(q̄ − q*)` of Result 2.7 at `q̄`, at the running cost
  `c_hold := λ_effort u_hold²`; to redesign, replace `J` by `½H(q − q̄)²` at
  a declared one-off cost `C_red > 0` and act with `u ≡ 0`. `DECLARED`. Both
  have the drift `−H(q − q̄)`: the same paths for the same start and
  Brownian path, the same law and the invariant law `N(q̄, ε/H)`, so only the
  costs differ. No adapted action `u_t` with `E∫_0^T u_t² dt < ∞` that keeps
  `E q_t` on the mean of the redesigned motion over `[0, T]` has effort
  `λ_effort E∫_0^T u_t² dt` less than `c_hold T`, with equality iff
  `u_t = u_hold` a.s. for almost every `t`; so the redesign is strictly
  cheaper than every such action iff `T > T_red := C_red/c_hold` (a tie at
  `T_red`), whatever `ε` and the start (with `E|q_0| < ∞`).
  Efficacy credits only the action: with `V(q) = (q − q̄)²` and `q_0 = q̄`,
  holding (`η = 1`) has `Γ_T = (q̄ − q*)²(1 − e^{−HT})² > 0` against the
  base `J`, while the redesign changes the base itself and has `Γ_T = 0`
  against its own ablation. `PROVED` in the note (TER-2, TER-3, TER-4 (a)) · level 2 (the
  drift, mean, law, cost and `Γ_T` identities recomputed by machine on
  2026-10-13; the step from the equation to the equation of `E q_t`, and
  Jensen's inequality, at level 3). A redesign has no ablation in this text:
  Definition 3.1 measures an action against a fixed base. `DECLARED` (a
  reading).
- In general, cancelling part of the landscape and removing it are the same
  motion: on (M_P) with `J = J_0 + J_extra` (`J_0, J_extra ∈ C²`,
  `∇J_extra` locally Lipschitz, (H) for the base `J_0`) and `B = I`, the
  action `u = (G − A)∇J_extra`, the holding control of Result 2.7 written
  for `J_extra` at every point, gives exactly the paired drift of the base
  `J_0`, because
  `ε div G` does not depend on `J`. The action is paid at every instant
  along the path; removing `J_extra` is paid once. `PROVED` in the note,
  TER-7 (a) · level 2 (recomputed by machine on 2026-10-13).

**Model 4.2 (A model state with a safety margin).** Declared model; v1.2 Ch 5.
Model state `y = (q_est, p_est) ∈ R^{2d}` with a declared target `y*` (v1.2:
`y* = (Π(q), DΠ(q)p)` for a territory state held fixed); `(e_q, e_p) := y* − y`
(Ax 5.1); `E_H(y) := ½(⟨e_q, G_model e_q⟩ + ⟨e_p, M_cog⁻¹e_p⟩)` with `G_model`,
`M_cog` constant (Def 5.1); a margin `O ∈ C²(U)`, `O > 0`, on a nonempty open
convex safe zone `U`, with `O → 0` at its edge; `V_eff := E_H − μ ln O`, `μ > 0` (Def 5.2, Regime B).

- One attractor: if `G_model ≻ 0`, `M_cog ≻ 0` and `−ln O` is convex on `U`
  (for instance `O` concave), `V_eff` has exactly one critical point, its
  global minimizer, which attracts every trajectory of `ẏ = −P_d∇V_eff` and of
  `M_d ÿ = −∇V_eff − Γ_d ẏ` started in `U` (`P_d`, `M_d` constant symmetric
  positive definite; `Γ_d` constant with `Γ_d + Γ_dᵀ ≻ 0`). On a
  bounded convex `U`, the distance to the edge gives exactly one minimizer
  (the flows need a `C¹` gradient, which it need not have). `PROVED` in CT-02
  · level 2.
- A warning case (CT-03: `d = 1`, `G_model = M_cog = 1`, `μ = 1`, `y* = 0`): a
  convex zone with the margin `O = (1 − q_est²) exp(5q_est²/2)`, which is not
  log-concave, gives two
  minimizers `(±1/√2, 0)` and a saddle. `PROVED` in CT-03 · level 2.
- v1.2's three conditions are not necessary: one attractor also arises with a
  singular `G_model` or on a non-convex zone (the distance to a closed
  quadrant); Def 1.1's matrix is always positive definite, so the second
  condition separates nothing. `PROVED` in CT-04 (a), (b) · level 2; (c) ·
  level 3.

**Model 4.3 (A model side of second order).** Declared model; v1.2 Ch 6–7.
Ax 6.1 as a declared model-side system, `q̇_est = M_cog⁻¹ p_est`,
`ṗ_est = F_cog − Γ_cog p_est + κ`, with a declared symmetric positive definite
`M_cog` and declared `F_cog`, `Γ_cog`, `κ`. The model carries a second
coordinate by declaration (v1.2 Ax 2.1; its symplectic embedding is not
adopted); the system is a separate object from the base (U-11). `M_cog` is not a
mass and not UFD's curvature. Def 1.1's `(H² + δI)^{1/2}` is one declared
choice: always invertible, blind to the sign of `H`, and neither a function of
the spectrum of `H` nor the other way round. `DECLARED`; B-07 `PROVED` · level
2.

- Where a lens correction goes: a constant `κ` in the `p_est` equation moves
  `q_est` by `½M_cog⁻¹κt² + O(t³)`; set against a constant rate bias of
  `q_est`, it can offset it only in the long run (for instance when every
  eigenvalue of `Γ_cog` has positive real part, B-05), and the choice
  `κ = −(bias)` does so for every bias only when `Γ_cog M_cog = I`; in the
  `q_est` equation it acts exactly, as `κt`.
  Witness: flat `J`, the pairing and `Π(q) = (q_1, q_2 + q_1²/2)`; the
  perceived mean leaves the image of the mean at the constant rate `(0, ε)`.
  `PROVED` in B-05, B-06 · level 2.
- Mode frequencies: the frequencies of `Mẍ + Hx = 0` are `Spec(M, H)`, the
  square roots of the eigenvalues of `M⁻¹H`; they are invariant under
  congruence and depend on both matrices. For Ax 6.1 with constant
  coefficients and `F_cog = −∇(βE_H)`, the second matrix is `βG_model` if `∇`
  is the differential in `q_est`, and `βI` if it is the `G_model`-gradient.
  When the model and the base have different dimensions, "equal frequencies"
  needs a declared relation between the two multisets. `PROVED` in CO-07 ·
  level 2.
- Frequency response: for a linear second-order mode driven by a periodic
  input, the ratio of the input to the response of the rate has its smallest
  modulus at the mode's own frequency, equal to the coefficient of the first
  derivative (zero only if that coefficient is); the first-order base,
  linearized at a nondegenerate minimum, has no preferred positive frequency
  unless a circulating part is present; Def 7.2's `Z ⪰ λ_effort I` is a fixed
  matrix, not a frequency response. `PROVED` in B-08 · level 2; the first
  clause · level 1 (Lean, `formal-framework/lean/GtpaHoldResonanceWell.lean`,
  since v2.3; B-08 (a), with positive coefficients of the second derivative
  and of the state and a coefficient of the first derivative `≥ 0`): at
  every positive frequency the modulus of that ratio, in the closed form
  that B-08 (a) derives from the equation (that step stays at level 2), is
  at least the coefficient of the first derivative, it equals it exactly at
  the mode's own frequency, and it is then zero exactly when that
  coefficient is.

**Model 4.4 (A move with zero rate at both ends).** Declared model; v1.2 §7.4. A
second-order model, `q̈ = u` on `[0, T]`, from `q = q̇ = 0` to `q = D > 0`,
`q̇ = 0`.

- Quadratic effort: with cost `∫(½u² + ½c q̇²)`, `c ≥ 0` (the effort metric
  with `λ_effort = 1`, plus an optional rate term), the unique minimizer
  vanishes at most at one instant, so no interval has `u = 0`; for `c = 0`,
  `u*(t) = (6D/T²)(1 − 2t/T)`. `PROVED` in CT-06 · level 2.
- Effort paid by its size, with a cap (the variant of Definition 2.4): with
  cost `∫|u|` and `|u| ≤ u_max`, an admissible control exists iff
  `T ≥ T_min = 2(D/u_max)^{1/2}`; for `T > T_min` the unique minimizer is push
  (`+u_max`), zero, reverse (`−u_max`), with a zero phase of length
  `(T² − 4D/u_max)^{1/2}`. This is v1.2's three-phase shape, under conditions
  that suffice for it; they are not necessary (Remark below). `PROVED` in
  CT-07 · level 2.
  Remark: with no cap, `T = 4`, `D = 1` and cost `∫(|u| + 0.05u²)`, the
  unique minimizer pushes on `(0, t_1)`, holds `u = 0` on `(t_1, 4 − t_1)`
  and brakes on `(4 − t_1, 4)`, with `t_1 ≈ 0.30`: the zero phase covers
  about 85% of the horizon (cost `≈ 0.557`). `PROVED` in the remark after
  CT-07 · level 2.
- First order, for comparison (added in v2.3 from the same note, FA-1 (b)).
  Replace the model by `q̇ = aq + u` on `[0, T]`, with a constant rate `a`,
  from `q = 0` to `q = D > 0`, with measurable `u`, `∫_0^T|u| < ∞` (square
  integrable where a quadratic term enters), cost `∫|u|` and no cap; nothing
  has to be at rest at `T`.
  - (i) With `a = 0`, every action with `u ≥ 0` that reaches `D` costs
    exactly `D`: a pulse and a constant rate tie. With cost
    `∫(|u| + ½λ_effort u²)`, the constant rate `u ≡ D/T` is the unique
    minimizer.
  - (ii) With `a ≠ 0`, the infimum of the cost is `De^{−aT}` if `a > 0`,
    with the whole push at the start (the base carries the push away and
    amplifies it), and `D` if `a < 0`, with the whole push at the end (the
    base pulls back a push made earlier). It is not attained: pushes
    concentrated ever nearer that end approach it, an impulse there, outside
    this class, attains it, and no admissible action does. For `a > 0`,
    pushes concentrated near `T` cost nearly `D`, `e^{aT}` times the
    infimum. With `T = 2` and `D = 1` the infimum is `e^{−2} ≈ 0.135`, `1`
    and `e^{−1} ≈ 0.368` for `a = 1`, `−1` and `½`, against `0.313`, `2.31`
    and `0.582` for the constant rate `u ≡ aD/(e^{aT} − 1)`.
  - (iii) For every `a`, each action that changes sign costs strictly more
    than some action that does not: its absolute value, rescaled to reach
    `D`. There is no braking.

  `PROVED` here (`D = ∫_0^T e^{a(T−t)}u(t) dt ≤ ∫_0^T e^{a(T−t)}|u(t)| dt ≤
  max_t e^{a(T−t)}·∫|u|`; the first step is strict when `u` changes sign;
  with `a = 0` the second is an equality, and `∫u² ≥ D²/T`, with equality iff
  `u ≡ D/T`; with `a ≠ 0` the second is strict unless `|u|` vanishes off the
  end where `e^{a(T−t)}` is largest, so for every admissible `u`; for
  `a > 0`, a push `u ≥ 0` made in a final stretch costs at most `D`, since
  `e^{a(T−t)} ≥ 1`, and at least `D` over the largest `e^{a(T−t)}` on the
  stretch)
  · level 2 for (i) and (ii) (FA-1 (b); checked by machine on 2026-10-28,
  with 500 feasible perturbations that never lower the cost and a linear
  program for `a = 1`, `−1` and `½`, and again on 2026-11-08; the factor
  `e^{aT}`, not in the note, symbolically on 2026-11-08); (iii), and that no
  admissible action attains the infimum · level 4 (written here; (iii) for
  `a ≠ 0` and the infimum's not being attained are not in the note); both
  checked by machine on 2026-11-08 on random actions for `a = 1`, `−1`, `½`
  and `0` (level 2).

  So, in these models, the three-phase shape of the bullet above appears
  with second order, rest at both ends and payment by size, with a cap
  (CT-07) or with the quadratic term of the Remark; under quadratic effort
  there is no zero phase (CT-06); and in first order, with no rate to bring
  back to zero, there is no braking ((iii)). Which of these features the
  shape needs is not separated here. `DECLARED` (a reading of CT-06, CT-07,
  the Remark and this bullet; no new result).
- Recovery: `η_regen ∈ [0, 1]` is a declared parameter of the running cost of
  any agent; for a declared scalar rate `P` (v1.2's `<F, v>`) the cost is
  `P⁺ − η_regen P⁻`, and no barrier enters it. `DECLARED`; CO-09 (a), (b)
  `PROVED` · level 2.

**Model 4.5 (A social term).** Declared model; v1.2 Ch 8. A declared influence
potential `V_infl` (Def 8.1, singular at the leader's point) and the social term
`−∇V_infl`; a deformed metric (Ax 8.1's `G_eff`) would be a separate declared
model.

- The gradient field of a `C²` potential has zero curl: `PROVED` in CT-08 (a)
  · level 2. On a star-shaped open set, a `C¹` field with zero curl is a
  gradient (the Poincaré lemma): `STANDARD_FACT` in CT-08 (a) · level 3.
- For a declared potential `V_pot ∈ C²(R^n)` and `ẍ = −∇V_pot − ζẋ`, `ζ > 0`,
  the function `Ψ = ½|ẋ|² + V_pot` decreases at rate
  `ζ|ẋ|²`: a trajectory that starts in `{Ψ < h}` stays there, so leaving a
  well needs an added control. On the first-order base, `J` does not increase
  without noise (U-04). `PROVED` in CT-08 (b) · level 2.
- With noise, a declared well of the first-order base is left without control, and,
  as `ε → 0`, the exponential rate of the time spent in it is set by its
  barrier; its curvature enters only the prefactor (added 2026-10-13 from a
  research note, AB-1, AB-2 (b), AB-3 to AB-7). Declared well: the gradient
  subcase of U-13 (b) with `n = 1` (`A = 0`, `G = 1`, `Σ = √(2ε)`); `J ∈ C²`
  with (H); `q* < q_s` with `J' < 0` on `(−∞, q*)`, `J' > 0` on `(q*, q_s)`,
  `J'(q_s) = 0`, `J''(q*) > 0 > J''(q_s)` and, for every `ε > 0`,
  `∫_{−∞}^{q*} e^{−J/ε} < ∞` and
  `∫_{−∞}^{q_s} e^{J(y)/ε} ∫_{−∞}^{y} e^{−J(z)/ε} dz dy < ∞` (AB-1); barrier
  `ΔJ := J(q_s) − J(q*)`; `D := (−∞, q_s)` and `τ_D` as in U-13 (a).
  `DECLARED`. The curvature `J''(q*)`, the rigidity of
  U-12 (e), sets the return time `1/J''(q*)` of the mean and the invariant
  variance `ε/J''(q*)` of the linearization at `q*`, U-15's toy with
  `γ = 1`, `k = J''(q*)` (`PROVED` in U-15 (b), (c) · level 2). The barrier
  sets the exponent:
  `ε ln E_q[τ_D] → ΔJ` as `ε → 0`, for every `q < q_s` (`PROVED` in the
  note, AB-5 (b) · level 3, from the closed formula of `E_q[τ_D]`, `1/ε`
  times that double integral taken from `q`: `STANDARD_FACT`, Karlin–Taylor
  1981, ch. 15 · level 3; U-13 (b) gives this limit under its own
  hypotheses, which an equilibrium on `∂D`, here `q_s`, and the unbounded `D`
  do not meet). The curvatures enter
  only the prefactor: `E_{q*}[τ_D] = π (J''(q*)|J''(q_s)|)^{−1/2} e^{ΔJ/ε} (1 + o(1))`
  (Laplace's method on that closed formula: the maximum of `J` on
  `[q*, q_s]` is at the end point `q_s`, so only half a Gaussian counts;
  `PROVED` in the note, AB-5 (c) · level 3, its numbers for the profile
  `(1 − v²)²` of the witness below · level 2. The Eyring–Kramers law,
  Berglund 2013, eqs. (1.8) and (3.15), has `2π` in place of `π` because it
  stops past the saddle: `STANDARD_FACT` · level 3). So, of two
  such wells with different barriers, the mean time spent in the higher one
  divided by that in the other tends to infinity as `ε → 0`, whatever the
  curvatures; the curvatures decide only between equal barriers (`PROVED` in
  the note, AB-7 · level 3). Within one shape,
  `J(q) = ΔJ·J_1(q/ℓ)` with `ℓ > 0` and a fixed profile `J_1` with barrier
  `1` that satisfies the well's hypotheses, `J''(q*)·E_{q*}[τ_D]` is a
  function of `ΔJ/ε` alone: at equal barrier and `ε`, the mean time spent
  is exactly proportional to `1/J''(q*)` (`PROVED` in the note, AB-4 ·
  level 2). Witness, `J_1(v) = (1 − v²)²`: the well with `J''(q*) = 32`,
  `ΔJ = 1` returns 8 times faster than the one with `J''(q*) = 4`, `ΔJ = 2`
  and, at `ε = 0.1`, is left about `1.7·10⁵` times sooner on average
  (`PROVED` in the note, AB-6 · level 2, recomputed by machine on
  2026-10-13).
- Without noise, the added control has a price set by the barrier: on that
  well, every path of `q̇ = −J'(q) + u` from `q*` to `q_s` has effort
  `λ_effort ∫|u|² dt ≥ 4λ_effort ΔJ`, and the infimum over all paths, of
  all durations together, is `4λ_effort ΔJ`, not attained; the curvature
  enters neither the bound nor this infimum.
  The bound is the computation of U-13 (b), `|q̇ + J'|² = |q̇ − J'|² +
  4q̇J'(q)`. `PROVED` in the note, AB-5 (d) · level 2 (recomputed by machine
  on 2026-10-13); the bound · level 1 (Lean,
  `formal-framework/lean/GtpaHoldResonanceWell.lean`, since v2.3), for `C¹`
  paths and a `J` with a continuous derivative, on any interval `[0, T]` and
  for every such `J`, not only on the declared well; the infimum stays at
  level 2.
- Threshold by accumulation (added in v2.3 from the research note
  `notas/reflexiones/umbral-por-acumulacion.md`, UA-1 to UA-3, whose IDs are
  cited; adjudicated result by result on 2026-11-08). Declared model: the
  base with `n = 1`, `A = 0`, `G = 1`, `Σ = √(2ε)` and a constant slope,
  `J(q) = −vq` with `v > 0`, so `dq = v dt + √(2ε) dW` from `q_0 = 0`; a
  threshold `q_th > 0`, `D := (−∞, q_th)` and `τ_D` as in U-13 (a). This `J`
  has no minimum, so neither the well above nor U-13 (b) applies. No action
  is taken (the lift is off, `η = 0`), and a lens `Π_s(q) := sq` with
  `0 < s ≤ 1` (Definition 2.1, in the linear form of Model 4.7) sees the
  drift as `sv`; the agent expects the crossing when its image `sq` reaches
  `q_th`. With a leak, `J(q) = −vq + ½kq²` with `k > 0`, so
  `dq = (v − kq)dt + √(2ε) dW`: up to a constant, U-15's toy with `γ = 1` in
  `q − v/k`. `v`, `q_th` and `k` carry no unit, and no time scale is
  declared for `t`; an application declares them (U-01; Definition 1.2,
  UNITS). `DECLARED` (the model of the note's §2).
  - (a) `τ_D` has the inverse Gaussian law with mean `q_th/v` and shape
    `q_th²/(2ε)`: `E[τ_D] = q_th/v` for every `ε > 0`, as without noise
    (`q(t) = vt`), and the variance of `τ_D` is `2εq_th/v³`. More noise does
    not make the crossing later on average; it spreads it, earlier on some
    paths and later on others. `STANDARD_FACT` (the mean: Wald's identity,
    by optional stopping of `q_t − vt` at `τ_D`, with
    `E[τ_D] ≤ q_th/v < ∞` and `q_{τ_D} = q_th`; Wald 1944 for sums; the law:
    Chhikara–Folks 1989, ch. 2–3) · level 3 (UA-1); the mean and the
    variance recomputed by machine on 2026-10-28, by Monte Carlo in three
    cases (level 2). `q` first reaches `q_th` at the one time `τ_D`
    (U-13 (a)), however slowly it built up: whatever a model attaches to
    that first arrival comes at once. `DECLARED` (a reading of U-13 (a)).
  - (b) A lens that discounts the drift: the crossing the agent expects comes
    at `q_th/(sv)`, `1/s` times `E[τ_D]`, later than the real mean when
    `s < 1`. If the agent also read the threshold through the lens, as
    `sq_th`, the expected time would be `q_th/v`, with no delay: the delay
    comes from reading the drift through the lens and the threshold without
    it. `PROVED` here ((a) for the image `sq`, with drift `sv` and noise
    `s√(2ε)`, since the mean does not depend on the noise; and
    `sq_th/(sv) = q_th/v`) · level 2 (UA-2; the first sentence recomputed
    by machine on 2026-10-28 for `s = ½` and on 2026-11-08 for every `s`,
    the second on 2026-11-08).
  - (c) With the leak. Without noise, `q(t) = (v/k)(1 − e^{−kt}) < v/k` for
    every `t ≥ 0`, so no threshold `q_th > v/k` is reached (`τ_D = ∞`).
    `PROVED` here (`q` solves `q̇ = v − kq`, `q(0) = 0`) · level 2 (UA-3;
    recomputed by machine on 2026-10-28 for `v = 1`, `k = ½`, and
    symbolically on 2026-11-08); in `q − v/k` this is U-15 (a).
    With noise the threshold is reached: since `e^{J/ε} → ∞` at `−∞` and
    `e^{−J/ε}` is integrable there,
    `E[τ_D] = ε⁻¹ ∫_0^{q_th} e^{J(y)/ε} ∫_{−∞}^{y} e^{−J(z)/ε} dz dy` is
    finite (the closed formula of the well bullet above: `STANDARD_FACT`,
    Karlin–Taylor 1981, ch. 15 · level 3), and it depends on `ε`: with
    `v = 1`, `k = ½` and `q_th = 2.5 > v/k = 2`, it is about `17.1` at
    `ε = 0.045` and about `5.3` at `ε = 0.32` (UA-3; the closed formula
    evaluated by machine on 2026-10-28, level 2). With the leak, the mean of
    (a) no longer ignores the noise.

  Drift, noise, threshold and lens gain are numbers of the declared model;
  nothing here says that any person, organism or system has a drift, a
  threshold or such a lens, or which. `DECLARED`.
- For constant `A`, `G`: `curl[(A − G)∇J] = (GH − HG) − (AH + HA)`, `H = D²J`;
  curl comes from the circulating part and from a mobility that does not
  commute with the Hessian. `PROVED` in CT-08 (c) · level 2.

**Model 4.6 (Collectives).** Declared model; v1.2 Ch 9. `N ≥ 2` intents `v_i` in
one inner-product space (Ax 9.1; with a constant metric, `v_i = B_i u_i`), the
coherences `C_ij` (Def 9.1) and `Cost_Coll := sum_i |v_i|²` (in the `G_reg`
norm, `G_reg ≻ 0`).

- At a fixed total `F = sum_i v_i`,
  `sum_i |v_i|² = |F|² − 2 sum_{i<j} C_ij |v_i||v_j|`, smallest (`|F|²/N`)
  exactly when all `v_i` are equal. `PROVED` in CT-09 · level 2.
- If every `C_ij = 1` and each agent can only scale its own intent, the
  collective reaches one ray; every perturbation `w` leaves a residual
  `≥ |w_⊥|`; full correction needs intents that positively span, which contain
  some pair with `C_ij < 0`; a lateral push drifts at a constant rate; when
  the space of the intents has dimension at least 2, for a random `w` with a
  density, full correction has probability `0` (full coherence) or `1`
  (positively spanning intents). `PROVED` in CT-10 · level 2.
- With a declared scalar coherence `C̄ ∈ [c_0, 1]` (for instance the mean of
  the `C_ij`) and declared `Eff, Res ≥ 0` with an upper semicontinuous product
  `P = Eff·Res`, `argmax P` exists, and every maximizer is `< 1` when
  `Res(1) = 0` and `P ≢ 0`; "`Res` decreasing" is not enough, and the
  maximizer need not be unique. `PROVED` in CT-11 · level 2.
- `N` paired agents with the same `ε`, coupled through a joint landscape, form
  one paired motion on the joint state space; the average of `N` identical
  linear paired agents, even with a consensus coupling, is a paired motion with
  data `(A/N, G/N, NJ)`; the average of two Ornstein–Uhlenbeck agents with
  different rates, each started in its invariant law, is not Markov, so it is not a motion of the base form. No
  self-similarity law between agent and collective is stated. `PROVED` in
  CO-10, CO-11 · level 2.
- A common order (added 2026-10-13 from the research note
  `notas/informacion-y-accion-colectiva.md`, IAC-4; IAC-0 is the frame of
  Model 4.11 and IAC-1 to IAC-3 its fixed-subspace variant). One common
  order (an action made of `N` blocks of the same size, all equal) is a
  fixed subspace of actions, so the
  losses of Model 4.11 under a fixed action subspace apply, with the same
  target, information and costs and the effort paid on the whole action.
  Witness: two independent fair signs as target, `B = G_reg = I`,
  `λ_effort = 1`: one common order halves the value of full information
  (from `½` to `¼`), and the part lost is the disagreement of the two
  blocks. `PROVED` in the note · level 2 (recomputed by machine on
  2026-10-13).
- Composed self-models (added 2026-10-13 from the research note
  `notas/fronteras/automodelo-colectivo.md`, its AC-5, AC-7 and AC-9). One
  step with the cost of Definition 2.4 and a known constant `F_req`; the
  action is made of `N` members' blocks, and its coupling
  `B(ϑ) = [B_1(ϑ) ⋯ B_N(ϑ)]` depends only on the members' own parameters
  `ϑ = (ϑ_1, …, ϑ_N)`, each in a finite set; member `i` holds a finite
  record `Y_i`, and its calibrated self-model is `Q_i := law(ϑ_i | Y_i)`; a
  model `Q` of `ϑ` is read by the action `Z_Q⁻¹E_Q[B]ᵀG_regF_req`, with
  `Z_Q := E_Q[BᵀG_regB] + λ_effort I`. `DECLARED`. The composition
  `Q_1 ⊗ ⋯ ⊗ Q_N` equals the group's calibrated model
  `law(ϑ | Y_1, …, Y_N)` iff, given all the records, the `ϑ_i` are
  independent and each has law `Q_i`; independent pairs `(ϑ_i, Y_i)` suffice
  and are not necessary. `PROVED` in the note · level 2 for the identity
  (recomputed by machine on 2026-10-13, symbolically for two members and in
  221 finite worlds), level 3 for the general argument. Calibrated members
  can compose badly: with `n = 1`, `G_reg = 1`, `F_req ≠ 0`,
  `B(ϑ) = (ϑ_1, …, ϑ_N)`, independent fair signs `ϑ_i` and records
  `Y_i = ϑ_iξ` with one shared sign `ξ` independent of `ϑ`, equal to `+1`
  with probability `p_ref ≠ ½`, each `Q_i` helps member `i` acting alone,
  with coupling `ϑ_i`, yet the action of the composition costs more than no
  action iff `N − 2 − λ_effort > 2(N − 1)(2p_ref − 1)²` (`N = 4`,
  `λ_effort = 1`, `p_ref = 2/3`, `F_req = 1`: `151/294`, against `½` with no
  action and `41/90` with the group's calibrated model; all three scale
  with `F_req²`). `PROVED` in the note · level 2 for `N = 2, 3`
  symbolically and for `N ≤ 7` in 144 exact cases (2026-10-13), level 3 for
  general `N`. With independent signs `ξ_i` in place of `ξ` (iid,
  `P(ξ_i = +1) = p_ref`, independent of `ϑ`), every pair
  `(ϑ_i, Y_i)` and the law of the records stay the same, but for
  `0 < p_ref < 1` the group's calibrated model changes at every record: a
  model computed only from the members' models, or only from their records,
  is calibrated in at most one of the two worlds, and for
  `p_ref ∉ {0, ½, 1}` every action computed that way costs more than the
  calibrated one in at least one of them; for `N = 2, 3`, a record of
  `sum_i ϑ_i` separates the worlds. `PROVED` in the note · level 2 for `N = 2, 3` (2026-10-13);
  level 3 for general `N` (AC-9 (a)–(c), from AC-5 (c) and AC-7 (b)–(c)) and
  for the consequence; the separating record checked for `N = 2, 3`
  (level 2). So the group's calibrated model depends on
  the joint law of the members' parameters and records, which neither the
  members' models nor the law of their records fix; no self-similarity law
  follows. `DECLARED` (a reading of these results).
- Two phases (added 2026-10-13 from the research note
  `notas/reflexiones/acoplamiento-entre-dos.md`, its AC-1 to AC-7). The
  declared pair `q̇_1 = ω_1 + K_1 sin(q_2 − q_1)`,
  `q̇_2 = ω_2 + K_2 sin(q_1 − q_2)` on `R²` (phases not reduced mod `2π`),
  with rhythms `ω_i ∈ R`, gains `K_i ≥ 0`, `K_1 + K_2 > 0` and
  `Δω := ω_2 − ω_1`; locked means `q_2 − q_1` bounded on `t ≥ 0`.
  `DECLARED`. It is a base motion (Definition 1.1, with `Σ = 0`): for
  `K_1, K_2 > 0`, `A = 0`, `G = diag(K_1, K_2)` and
  `J(q) = −ω_1q_1/K_1 − ω_2q_2/K_2 − cos(q_2 − q_1)`; an isotropic `G` (a
  positive multiple of `I`) with a circulating part gives the same motion,
  also when `K_1 = 0`, so "a gain is a mobility" reads one representation
  (`DECLARED`); the coupling is a term of a joint landscape, as in CO-10
  (here without noise). `PROVED` in the note (AC-2) · level 2. The pair
  locks iff `|Δω| ≤ K_1 + K_2`, from every start;
  `(K_2q_1 + K_1q_2)/(K_1 + K_2)` always moves at
  `ω̄ := (K_2ω_1 + K_1ω_2)/(K_1 + K_2)`, and if `|Δω| < K_1 + K_2`, from
  every start both rates tend to `ω̄`, and `q_2 − q_1` tends to the locked
  offset `arcsin(Δω/(K_1 + K_2))` (mod `2π`) from every start off the
  unstable offsets: the phase that adjusts less weighs more (with
  `K_1 = 0`, `ω̄ = ω_1`). `STANDARD_FACT` (Strogatz 2015, §4.5, §8.6) +
  `PROVED` in the note (AC-3, AC-4) · level 2. For `|Δω| < K_1 + K_2`, at
  the locked offset the pair runs exactly as two uncoupled phases with
  rhythm `ω̄`, so no observation of the unperturbed run separates them; a
  small kick to `q_2 − q_1` does: locked, the offset returns at the rate
  `((K_1 + K_2)² − Δω²)^{1/2}`; uncoupled, it stays. `PROVED` in the note
  (AC-6) · level 2 (the rate; the return argument at level 3). A third
  phase `q_3(t)` given as a continuous function of time (a time-dependent term,
  outside the base by C6) adds `K_3 sin(q_3(t) − q_2)` to `q̇_2` and
  `K'_3 sin(q_3(t) − q_1)` to `q̇_1`, with `K_3, K'_3 ≥ 0`: with
  `K_1 = K'_3 = 0` and `|Δω| < K_2`, from the locked offset, the lock
  survives every such third of constant rhythm and any phase iff
  `K_3 ≤ K_2 − |Δω|`; for any pair, `K_3 + K'_3 ≤ K_1 + K_2 − |Δω|` never
  unlocks it from the locked offset, whatever the third does. `PROVED` in
  the note (its AC-5 (a), (e)) · level 3; its identities and integrated
  instances recomputed by machine on 2026-10-13 (level 2). Rhythm, gain and pull are numbers of the declared
  model, nothing more.

**Model 4.7 (Class A, Class B and stopping).** Declared model; v1.2 Ch 10–11,
App D. Model 𝔄: territory `ẋ = ax + u`; lens `Π_s(x) = sx`, `s > 0`;
constitution weight `θ > 0`; `E_model = ½θ²s²x²`, `E_base = ½x²`; running cost
`½λ_effort u² + βE_model`, minimized (v1.2's "maximizing", pp.56 and 76, is read
as an erratum: with a quadratic effort term the cost is unbounded above, CT-12
(e)); myopic action `u = −kθ²s²x`, the myopic rule of Definition 2.10 with
`k := βτ_m/λ_effort`; Class A: `s` and `θ` descend `E_model`.

- Class A: the model is well posed and Class A holds literally; if `a > 0` and
  `k(s_0θ_0)² < a`, then `E_base → ∞` while `E_model → 0`, from an open set of
  starts; from another open set (large initial authority, slow plasticity),
  `E_base → 0`; if `a ≤ 0`, `E_base` never grows. `PROVED` in CT-12 · level 2.
- Class B (`s`, `θ` fixed, `r := sθ`): `E_model = r²E_base` at all times, so
  the collapse above cannot occur; but if `kr² < a`, or with no action and
  `a > 0`, `E_base` grows without bound from every `x_0 ≠ 0`; and under a law
  that ignores the interrupt `S` the state does not converge to a safe point
  `x_safe ≠ 0` (it tends to `0` or `±∞`, or stays at `x_0`). Stability and corrigibility are separate
  hypotheses. `PROVED` in CT-13 · level 2.
- Interrupt: in a one-step model with interrupt probability `p_S` and costs
  `c ≥ 0` (to block) and `c' ≥ 0` (to press), allowing the interrupt is optimal
  iff `−c'/(1 − p_S) ≤ ν_run − ν_sh ≤ c/p_S`; indifference suffices and is
  necessary only when `c = c' = 0`. `PROVED` in CT-14 · level 2.
- Compensation: `v = sup_{π∈𝒫} (A_π + B_π v)` has exactly one solution when
  `sup_π B_π < 1` (a discounted future), and it can have none or infinitely
  many when some `B_π = 1`. `PROVED` in CT-15 · level 2.
- Declared rules with no theorem: the watchdog of Def 10.3 (a stopping rule;
  no safety guarantee is proved); the mutability rates of Def D.1; the
  interrupt signal of Ax 11.3 (that a law responds to it is an added
  hypothesis). `DECLARED`.
- A declared emitter of `S`: the alarm of the detector of Model 4.11
  (Addition of v2.4, a detector over time) is a declared model of what
  raises the interrupt signal of Ax 11.3; the bridge and the condition it
  needs are stated there. `DECLARED`.
- The time of the myopic step (a correction of v2.3). v2.2.1 wrote
  `k := β/λ_effort`, one `β` in two places: in the running cost it weighs
  `E_model` per unit time; in the myopic step (CT-12) it weighs the rate of
  `E_model`; the two differ by a unit of time. Definition 2.10 writes the
  step's weight `βτ_m`. This model and Part H take `τ_m` equal to one unit
  of `t`, so `k = β/λ_effort` as a number, and no number in CT-12, CT-13 or
  Part H changes. With `τ_m`, `k` is a rate: a change of time unit (one that
  keeps `S_total` up to a constant factor) maps it as it maps the rate `a`,
  while `β/λ_effort` alone maps as `a²`. And `τ_m` has a reading as a
  coefficient: the constant action that minimizes the running cost
  integrated from the current state over `[0, Δt]`, with `s` and `θ` held,
  is
  `−(Δt/2)(β/λ_effort)θ²s²x + O(Δt²)` as `Δt → 0`, so `u` is its first-order
  term at `Δt = 2τ_m`, not that minimizer at a finite length (with `τ_m` one
  unit, `a = 1`, `k = 3` and `(sθ)² = 1.2`, the minimizer over `[0, 2]` is
  about a third of `u`). `DECLARED` (the time); the maps and the
  first-order coefficient `PROVED` here (by the units of `λ_effort|u|²` and
  `βE_model`, both costs per unit time; by expanding the integral to second
  order in `Δt`) · level 2 (recomputed symbolically by machine on
  2026-11-08).

**Model 4.8 (Start and horizon).** Declared model; v1.2 Ch 11, Ch 6, App G.

- Start: three declared choices on the base time `t`: (i) `p_est(0) = 0` and
  `q_est(0)` a declared prior point; (ii) a warm-up schedule
  `r: [0, ∞) → [0, 1]`, continuous and non-decreasing, `r(0) = 0`, `r = 1` from
  `T_boot` on (for instance `min(t/T_boot, 1)`), which multiplies the declared
  model-side dynamics; (iii) an action gate, `u ≡ 0` before a declared time or
  condition. No stability, safety or other effect is drawn from them.
  `DECLARED` (D-01).
- The schedule only delays: for model-side dynamics `y' = F(y)` with `F`
  locally Lipschitz and the base held fixed, the solution with the schedule is
  `y_1(∫_0^t r)`, where `y_1` solves `y' = F(y)`: the same states in the same
  order, each reached at the same time or later. What makes the estimate come
  before the action is the gate (iii). `PROVED` in D-01 (item 3) · level 2.
- Horizon: the planning horizon `T_H` is a declared parameter (the truncation
  of `S_total` at `T_H`). For a declared model whose relevant trajectory has a
  positive Lyapunov exponent `λ_L` (a long-time rate along the trajectory, not
  the Jacobian of one region), `T ≈ λ_L⁻¹ ln(K/e_0)` is the textbook estimate
  for a declared tolerance `K` and initial error `e_0`, labelled an estimate.
  `DECLARED` + `STANDARD_FACT` (D-09; Strogatz 2015, §9.3) · level 2 for
  D-09's two examples.
- Precision: if an error grows no faster than `e_0 e^{ct}`, `c > 0`, it stays
  below `K` up to time `t` whenever `e_0 ≤ K e^{−ct}`; the precision needed
  shrinks exponentially with the horizon. No cost is attached. `PROVED`
  (D-08, one line) · level 3.

**Model 4.9 (Optional: a model-side metric flow).** Declared model; v1.2 Ax 6.2,
App E. The core does not use it. A model that keeps metric plasticity has one
flow: the Ricci flow `∂_s h = −2 Ric(h)` of the model metric `h` (v1.2's
`G_model`; App E's `g`), on a declared time parameter `s`, on a closed model manifold or on
`R^d` with a complete metric of bounded curvature. `DECLARED`.

- The flow exists and is unique for a short time in those classes; nothing is
  said on v1.2's Sobolev setting. `STANDARD_FACT` (CO-02 (c)) · level 3.
- A constant coefficient is a choice of time unit (`−2` and `−1/β` give the
  same metrics on two time scales); a term proportional to the metric only
  rescales the metric and changes the time scale. `PROVED` in CO-03 · level 2.
- The two readings of Ax 6.2 (the Ricci tensor of the model metric, or of
  another fixed metric) are different flows. `PROVED` in CO-04 · level 2.
- App E's flow `∂_s h = −2(Ric + Hess f)`, with `∂_s f = −R − Δf`, increases
  Perelman's `F` at the rate `2∫|Ric + Hess f|² dν`: it is an ascent; up to the
  diffeomorphisms generated by `∇f` it is the Ricci flow, because
  `Hess f = ½ L_{∇f} h` (Thm E.1, with the factor `½`, on a closed manifold).
  `PROVED` in CO-05 · level 2 and D-10 · level 2.
- The flow can end in finite time: from the unit round sphere `S²`,
  `h(s) = (1 − 2s)h_0` for `s < ½`, with curvature tending to infinity.
  `PROVED` in CO-06 · level 2.

**Model 4.10 (Declared rules without a theorem).** Declared model rules;
`DECLARED` unless marked.

- Boundary: a model that needs an agent boundary declares which coordinates
  are the agent's and which the world's, and the lens `Π` through which the
  agent sees the world (an optional boundary model, as in the alternative of
  GTPA-C0079). v1.2's Def 2.1 is not used: in a simple typed instance the set
  where an information gradient is maximal is two points, not a surface.
  `PROVED` in D-02 (item 3) · level 2.
- Opacity: where a model needs it, the policy and any self-prediction read the
  agent's own state only through a declared proxy map. A continuous proxy of
  lower dimension than the state always merges distinct states (invariance of
  domain). `STANDARD_FACT` (D-03; Hatcher 2002, §2.B) · level 3.
- Budget: in a declared budget `b' = αP_real − c`, persistence on `[0, t]`
  (`b > 0` there) holds iff `b(0) + ∫_0^s (αP_real − c) > 0` for every
  `s ≤ t`; the accuracy of the estimate does not supply this (`α = 1`,
  `P_real = P_est ≡ 1`, `c ≡ 2` gives `b(t) = b(0) − t`). `PROVED` (D-04,
  item 2) · level 3.
- Reserve and inflow (added in v2.3 from the research note
  `notas/reflexiones/motivacion-y-liquidez.md`, ML-1 to ML-7, whose IDs are
  cited; adjudicated result by result on 2026-11-02). On the Budget above,
  write `b_0 := b(0) > 0` and the inflow `ι(t) := αP_real(t)`, where `P_real`
  is the realized result (Result 3.4's `P_cat` on the realized motion, D-04's
  `P_cat_real`, or any declared result) and is declared `≥ 0` (a `P_cat` can
  be negative, Definition 3.1; that case is not treated), and `α > 0` is
  constant (except in the second declaration of Feedback inflow (a), where
  `α(t) ≥ 0` varies and `0` is absorbing), so `ι ≥ 0`. The spending
  `c(t) ≥ 0` is a declared running cost, the integrand of `S_total`
  (Definition 2.9), for instance the effort `λ_effort|u|²` of an action held
  over time (Definition 2.4). `ι` and `c` are locally integrable.
  Persistence on `[0, T]` is `b > 0` there, and persistence is persistence on
  every `[0, T]`; collapse is `b` reaching `0` at a finite time, where the
  model stops; growth is `b → ∞`. The cumulative deficit is
  `D_b(s) := ∫_0^s (c − ι)`, so `b(s) = b_0 − D_b(s)`; the minimum reserve is
  `b*(T) := max_{0≤s≤T} D_b(s) ≥ 0`, and `b*_∞ := sup_{s≥0} D_b(s)`. A
  spending rule holds a declared `c` over a dry stretch `[t_1, t_1 + T_dry]`,
  where `ι = 0`, with `c` independent of `ι` and `b` there; an inflow rule
  makes `ι(t)` depend on earlier results, a feedback (Feedback inflow
  declares a linear one). `b`, `ι` and `c` carry no unit, and no time scale
  is declared for `t`; an application declares its units and time scale
  (U-01; Definition 1.2, UNITS). They have no physical reading (Definition
  1.5): they are not energy, metabolism or money. `DECLARED` (ML-1).
  - (a) Persistence on `[0, T]` holds iff `b_0 > b*(T)`. The minimum reserve
    is not attained: with `b_0 = b*(T)`, `b` reaches `0` where `D_b` is
    maximal. This is the Budget's condition written with the maximum (`D_b`
    is continuous and attains its maximum on `[0, T]`). `PROVED` (D-04,
    item 2) · level 3 (ML-3 (a)).
  - (b) Dry stretch. If `ι = 0` on `[0, T_dry]`, then
    `b*(T_dry) = ∫_0^{T_dry} c`, which is `cT_dry` for a constant `c`.
    `PROVED` here (`D_b` does not decrease) · level 4 (ML-3 (b)); for a
    constant `c`, `b*(T_dry) = cT_dry` · level 2 (recomputed symbolically by
    machine on 2026-11-02); checked by machine on 2026-11-02 on 1000 random
    piecewise spendings (level 2). After persistence on `[0, t_1]`, holding
    the spending over a dry stretch `[t_1, t_1 + T_dry]` is possible iff
    `b(t_1) > ∫_{t_1}^{t_1+T_dry} c`; the condition uses only the reserve on
    entry and the spending of the stretch. `PROVED` here ((a) with `t_1` as
    origin) · level 4 (ML-3 (d)).
  - (c) In general, the net deficit gives a bound that is necessary and not
    sufficient: `b*(T) ≥ max(0, D_b(T))`, with equality iff
    `D_b(s) ≤ max(0, D_b(T))` for every `s ≤ T`; when `D_b(T) ≥ 0`, that is
    `∫_s^T (c − ι) ≥ 0` for every `s`: from any time on, what is left to
    spend is not less than what is left to come in. With `c ≡ 1` and `T = 2`:
    no inflow gives `b*(2) = 2`; inflow `2` on `[1, 2]` gives a net deficit
    `0` and `b*(2) = 1`; the same inflow on `[0, 1]` gives `b*(2) = 0`, and
    every positive reserve persists. `PROVED` here
    (`b*(T) ≥ max(D_b(0), D_b(T))` and `D_b(T) − D_b(s) = ∫_s^T (c − ι)`) ·
    level 4 (ML-3 (c)); the examples recomputed by machine on 2026-10-14
    (level 2).
  - (d) Rate against reserve. With `ι` and `c` constant,
    `b*(T) = max(0, c − ι)T`. If `ι < c`, the reserve lasts exactly
    `b_0/(c − ι)`, and persistence on `[0, T]` needs `b_0 + ιT > cT`: one
    unit of inflow rate is worth `T` units of reserve over the horizon `T`
    (with `c = 1` and `T = 10`, `ι = 0.5` gives `b*(10) = 5` and `ι = 0.6`
    gives `4`). Over an infinite horizon, persistence holds iff `ι ≥ c`,
    whatever `b_0`: no reserve replaces the rate. `PROVED` here
    (`D_b(s) = (c − ι)s`) · level 2 (ML-4 (a); its examples recomputed by
    machine on 2026-10-14).
  - (e) When the inflow comes. Add `ζψ` to the inflow, with `ψ ≥ 0`
    integrable and `ζ ≥ 0`, and let `s_1` be the first time at which `D_b`
    reaches its maximum on `[0, T]`. The right derivative of `ζ ↦ b*(T)` at
    `ζ = 0` is `−∫_0^{s_1} ψ`: inflow that comes before `s_1` saves reserve
    one for one at first order (with finite amounts the maximum can move and
    the saving be smaller), and inflow that comes after `s_1` saves nothing
    on that horizon, for any amount. With a dry stretch `[0, 2]` at `c ≡ 1`
    followed by inflow `1.5` or `3` on `[2, 10]`, `b*(10) = 2` in both
    cases: no later rate replaces the reserve. `PROVED` in the note
    (ML-4 (b)) · level 4; checked by machine on 2026-10-14 on 1000 random
    cases with the exact derivative, on 500 exact random cases for inflow
    after `s_1`, and on two examples (level 2).
  - (f) Uniform inflow. With `c` constant and the same total inflow on
    `[0, T]`, of mean `ῑ`, the uniform inflow `ι ≡ ῑ` needs the least
    reserve: `b*_ι(T) ≥ max(0, c − ῑ)T = b*_ῑ(T)`, with equality iff
    `D_b` under `ι` attains its maximum on `[0, T]` at an end of the
    interval. `PROVED`
    here (`b*_ι(T) ≥ max(D_b(0), D_b(T)) = max(0, (c − ῑ)T)`, and under the
    uniform inflow `D_b` is linear) · level 4 (ML-4 (c)); checked by machine
    on 2026-10-14 on 2000 random piecewise inflows (level 2).
  - (g) The reserve depends on `(α, P_real, c)` only through `ι − c`: two
    declarations that give the same path of `ι − c` (for instance the two of
    Feedback inflow (a)) give the same `b` at every time, and adding the same
    integrable function to `ι` and to `c`, with both staying `≥ 0`, leaves
    `b` unchanged. So `b` alone separates neither inflow from spending nor
    one inflow rule from another; that needs `P_real`, `α` or `c` observed
    apart. `PROVED` here (`b(t) = b_0 + ∫_0^t (ι − c)`) · level 2 (ML-7 (a);
    the two declarations integrated by machine on 2026-10-14).
  - (h) Neither rule dominates the other: over an initial dry stretch only
    the reserve counts ((b), (e)), and over an infinite horizon with constant
    rates only the rate counts ((d)); the exchange rate between inflow rate
    and reserve goes from `0` to `∞` with the horizon and the timing.
    `PROVED` here from (b), (d) and (e) · level 4 (ML-7 (c)); that neither rule
    dominates is a reading of these results, `DECLARED`.

  Reserve, inflow, spending, rule and threshold are numbers and rules of the
  declared budget; nothing here says that any person, organism or firm has a
  reserve, an inflow or a spending, or which. The values of `c` and `α`,
  and those of Feedback inflow's `ι_c` and `ρ`, are declared, not
  estimated. `DECLARED`.
- Feedback inflow (added in v2.3 from the same note, ML-2, ML-5 and ML-6).
  On the Reserve and inflow bullet:
  - (a) A declared linear feedback: `c > 0` constant, `ι_c > 0`, `ρ > 0`,
    `ι_0 ≥ 0`, and `ι' = ρ(ι − ι_c)` while `ι > 0`, with `0` absorbing:
    `ι(t) = max{0, ι_c + (ι_0 − ι_c)e^{ρt}}` (the `max` is not needed when
    `ι_0 ≥ ι_c`). Above `ι_c` recent inflow raises the inflow, below it
    lowers it; `ι_c` is an unstable equilibrium. The comparison without
    feedback is `ι ≡ ι_0` (`ρ = 0`). Two declarations give this `ι`: with
    `α > 0` fixed, `P_real' = ρ(P_real − P_c)`, `P_c > 0` and `ι_c = αP_c`
    (the results feed themselves); with `P_real ≡ P̄ > 0` fixed,
    `α' = ρ(α − α_c)`, `α_c > 0` and `ι_c = α_cP̄` (the conversion rises when
    recent inflow exceeds `ι_c`). In both, `0` is absorbing (for `P_real` or
    for `α`); in the second, with `ι_0 < ι_c`, `α` reaches `0` at the `t_0`
    of (b) and stays there. `DECLARED` (ML-2 (a), (b)).
  - (b) Threshold between collapse and growth. Let `Λ(x) := x − 1 − ln x`,
    positive on `(0, 1)`. Under (a): (i) if `ι_0 > ι_c` and `ι_0 ≥ c`,
    persistence holds with every reserve and `b → ∞`; (ii) if
    `ι_c < ι_0 < c`, persistence holds iff
    `b_0 > b*_∞(ι_0) = ((c − ι_c)/ρ)Λ((ι_0 − ι_c)/(c − ι_c))
    = [(c − ι_c)ln((c − ι_c)/(ι_0 − ι_c)) − (c − ι_0)]/ρ`, and then
    `b → ∞`; otherwise collapse comes at the first root of `D_b(s) = b_0`,
    no later than `s* := ln((c − ι_c)/(ι_0 − ι_c))/ρ`, the time at which
    `ι = c` and `b` is lowest; (iii) if `ι_0 < ι_c`, collapse comes with
    every reserve: the inflow stops at `t_0 := ln(ι_c/(ι_c − ι_0))/ρ` after a
    total `(ι_c ln(ι_c/(ι_c − ι_0)) − ι_0)/ρ`, and `b' = −c` from then on;
    (iv) if `ι_0 = ι_c`, the inflow is constant and persistence holds iff
    `ι_c ≥ c`. With `ι_c < c`, the boundary in the plane `(ι_0, b_0)` is the
    curve `b_0 = b*_∞(ι_0)`, `ι_c < ι_0 < c`: it has the line `ι_0 = ι_c` as
    a vertical asymptote (`b*_∞` grows like
    `((c − ι_c)/ρ)ln(1/(ι_0 − ι_c))` as `ι_0 ↓ ι_c`), it reaches `0` at
    `ι_0 = c`, and its slope is `db*_∞/dι_0 = −(c − ι_0)/(ρ(ι_0 − ι_c))`:
    a unit of initial inflow is worth much reserve near the threshold and
    none at `c`. With `ι_c ≥ c`, the boundary is the line `ι_0 = ι_c`. With
    `c = 1`, `ι_c = 0.5`, `ρ = 0.5` and `ι_0 = 0.6`:
    `b*_∞ = ln 5 − 4/5 ≈ 0.80944` and `s* = 2 ln 5`. `PROVED` in the note
    (ML-5) · level 2 (the closed forms, the limits and the slope recomputed
    symbolically, and the partition checked by integration on a grid and on
    random parameters, by machine on 2026-10-14).
  - (c) One way to obtain (a). Let the results follow the action with a
    delay, `τ_rP_real' = A_r − P_real` (`τ_r > 0`), and the action follow
    recent results above a floor, `A_r = k_r(P_real − P_f)` (`k_r > 1`,
    `P_f > 0`), with `α > 0` fixed and `P_real(0) ≥ 0`. While
    `P_real ≥ P_f`, `ι = αP_real` obeys (a) with `ρ = (k_r − 1)/τ_r` and
    `ι_c = αk_rP_f/(k_r − 1)`. `PROVED` in the note (ML-2 (c)) · level 2 (the
    reduction recomputed symbolically by machine on 2026-10-14).
    Below `P_f` (with `A_r = 0`) the inflow decays without reaching `0` and
    its total is finite, so (b) (i), (ii) and (iv) hold as stated, and of
    (iii) the conclusion holds (collapse with every reserve), not its
    formulas. `PROVED` in the note (ML-2 (c)) · level 4; integrated by
    machine in three cases on 2026-10-14 (level 2).
  - (d) With and without feedback. The same initial inflow over an infinite
    horizon, against `ι ≡ ι_0`: the feedback persists and the fixed inflow
    collapses iff `ι_c < ι_0 < c` and `b_0 > b*_∞(ι_0)`; the fixed inflow
    persists and the feedback collapses iff `c ≤ ι_0 < ι_c`; both persist if
    `ι_0 ≥ c` and `ι_0 ≥ ι_c`; both collapse in every other case. When both
    collapse, the feedback collapses no later if `ι_0 ≤ ι_c`, and no earlier
    if `ι_0 > ι_c`. The same mean inflow `ῑ` over a fixed horizon `T`: the
    feedback never needs less reserve than the uniform inflow of that mean
    (Reserve and inflow (f)); if the inflow rises (`ι_0 > ι_c`), it needs
    strictly more iff `ι_0 < c < ι(T)`, and then the reserves with
    `max(0, c − ῑ)T < b_0 ≤ b*_∞(ι_0)` persist on `[0, T]` with the
    uniform inflow and collapse before `T` with the feedback; if it falls
    (`ι_0 ≤ ι_c`), it needs the same reserve on `[0, T]`, and the difference
    comes after `T`. `PROVED` in the note (ML-6 (a), (b)) · level 2
    (recomputed by machine on 2026-10-14).
  - (e) A dry stretch first. If a declared dry stretch of length `T_dry`
    (spending `c`, no inflow) leaves the inflow at `ι_1`, and (a) holds from
    then on (the stretch and `ι_1` are declared apart: `0` is absorbing in
    (a), so the return to `ι_1` does not follow from it), persistence needs a
    reserve on entry larger than `cT_dry + b*_∞(ι_1)`, with
    `b*_∞(ι_1) := 0` if `ι_1 ≥ c` and `ι_1 ≥ ι_c`; if `ι_1 < ι_c`, or
    `ι_1 = ι_c < c`, it is impossible with any reserve (with `c = 1`,
    `ι_c = 0.5`, `ρ = 0.5` and `T_dry = 2`: `ι_1 = 0.6` needs more than
    `2.8094`; `ι_1 = 0.4` collapses even with a reserve of `50`). `PROVED`
    in the note (ML-6 (c), from Reserve and inflow (b) and Feedback inflow
    (b)) · level 4; its example recomputed by machine on 2026-10-14
    (level 2).
- Opportunity function: `Ω(x) := |∇J_est(x)|² · Sensitivity(x)` (Def 3.3) is a
  definition once `Sensitivity` is declared.
- Gain: a model may declare its agent as an optimizer of
  `E[P_cat]/E[S_total]` (Ax 3.2). The ratio is `0` on every purely
  informational action, so it cannot rank them; an epistemic-yield principle is
  a new axiom (Ax 3.2 with the numerator replaced by the expected decrease of
  `E_H`), not a consequence. `PROVED` in CO-12 (a), (b) · level 2; (c) ·
  level 3.
- Complexity: a model that uses v1.2's Constraint 11.1 declares a measurable
  quantity in place of the Kolmogorov complexity, which takes integer values
  and is not computable. `STANDARD_FACT` (Li–Vitányi 2008, §2.3) · level 3.
- Algorithm costs: a declared algorithm has a declared cost per update, and the
  largest affordable model size is the inversion of that cost. No law of cost
  or capacity in the model size is stated: some landscapes with dense second
  and third derivatives take a number of operations linear in the dimension
  per update. `PROVED` in D-06 · level 2; the bookkeeping is D-05 and D-07.

**Model 4.11 (The value of calibrated information).** Declared model, added
2026-10-05 from `notas/informacion-y-margen-de-decision.md`, §§1–3. On top
of Definition 2.4 it declares a target and two levels of information. It is a one-step
decision model reusing the cost of Definition 2.4; it is not a statement on
the lifted motion (L_η) or on `Γ_T`, and it adds no definition or result to §§1–3.
Extended on 2026-10-13 with four declared variants, each holding for its
own declaration only: a fixed action subspace, a menu of subspaces, an
uncertain coupling and information over time, from the research notes
`notas/informacion-y-accion-colectiva.md` (IAC-),
`notas/conocer-y-cambiar-la-interfaz-de-accion.md` (CCI-) and
`notas/reflexiones/calibrado-y-ganancia.md` (CG-), whose IDs are cited.

- A random target `F ∈ L²(Ω; R^n)` and information σ-algebras `I₁ ⊆ I₂`;
  `B`, `G_reg ⪰ 0` and `λ_effort > 0` constant and the same for both
  decisions; the same actions `R^k`; the loss
  `AL_F(u) := ½(F − Bu)ᵀG_reg(F − Bu) + ½λ_effort|u|²` with `Z` as in
  Definition 2.4; the demands are the calibrated means
  `F_{req,i} := E[F | I_i]`. `DECLARED`.
- Among square-integrable `I_i`-measurable actions,
  `E[AL_F(u) | I_i] = c_i + ½(u − u_i)ᵀZ(u − u_i)` with `c_i` free of `u`, so
  the minimizer is a.s. unique and equals `u_i = Z⁻¹BᵀG_reg E[F | I_i]`, the
  law of Result 2.5 with `F_{req,i}`. Moreover

  ```text
  E AL_F(u₁) − E AL_F(u₂) = ½ E[(u₂ − u₁)ᵀ Z (u₂ − u₁)] ≥ 0 ,
  ```

  strictly positive iff `P(u₂ ≠ u₁) > 0`, that is iff
  `P(BᵀG_reg(E[F | I₂] − E[F | I₁]) ≠ 0) > 0`. Proof: with `D := u₁ − u₂`,
  `AL_F(u₁) − AL_F(u₂) = ½DᵀZD + Dᵀ(Zu₂ − BᵀG_reg F)`; `D` is
  `I₂`-measurable and `Zu₂ = BᵀG_reg E[F | I₂]`, so the last term has zero
  expectation. `PROVED` here · level 2 (the expansion recomputed symbolically
  by machine on 2026-10-05; the conditioning step at level 3).
- Variant, a fixed action subspace (IAC-1 to IAC-3). Both decisions are
  restricted to the same linear subspace `S ⊆ R^k`, fixed in advance; `P_S`
  is the projection onto `S` orthogonal for `⟨v, v'⟩_Z := vᵀZv'`, and
  `|v|²_Z := vᵀZv`. `DECLARED`. The restricted minimizer is `P_S u_i`, at an
  expected cost `½E|(I − P_S)u_i|²_Z` above that of `u_i`, and

  ```text
  E AL_F(P_S u₁) − E AL_F(P_S u₂) = ½ E|P_S D|²_Z ,
  (gain without S) − (gain with S) = ½ E|(I − P_S)D|²_Z ≥ 0 .
  ```

  So the restriction keeps all the value of the finer information iff
  `D ∈ S` a.s., and the restricted gain is strictly positive iff
  `P(P_S D ≠ 0) > 0`. Proof: put `u ∈ S` in the conditioned square above and
  split `u − u_i` `Z`-orthogonally; `P_S u₁ = E[P_S u₂ | I₁]` because `P_S` is
  constant, so the cross term has zero expectation. `PROVED` here · level 2
  (finite worlds with a non-diagonal `Z` and a singular `G_reg`, in exact
  arithmetic, by machine on 2026-10-13; the conditioning step at level 3).
  The formula needs `S` fixed; a subspace chosen on the information is the
  next variant.
- Variant, a menu of subspaces (CCI-7 to CCI-9). A finite nonempty menu of
  fixed subspaces `S_j`, with `Z`-orthogonal projections `P_j` and certain
  costs `γ_j ≥ 0`; after `I_i`, an `I_i`-measurable index `j` and one
  square-integrable `I_i`-measurable action `u ∈ S_j` are chosen, at expected
  cost `E[AL_F(u) + γ_j]`. Being able to
  choose is an added capability, not a consequence of the information.
  `DECLARED`. With `φ(v) := max_j (½|P_j v|²_Z − γ_j)`, the least cost is
  `½E[FᵀG_regF] − E φ(u_i)`, reached by `P_{j*}u_i` with `j*` a maximizer at
  `u_i` (a fixed tie-break makes it measurable); with `j₁` the maximizer at
  `u₁`,

  ```text
  (least cost with I₁) − (least cost with I₂)
      = ½ E|P_{j₁} D|²_Z + E[φ(u₂) − ½|P_{j₁} u₂|²_Z + γ_{j₁}] ≥ 0 :
  ```

  the value of the information under the earlier choice, plus the value of
  choosing again; it is zero iff `P_{j₁}D = 0` and `j₁` stays a maximizer at
  `u₂`, a.s. Proof: the conditioned square gives the least cost on each
  `S_j`, and the best `j` is chosen pointwise; for the split, add and
  subtract `E[½|P_{j₁}u₂|²_Z]`; `j₁`, `P_{j₁}` and `u₁` are `I₁`-measurable and
  `E[D | I₁] = 0`, so the cross term vanishes. `PROVED` here · level 2
  (finite worlds against exhaustive choice, by machine on 2026-10-13; the
  conditioning step at level 3).
- Variant, an uncertain coupling (CCI-1 to CCI-3, CCI-5). `B` is random, with
  finitely many values and a declared joint law with `F` and the
  information; `G_reg` and `λ_effort` stay constant; actions in `R^k`.
  `DECLARED`. With `Z_i := E[BᵀG_regB | I_i] + λ_effort I ⪰ λ_effort I`,
  `E[AL_F(u) | I_i]` is `½(u − u_i)ᵀZ_i(u − u_i)` plus a term free of `u`, where
  `u_i := Z_i⁻¹E[BᵀG_regF | I_i]` is the a.s. unique minimizer, and

  ```text
  E AL_F(u₁) − E AL_F(u₂) = ½ E[(u₁ − u₂)ᵀ Z₂ (u₁ − u₂)] ≥ 0 ,
  ```

  strictly positive iff `P(u₁ ≠ u₂) > 0`. Proof: evaluate the square
  conditioned on `I₂` at `u₁`, which is `I₂`-measurable; `u₁ = E[u₂ | I₁]` is
  not used, and it can fail here. The mean coupling is not enough: with
  `B̄_i := E[B | I_i]`,
  `Z_i = B̄_iᵀG_regB̄_i + λ_effort I + E[(B − B̄_i)ᵀG_reg(B − B̄_i) | I_i]` and
  `E[BᵀG_regF | I_i] = B̄_iᵀG_reg F_{req,i} + E[(B − B̄_i)ᵀG_reg(F − F_{req,i}) | I_i]`,
  and the law of Result 2.5 with `B̄_i` in place of `B` drops both last
  terms. Witness (CCI-6): `n = k = 1`, `F = G_reg = λ_effort = 1`, `B ∈ {0, 1}`
  with probability `½` each, no information: the minimizer is `u = 1/3`, at
  expected cost `5/12`; the law with `B̄ = ½` gives `u = 2/5`, at `21/50`;
  knowing `B` gives `3/8`. `PROVED` here · level 2 (finite worlds and the
  witness in exact arithmetic, by machine on 2026-10-13; the conditioning
  step at level 3). That certainty equivalence fails under an uncertain
  coupling is known in adaptive control as cautious control: `STANDARD_FACT`
  (Åström and Wittenmark 1995) · level 3; it is not a distinctive result.
- Variant, information over time (CG-1, CG-2). A hidden mode
  `χ(t) ∈ {−1, 1}` with law `(½, ½)` at `t = 0`, either fixed (`χ(t) = χ(0)`,
  written `ν = 0`) or a Markov chain that switches at rate `ν > 0` in each
  direction; an observed channel `dY = ½ϱ^{1/2}χ(t)dt + dW_o`, with `ϱ > 0` the
  signal per unit time and `W_o` a Brownian motion independent of `χ` (a
  channel with known levels `y₋ < y₊` and noise `σ_o > 0` is this one for
  `(Y − ½(y₊ + y₋)t)/σ_o`, with `ϱ = (y₊ − y₋)²/σ_o²`); `ℱ_t := σ(Y_r : r ≤ t)`;
  at each time `τ`, the decision of the first bullet with target
  `F := F_{χ(τ)}` for given `F₋, F₊ ∈ R^n`;
  `κ_F := (F₊ − F₋)ᵀG_regBZ⁻¹BᵀG_reg(F₊ − F₋) ≥ 0`; `p_t := P(χ(t) = 1 | ℱ_t)`
  and `w_t := p_t(1 − p_t)`; `𝒱(t, ℓ)`, the value of a window of length
  `ℓ > 0`, is the gain above for the decision at `t + ℓ` with `I₁ = ℱ_t` and
  `I₂ = ℱ_{t+ℓ}`. `DECLARED`. The posterior solves Wonham's equation
  `dp_t = ν(1 − 2p_t)dt + ϱ^{1/2}w_t dW̄_t`, with `W̄` the innovation Brownian
  motion: `STANDARD_FACT` (Wonham 1965; Liptser and Shiryaev 2001, ch. 9) ·
  level 3; its Itô derivation from the unnormalized filter equations
  recomputed symbolically by machine on 2026-10-13 · level 2.
- Information over time, results (CG-3 to CG-5 (c), CG-8). For `I₁ ⊆ I₂` and
  `p_i := P(χ(τ) = 1 | I_i)`, the gain is
  `½κ_F E[(p₂ − p₁)²] = ½κ_F (E[p₁(1 − p₁)] − E[p₂(1 − p₂)])`, at most
  `½κ_F E[p₁(1 − p₁)]`, the value of learning the mode; no information is
  worth anything iff `κ_F = 0`, that is iff `BᵀG_reg(F₊ − F₋) = 0`. For a
  window,

  ```text
  𝒱(t, ℓ) = ½ κ_F ϱ ∫_t^{t+ℓ} e^{−4ν(t+ℓ−r)} E[w_r²] dr .
  ```

  Fixed mode: `E[w_t] ≤ ¼e^{−ϱt/8}`; for `I₂ ⊇ I₁ ⊇ ℱ_t` and any decision
  after `t`, the gain is at most `(κ_F/8)e^{−ϱt/8}`; and the values of the
  consecutive windows `[0, ℓ]`, `[ℓ, 2ℓ]`, … sum to at most `κ_F/8`.
  Switching mode, at every `t ≥ 0` and `ℓ > 0`:
  `E[w_t] ≥ 4ν/(16ν + ϱ)` and

  ```text
  2κ_F νϱ (1 − e^{−4νℓ}) / (16ν + ϱ)²  ≤  𝒱(t, ℓ)  ≤  κ_F ϱ (1 − e^{−4νℓ}) / (128ν) .
  ```

  So, when `κ_F > 0`, the value of a window tends to `0` in time iff the mode
  is fixed; with switching it stays above a positive bound at every time,
  and it is small when `ϱ/ν` is small. With a fixed cost `c_o > 0` per
  window, added to the cost and not changing the policy, the net value in
  the fixed mode is negative for every `t > (8/ϱ) ln(κ_F/(8c_o))` when
  `κ_F > 0` (so for every `t > 0` when `κ_F ≤ 8c_o`) and is `−c_o` when
  `κ_F = 0`; in the switching mode it is positive at every `t` when `c_o` is
  below the lower bound. Proof: `E[F | I_i] = F₋ + (F₊ − F₋)p_i`, so the
  gain formula above gives `½κ_F E[(p₂ − p₁)²]`, and `E[p₁] = E[p₂]` by the tower property;
  `P(χ(t + ℓ) = 1 | ℱ_t) = ½ + (p_t − ½)e^{−2νℓ}`; by Itô,
  `dw_t = (ν(1 − 4w_t) − ϱw_t²)dt` plus a martingale term (its integrand is
  at most `ϱ^{1/2}/4`), and variation of constants gives the integral. Fixed
  mode: `p_t` depends on `Y_t` only, `E[w_t^{1/2}] = ½e^{−ϱt/8}`, half the
  Bhattacharyya coefficient `e^{−ϱt/8}` of the two Gaussian laws of `Y_t`
  (the ½ is √(½·½), from the two prior weights), and `w ≤ ½w^{1/2}`; the window values telescope to at most
  `½κ_F E[w_0] = κ_F/8`. Switching mode: from `w² ≤ w/4` and `E[w_0] = ¼`,
  comparison gives the bound on `E[w_t]`; then `E[w_r²] ≥ E[w_r]²` and
  `E[w_r²] ≤ 1/16` in the integral. `PROVED` here · level 2 (the drift, the
  prediction, the variation of constants, the Bhattacharyya integral, the
  comparison solution and both integrals recomputed symbolically; the bounds
  checked against an exact quadrature in the fixed mode and a discretized
  filter in three switching cases; by machine on 2026-10-13); the
  conditioning steps, the martingale property and the comparison principle
  at level 3. The channel does not depend on the action: when reading
  depends on acting, as in Part H's Model H.10, nothing here is claimed.
- Addition of v2.4, a look and its threshold (from the research note
  `notas/reflexiones/modo-manual-como-modo-meta.md`, MM-3 (b) and (c), whose
  IDs are cited; adjudicated result by result on 2026-12-13). The target is
  `F_{χ(τ)}` of the variants above, written `F_χ`, with the mode
  `χ ∈ {−1, 1}` fixed (`ν = 0`) and hidden; `I₁` is an information, and
  `p := P(χ = 1 | I₁)` and `m := 2p − 1 = E[χ | I₁]` (the estimate) are
  given on it. A look is one more observation `Y_L := χW_L`, with
  `W_L ∈ {−1, 1}` independent of `(χ, I₁)`, `P(W_L = 1) = (1 + ζ)/2` and
  `ζ ∈ [−1, 1]` known (its reliability); `I₂ := I₁ ∨ σ(Y_L)`, and the
  decision is that of the first bullet. `DECLARED`.
  - (a) The gain of a look, given `I₁`, as the `g` of the Scope bullet below:
    `g(m, ζ) := E[AL_F(u₁) − AL_F(u₂) | I₁]`, is

    ```text
    g(m, ζ) = (κ_F/8) ζ²(1 − m²)² / (1 − ζ²m²)   for |ζm| < 1 ,
    ```

    and `g = 0` for `|m| = 1`. It is largest at `m = 0`, where
    `ĝ := g(0, ζ) = κ_Fζ²/8`. If `κ_F = 0`, then `g = 0` for every `m`; the
    strict statements that follow take `κ_F > 0`. For `ζ ≠ 0` it falls
    strictly as `|m|` grows;
    it is `0` for `ζ = 0` (a blind look) and at `|m| = 1` (the estimate is
    already certain, and no observation moves it); for `|m| < 1` it rises
    with `|ζ|`. Proof: by the gain above, applied under `P(· | I₁)`,
    `g = ½κ_F E[(p₂ − p₁)² | I₁]`,
    which is `(κ_F/8)E[(m₂ − m)² | I₁]` with `m₂ := 2P(χ = 1 | I₂) − 1`
    (`p₁ = p`). By Bayes, for the two values `Y_L = ±1` (the signs taken
    together), `P(Y_L = ±1 | I₁) = (1 ± ζm)/2` and `m₂ = (m ± ζ)/(1 ± ζm)`,
    so `m₂ − m = ±ζ(1 − m²)/(1 ± ζm)` and
    `E[(m₂ − m)² | I₁] = ½ζ²(1 − m²)²[1/(1 + ζm) + 1/(1 − ζm)]
    = ζ²(1 − m²)²/(1 − ζ²m²)`.
    With `x := m²`, `ζ² ≤ 1` and `x < 1`,
    `∂_x g = (κ_F/8)ζ²(1 − x)(ζ²(1 + x) − 2)/(1 − ζ²x)² ≤ 0`, strictly for
    `ζ ≠ 0`, and `∂_{ζ²} g = (κ_F/8)(1 − x)²/(1 − ζ²x)² > 0`. `PROVED` here ·
    level 3 (MM-3 (b); the formula recomputed by machine on 2026-10-30 and
    read by an independent AI context; by exact enumeration again on
    2026-12-13).
  - (b) The threshold. A look costs a certain `c ≥ 0`, known on `I₁`, added
    to the cost and not changing the policy (as `c_o` above and `c` in the
    Scope bullet below). Looking beats acting on `I₁` if and only if
    `g(m, ζ) > c`, that is, if and only if `ĝ > c` and `m² < x_b(ζ, c)`,
    where

    ```text
    x_b(ζ, c) := [2ĝ − cζ² − (4ĝc(1 − ζ²) + c²ζ⁴)^{1/2}] / (2ĝ)
    ```

    (`x_b = 1` for `c = 0`). Write `m_b := x_b^{1/2}`: at `|m| = m_b` looking
    ties with acting on `I₁`. Example: `κ_F = 2`, `ζ = 4/5`, `c = 1/20` give
    `ĝ = 4/25`, `x_b = 11/20`, `m_b ≈ 0.742`. Proof:
    `g − c = f(m²)/(1 − ζ²m²)` with
    `f(x) := ĝ(1 − x)² − c(1 − ζ²x) = ĝx² − (2ĝ − cζ²)x + ĝ − c`,
    convex, with `f(1) = −c(1 − ζ²) ≤ 0`. If `ĝ ≤ c`, then `f(0) ≤ 0` and
    `f ≤ 0` on `[0, 1]`: no look pays. If `ĝ > c`, then `f(0) > 0`, and the
    smaller root of `f` lies in `(0, 1]`: it is `x_b`, the discriminant
    being `4ĝc(1 − ζ²) + c²ζ⁴`; and `f > 0` below it. `PROVED` here · level 3
    (MM-3 (c); the threshold recomputed by machine on 2026-10-30 and read by
    an independent AI context; the example exactly on 2026-12-13).

  The reliability and the cost of a look are numbers of the declared model;
  nothing here says that any person, organism or system looks, or what a
  look costs. `DECLARED`.

- Addition of v2.4, a detector over time (from the research notes
  `notas/reflexiones/modo-manual-como-modo-meta.md`, MM-4 (d), and
  `notas/reflexiones/conexiones-de-lo-declarado.md`, CX-1, whose IDs are
  cited; adjudicated result by result on 2026-12-13). The mode `χ` is fixed
  (`ν = 0`) with `P(χ = 1) = p₀ ∈ (0, 1)` in place of `(½, ½)`, so that `p₀`
  is the true law and the estimate `p₀` is calibrated. A free channel,
  watched at no cost, `dY_d = ½ϱ_d^{1/2}χ dt + dW_d` with `Y_d(0) = 0`, has
  its own signal per unit time `ϱ_d > 0` and a Brownian motion `W_d`
  independent of `χ` (a channel with known levels `y₋ < y₊` and noise `σ_o`
  is this one for `(Y − ½(y₊ + y₋)t)/σ_o`, with `ϱ_d = (y₊ − y₋)²/σ_o²`).
  Put `ℱ^d_t := σ(Y_d(r) : r ≤ t)`, `Λ₀ := ln(p₀/(1 − p₀))` and
  `Λ_t := Λ₀ + ϱ_d^{1/2}Y_d(t)`; a level `Λ* < Λ₀`, with `d := Λ₀ − Λ*`; the
  alarm time `τ_Λ := inf{t ≥ 0 : Λ_t ≤ Λ*}`; and, for a declared horizon
  `T ∈ (0, ∞]`, the alarm `{τ_Λ ≤ T}`. The policy reads `Λ` only at the
  alarm; in (d), `I₁` is `ℱ^d_{τ_Λ ∧ T}` on `{τ_Λ ≤ T}`, the whole history
  up to the alarm, which holds all the policy reads. `DECLARED`.
  - (a) The law. Given `χ = −1`, `Λ_t` has drift `−ϱ_d/2` and variance `ϱ_d`
    per unit time, so `q := Λ₀ − Λ_t` is the process of Model 4.5's
    Threshold by accumulation with `v = ϱ_d/2`, `ε = ϱ_d/2` and
    `q_th = d`, and `τ_Λ` is its `τ_D`. By (a) of that bullet, `τ_Λ < ∞`
    almost surely, with the inverse Gaussian law of mean `2d/ϱ_d`, variance
    `8d/ϱ_d²` and shape `d²/ϱ_d`, and

    ```text
    P(τ_Λ ≤ T | χ = −1) = IG(ϱ_dT; d) ,
    IG(x; d) := Φ_N((x/2 − d)/x^{1/2}) + e^{d} Φ_N(−(x/2 + d)/x^{1/2}) ,
    ```

    with `Φ_N` the standard normal cdf and `IG(∞; d) := 1`. So the
    probability of an alarm by `T` depends on `(ϱ_d, T, d)` only through
    `(ϱ_dT, d)`. `STANDARD_FACT` (UA-1: the law; Chhikara–Folks 1989,
    ch. 2–3) · level 3; the cdf, the mean, the variance and the
    identification `v = ε = ϱ_d/2`, `q_th = d`, recomputed by machine on
    2026-12-13 (level 2).
  - (b) The false alarm. For every `T ∈ (0, ∞]`,
    `P(τ_Λ ≤ T | χ = 1) = e^{−d} IG(ϱ_dT; d)`. In particular, for `T = ∞`
    the alarm is false with probability `e^{−d}`, and the delay of an alarm,
    when it comes, has the same law under both modes: mean `2d/ϱ_d` and
    variance `8d/ϱ_d²`. Proof: over any partition, the ratio of the Gaussian
    densities of the increments of `Y_d` under the drifts `±½ϱ_d^{1/2}` is
    `exp(ϱ_d^{1/2}Y_d(t)) = e^{Λ_t − Λ₀}`; so `Λ_t` is the log-odds of
    `P(χ = 1 | ℱ^d_t)` (posterior odds are prior odds times this ratio), and
    `e^{Λ_t − Λ₀}` is the density of the law of `Y_d` given `χ = 1` with
    respect to its law given `χ = −1` on `ℱ^d_t`, a martingale under the
    latter. For finite `T`, the event `{τ_Λ ≤ T}` is in `ℱ^d_{τ_Λ ∧ T}`, and
    `Λ_{τ_Λ} = Λ*` by continuity of paths, so by optional sampling
    `P(τ_Λ ≤ T | χ = 1) = E[e^{Λ* − Λ₀} 1_{τ_Λ ≤ T} | χ = −1]
    = e^{−d} P(τ_Λ ≤ T | χ = −1)`. Letting `T → ∞` gives `T = ∞`, and
    differentiating in `T` gives the same law of the delay. `PROVED` here
    · level 3 for the probability `e^{−d}` and the delay under `χ = −1` at
    `T = ∞` (MM-4 (d); the proof written here is not the one read); level 2
    for finite `T` and for the delay under `χ = 1` (CX-1 (ii), (v), (vi);
    recomputed by machine on 2026-12-13).
  - (c) The alarm and its precision. With `p* := e^{Λ*}/(1 + e^{Λ*})`,

    ```text
    P(τ_Λ ≤ T) = ((1 − p₀) + p₀e^{−d}) IG(ϱ_dT; d) ,
    P(χ = 1 | τ_Λ ≤ T) = p*   for every T and ϱ_d .
    ```

    When the alarm comes, the calibrated estimate is exactly the level
    `Λ*`; it does not depend on `T` or on the signal. Proof: total
    probability and Bayes from (a) and (b):
    `p₀e^{−d}/(p₀e^{−d} + 1 − p₀) = e^{Λ₀ − d}/(1 + e^{Λ₀ − d})`. `PROVED`
    here · level 3 for `T = ∞` (MM-4 (d)), level 2 for finite `T` (CX-1
    (iii), (iv); recomputed by machine on 2026-12-13, with a Monte Carlo on
    the channel at real levels, which tests the Bayesian step).
  - (d) What an alarm calls for. At the alarm `m = 2p* − 1 = tanh(Λ*/2)`.
    Take a look `(ζ, c)` with `ĝ > c > 0` as in the previous bullet, and
    `Λ_b := ln((1 + m_b)/(1 − m_b))`. Looking at the alarm beats acting on
    it if and only if `|Λ*| < Λ_b`, and ties at `|Λ*| = Λ_b`; that is, if
    and only if `d_b < d < Λ₀ + Λ_b`, with `d_b := Λ₀ − Λ_b` and `d > 0`.
    A level `Λ* = Λ_b` below `Λ₀` exists if and only if `Λ₀ > Λ_b`. Proof:
    `p* = (1 + tanh(Λ*/2))/2`, and `g` depends on `|m|` and falls with it,
    with `g = c` at `|m| = m_b` (the previous bullet). By (b), on
    `{τ_Λ ≤ T}` the density of the law of `Y_d` given `χ = 1` with respect
    to its law given `χ = −1`, on `ℱ^d_{τ_Λ ∧ T}`, is `e^{Λ* − Λ₀}`, so
    `P(χ = 1 | ℱ^d_{τ_Λ ∧ T}) = p*` almost surely there and `m` is the
    number above, whatever the path. `PROVED` here · level 3 for `T = ∞`
    (MM-4 (d)), level 2 for finite `T` (recomputed by machine on 2026-12-13).
    The model does not fix `Λ*`: every level with `d_b < d < Λ₀ + Λ_b` calls
    for a look, and the level used is declared. `DECLARED`.
  - (e) The range. For a declared horizon `T < ∞` (the deadline) and a
    declared `h ∈ (0, 1)` (the detection required: a miss of `1 − h` is
    tolerated), `IG(·; d)` increases strictly from `0` to `1` and decreases
    strictly with `d`; so `P(τ_Λ ≤ T | χ = −1) ≥ h` if and only if
    `ϱ_dT ≥ IG⁻¹(h; d)`, where `IG⁻¹(h; d)` is the root in `x` of
    `IG(x; d) = h` and increases with `d`. With a channel of known levels
    this is `(y₊ − y₋)T^{1/2} ≥ (IG⁻¹(h; d))^{1/2}σ_o`. For every
    `d ≥ d_b > 0`, and so for every alarm level at which a look pays and
    `d_b > 0`,
    `IG⁻¹(h; d) ≥ IG⁻¹(h; d_b)`: the value at `d_b` is a lower bound of
    what the channel must supply. Proof:
    `IG(x; d)` is the cdf of `ϱ_dτ_Λ`, the time change `t ↦ ϱ_dt` giving
    drift `−½` and variance `1`, with a positive density on `(0, ∞)` and mass
    `1`; by the strong Markov property, the time to a level at distance
    `d₂ > d₁` is the time to the nearer one plus an independent time with a
    positive density on `(0, ∞)`, so `IG(x; d₂) < IG(x; d₁)` for every
    `x > 0`. `PROVED` here · level 2 (CX-1 (vii);
    recomputed by machine on 2026-12-13).
  - (f) The bridge to Model 4.7. The interrupt signal of Ax 11.3 has no
    emitter in Model 4.7; here it is written `S_int` (`S` is the subspace in
    this model) and CT-14's `p_S` is written `p_int`. Declared here:
    `S_int = 1` is the alarm `{τ_Λ ≤ T}`, so that `p_int` is `P(τ_Λ ≤ T)` of
    (c). That a law responds to `S_int` stays the added hypothesis of
    Model 4.7. This is a substitution, not a derivation: CT-14 values the
    running outcome by one number `ν_run`, and
    `EU(allow) = (1 − p_int)ν_run + p_int ν_sh` is the expected utility of
    allowing here (with `ν_sh` a number, as in CT-14) only if
    `E[ν_run 1_{S_int=0}] = (1 − p_int)E[ν_run]`, as
    when `ν_run` does not depend on `χ`. When it does, it fails: with the
    example below, `ϱ_d = 1`, `T = 4`, `ν_sh = 0`, and `ν_run = 1` if `χ = 1`
    and `−1` if `χ = −1`, one has `p_int ≈ 0.335` and `E[ν_run] = 0.9`, so
    CT-14's formula gives `0.598`, while `E[ν_run 1_{S_int=0}] ≈ 0.651`.
    `DECLARED` (the bridge); the failure `PROVED` here · level 2 (an identity
    and one example, recomputed by machine on 2026-12-13).
  - Example. `p₀ = 0.95`, so `Λ₀ = ln 19 ≈ 2.944`; the look of the previous
    bullet, `κ_F = 2`, `ζ = 4/5`, `c = 1/20`, with `m_b ≈ 0.742` and
    `Λ_b ≈ 1.908`; the frontier level `Λ* = Λ_b`, taken only to have
    numbers, so `d_b ≈ 1.036`. With `ϱ_d = 1`:
    the alarm is false with probability `e^{−d_b} ≈ 0.355` (`T = ∞`),
    `P(χ = 1 | alarm) = p* = (1 + m_b)/2 ≈ 0.871`, the delay has mean
    `2d_b ≈ 2.07`, and for `T = 2` the alarm comes with probability `0.701`
    if `χ = −1` and `0.249` if `χ = 1`. For `h = 0.95`,
    `IG⁻¹(0.95; d_b) ≈ 7.295`: at `T = 4` the channel needs `ϱ_d ≥ 1.824`,
    that is `(y₊ − y₋)T^{1/2} ≥ 2.701σ_o`. For `c = 1/100` instead,
    `m_b ≈ 0.910 > 0.9`: the level `Λ_b` is above `Λ₀` (`d_b < 0`), so
    looking already pays at the start, with no alarm needed.

  `ϱ_d`, `T`, `Λ*`, `h`, `ζ` and `c` carry no unit, and no time scale is
  declared for `t` (U-01; Definition 1.2, UNITS). The detector is a number-
  and-law of the declared model; nothing here says that any person, organism
  or system has such a detector, a level or a signal, or which. `DECLARED`.
- Scope: the finer information adds no action. Acquiring and using it has
  its own declared cost, so the gross gains above are not net gains. With
  `B` constant (with or without a fixed subspace or a menu), a known
  `I₁`-measurable cost `c ≥ 0` of observing, decided on `I₁`, the same
  channel and no other effect, the option to observe is worth `E[(g − c)⁺]`
  over never observing, where `g := E[φ(u₂) | I₁] − φ(u₁) ≥ 0` (conditional
  Jensen, `φ` being convex; `φ` is the menu's, a fixed `S` being the
  one-entry menu with `γ = 0`, so `φ(v) = ½|P_S v|²_Z` and
  `g = ½E[|P_S D|²_Z | I₁]`; with no restriction, `φ(v) = ½|v|²_Z` and
  `g = ½E[|D|²_Z | I₁]`): it is
  never negative, since not observing stays available (CCI-10). `PROVED`
  here · level 2 (finite worlds against both choices, by machine on
  2026-10-13; the conditioning step and conditional Jensen at level 3). If
  observing changes the state, the costs or the horizon, the whole problem is solved again.
  Outside this model: uncalibrated estimates; a `G_reg` that is random or
  state-dependent; a `B` that is state-dependent, or random beyond the
  variant above; a subspace chosen on the information other than from a
  declared menu; a channel that depends on the action.
  `notas/informacion-y-margen-de-decision.md` (§4) gives a miscalibrated case
  that does worse than the coarser information. `DECLARED`.

**Research note (VIDA, adjudicated 2026-10-05).**
`gtpa-v2/notas/asociacion-potencial-y-vida.md` (in Spanish; adjudication
record `handoffs/integration/2026-10-05-vida-adjudicacion.md`) collects
results on declared models: capacity and cost bounds for an association
under a declared effort metric; budget limits in the form of Model 4.10;
maintenance thresholds, convergence and route-breaking comparators for
declared networks of production channels on the base; paid formation and
competition for a shared resource; a seed-threshold model; noise instances
on the base; a learning toy; and declared jump-chain comparators, outside
the base motion, with a scale bridge. Each holds only for its declared
model and hypotheses and carries its status and check level in the note;
none is a statement of this text or a ledger claim, and none is a claim
about life, organisms, firms or physics.

## 5. What GTPA v2 no longer says

Of the 21 theorem and corollary statements of v1.2, one holds, under
hypotheses v1.2 does not state and with the factor `½` (Thm E.1, D-10); each
of the other twenty fails or is ill-posed as written, and its repair, where
there is one, is stated above. Each item points to its verdict in the annex.

- That `E[J]` always decreases (EG-03.0, Thm 1.1 half).
- A clock, a temperature or a mass in the theory, and a noise relation with an
  unnamed coefficient `Γ` (EG-02.3, FDT–Γ, EG-02.5, EG-02.4, T6; EG-09.1 and
  EG-09.2 settled by convention).
- One "master equation" that is both first order and `(q,p)` (EG-02.h,
  EG-02.7).
- Thm 4.1 as a theorem, and `D_met` as the cost of holding a state (EG-03.6).
- The lens correction in the `p_est` equation, its name "Itô–Stratonovich
  correction", and non-invariance as its signature (EG-03.7, EG-02.2,
  EG-10.b2).
- Thm 7.1's formula, which gives `−u*`, and a singular `Z` when `B` loses rank
  (EG-02.1, EG-03.8).
- A coasting phase as the optimum of a quadratic effort (EG-03.9); an impedance
  that drops to zero at resonance, and `Frequency(M_model) = Frequency(M_base)`
  (EG-04.1, EG-04.2); recovery "Regime B only" and its biology example
  (EG-07.b-src).
- Thm 5.1's "if and only if" and Cor 5.1 for every barrier (EG-03.1).
- `Error_Tensor`, App E's Step 3 from Step 2, "steepest descent" and
  unconditional smoothing (EG-02.6, EG-10.a3, EG-10.a2).
- A curl created by dissipation (EG-03.10); `Cost_Collective ~ |sum_i v_i|²`
  (EG-03.0, Thm 9.1 half); a collective that "shatters instantly" (EG-03.11); a
  "survival probability" of coherence (EG-03.2); self-similarity of agent and
  collective (EG-08.a).
- That every Class A agent collapses, and "maximizing" `S_total` (EG-03.3);
  that Class B implies stability and corrigibility (EG-03.4); that indifference
  is necessary (EG-03.5).
- An epistemic-yield principle derived from Ax 3.2 and Ax 4.2 (EG-10.c2); the
  "work only" ceiling for stochastic efficacy (EG-09.5).
- Agency defined by `P_cat > 0` (Ax 3.1, annex §3); the boundary as a maximum
  of an information gradient (D-02); opacity as a law from thermodynamics or
  the halting problem (D-03); survival as proof of truth (D-04); the cubic law
  and the resolution capacity (D-05, D-06, D-07); the cost of prediction
  (D-08); the horizon formula as a theorem (D-09); the warm-up as "slow motion"
  (D-01).
- Physics, dropped: particles, mass, energy, heat, temperature, friction,
  force, momentum, impedance and resonance as physical objects; the generator
  of Ax 1.1 (the field space of Ax 1.3 is settled by the convention row
  EG-09.1, EG-09.2); noise that conserves spin or charge
  (Ax 1.4); the physicality of information and `β = k_B·T·ln 2` (Ax 4.1,
  Def 4.1); the topological vacuum (Ax 11.2) (annex §3).

Left open: the semigroup lane (Open 1.3); a closure criterion on the
continuous base (Open 3.6); hypothesis (K) for concrete coefficients, the
continuity in `η` of a mobility lift and the convergence of both arms
(B-10, B-11; Block B §5); the full basins of Model 4.7 (Block C theorems §5);
uniqueness of the invariant law and convergence to it (UFD §8). Outside the
core: EG-06.b and EG-07.c are answered in Part H (§H.5 below,
adopted 2026-10-05). Outside this edition: EG-04.3 stays a viability note;
EG-10.a1 and EG-10.c1 have no GTPA object (`UNMAPPED_TO_GTPA`); EG-05.c
(hysteresis) stays a lab HOLD.

## Part H. The human sector

```text
part      = Part H of GTPA v2.4, the human sector, as GTPA v2.1
            published it: drafted 2026-10-05, Result H.14 added
            2026-10-06; the UTHA v1.0 pin (H.0.1) and the answers to
            EG-06.b and EG-07.c (§H.5) adopted by the theory lead on
            2026-10-05. In v2.2 two rows of Σ_H and annex row H-48 point
            to the bullets added to Model 4.6, and Definition H.1 names it
            Part H of GTPA (added in v2.1); in v2.2.1 Result H.4's row on
            Model 4.5 adds its noisy case and the effort bound of its
            declared well (two citations, AB-5 (b), (d)), and annex row
            H-26 its noisy case. In v2.3 it gains a sentence in Model H.9
            (ML-7 (b)), a paragraph after Result H.7 (FA-3) and one after
            Result H.11 (the third rule); Result H.4 gains a row for
            Definition 2.10 and Result 2.11, and its rows on Result 2.7
            and Model 4.5 cite the core's level 1; the policy row of Σ_H
            and Model H.5 name the myopic rule; §H.0 and the instances
            given for Conjecture H.13 and in Result H.14 write Model
            4.7's `k` as `βτ_m/λ_effort`, the same number; after Σ_H the
            count of `OPEN` rows is corrected from four to five. No result
            changed in its hypotheses, conclusion or level; Result H.4's
            rows cite the core's level 1 without restating. In v2.4 it
            gains, after Result H.7 (after the paragraph "A brake or a low
            authority"), a named paragraph, "A brake that is too long"
            (CX-3 and CX-4), which is not a numbered statement; one
            sentence of §H.0 is reworded to hold the family CX-, and the
            Notation and the Sources read gain their entries; no result
            changed in its hypotheses, conclusion or level
source    = UTHA v1.0, the public edition pinned in H.0.1; every UTHA
            locator here is a page of that PDF
base      = the core above (§0–§5), its proofs (B-, CT-, CO-) and the
            errata annex; results of the author's adjudicated research
            notes (revisable, not part of this text) are cited by their
            IDs (MEM-, ACT-, CONS-, LA-, AB- of the note behind Model 4.5,
            ML- of the note behind Model 4.10's Reserve and inflow and
            Feedback inflow, FA- of the note behind the paragraph
            after Result H.7, and CX- of the note behind the paragraph
            that follows it)
scope     = definitions, declared models and results with proofs for one
            class of declared models, the human sector; nothing about any
            actual person; the empirical evidence for reading any person
            this way is zero
claims    = NONE. Nothing here is a ledger claim; admitted C-IDs are cited
            read only; GTPA-C0126 stays HOLD with zero evidence
ceiling   = FORMAL_LOCAL_CONDITIONAL / NONPROBATIVE
checks    = levels as in §0.2 and §H.0; what was recomputed and read is
            in the header ("How it was checked"); no Lean check of Part
            H's own results and no cross-provider check for Part H;
            the v2.4 paragraph passed four gates (own text, an independent
            read of the delta, a notation pass, an adjudication result by
            result: 14 of 14 admitted on 2026-12-13, none raised or
            lowered), its results at level 2, the independence of the
            alarm from the brake DECLARED
physics   = CLOSED     MATH<->GTPA = UNBOUND
producer  = Claude (Anthropic), workflow writing agent, from a mapper's
            inventory of the 68 statements of UTHA v1.0; Result H.14 by a
            Claude workflow producer for the theory lead; the v2.3
            additions by Claude workflow agents for the theory lead,
            and the v2.4 paragraph by Claude workflow agents for the
            theory lead
```

Part H says what GTPA v2 can state, under written hypotheses, about the
declared models that UTHA called the human agent. It adds no axiom to the
core. The human sector is a class of declared GTPA models with stated mapping
assumptions (Definitions H.1, H.2) and a first sector signature that is
written out but not admitted (Definition H.3). Three results on GTPA v2's
Class A model, Model 4.7, and two of its plasticity laws (Results H.6–H.8),
and one explicit computation (Result H.11), frame the clash between GTPA
v1.2 and UTHA over Class A, which enters as two rival conjectures on one
declared model (§H.4). Result H.14 decides it in that model: at every
switching rate, some plastic law beats the best fixed constitution, so
v1.2's side (Conjecture H.12) is false there and UTHA's (Conjecture H.13,
with its regime form H.13⁺) holds; how much plasticity gains, and which
law is best, stay open. The two questions that GTPA
v2.0 left for Part H, EG-06.b and EG-07.c, are answered in §H.5. Most of UTHA
does not enter: its physics is closed, its claims about people have no
evidence, and several of its statements are ill-posed as written. Annex H-A
gives each of its 68 statements a disposition.

### H.0 Reading rules, notation and the source

GTPA v2 §0.2 applies unchanged. Every statement carries one status
(`DECLARED`, `PROVED`, `STANDARD_FACT`, `OPEN`; a Conjecture is a statement
entered as one of two rivals; it is `OPEN` until a result decides it, and
then keeps its number and names that result) and every result a check level:
(1) Lean; (2) decisive calculation recomputed by machine; (3) read by an
independent AI context, and, by GTPA v2's convention, a cited textbook fact;
(4) written only. Part H numbers its statements in one sequence (Definition
H.1, Result H.4, Model H.5, ...). H-nn is a row of Annex H-A. The IDs of
GTPA v2 (Definition 2.1, Model 4.7, ...), of its block files (U-, B-, CT-,
CO-, D-) and of the notes (MEM-, ACT-, CONS-, LA-, AB- of the note behind
Model 4.5, ML- of the note behind Model 4.10's Reserve and inflow and Feedback
inflow, FA- of the note behind the paragraph after Result H.7, and CX- of the
note behind the paragraph "A brake that is too long" that follows it) are as
there. A UTHA locator (UTHA §x, p.N) says where a statement comes from; it is
never support.

Notation. GTPA v2 §0.3 is used unchanged, with CT-12's local symbols for
Model 4.7: the territory state `x ∈ R`, the lens gain `s > 0`
(`Π_s(x) = sx`), the constitution weight `θ > 0`, the authority `r := sθ`,
`E_model := ½θ²s²x² = ½r²x²`, `E_base := ½x²` and `k := βτ_m/λ_effort`, with
Model 4.7's time `τ_m` equal to one time unit, so `k = β/λ_effort` as a number
(GTPA v2.3, Definition 2.10). Part H adds local symbols: the plasticity rates
`γ_s, γ_θ ≥ 0` (CT-12's `γ` is the case `γ_s = γ_θ`), the territory's noise
amplitude `σ > 0`, the time change
`τ(t) := ∫_0^t x²`; in Model H.10, the switching rate `ν`, the mode rates
`a₋ < a₊`, the closed-loop rates `ρ± := kr² − a±`, the long-run cost `𝒥` and
the class `𝒜` of plasticity laws; in Definition H.3, the time-unit factor
`c > 0` and the recoding scale `ℓ > 0`; in the exploration of §H.4, the set
point `m_*`; in Result H.14, the action gain `g := kr²` (not the lift
direction `g` of Definition 2.1), a best fixed gain `g*` (a minimizer of
`𝒥_B`; unique at the instances of its (c)) and
`ρ±* := g* − a±`, the coefficients `P±` of its value function and
`f± := λ_effort g* − P±`, the filter rate `κ > 0` and its state `z ≥ 0`
(Model H.10's `z`, with `p = 1`), a profile `φ ≥ 0`, its size `α > 0` and
cap `z̄ > 0`, the expectation `E_*` under the stationary law of the loop
with the fixed gain `g*`, the first-order coefficient `D_φ` (`D_z` for
`φ(z) = z`), the fixed loop `(x°, z°)` run on the same noise and
`ξ := x − x°`, a positive eigenvector `ω = (ω₊, ω₋)` (Perron–Frobenius),
and `S₁`, `S₂` and the other quantities named in its proof.
In the paragraph "A brake that is too long": the slice `𝒞`, the
geometric-mean rate `γ̄` and its bound `γ̄_crit`, the critical authority
`r_crit`, the recovery set `ℛ` and its function `ϖ`, the roots `r_±`,
`r_rec`, `r_cut`, the values `r_T` and `ϖ_T` at the release, the safe length
`T_rec`, the time `t_crit`, the law `Ξ` of the alarm time, the harm level
`p_harm` with `t_{p_harm}` and `T_{p_harm}`; `τ_brake` and `τ*` are those of
Result H.7, `c` and `ℓ` those of Definition H.3, and `d`, `d_b`, `ϱ_d`, `p₀`, `IG` and `τ_Λ` those of Model 4.11, Detector.
`Σ_H` is the name of the
sector's signature (Definition H.3), not a matrix: GTPA v2's `Σ` stays the
noise matrix, and `λ` without a subscript is not used.

**H.0.1 The source pin.** UTHA v1.0: Zenodo record 17994554, DOI
10.5281/zenodo.17994554 (concept 10.5281/zenodo.17994553), version "1.0",
published 2025-12-20, creator Valdepenas, C.; one file, `UTHA.pdf`, 367,594
bytes, md5 `54acaa6fa7219a9c784260703b82a627` (as the record states), SHA-256
`476828bb1839870b6545bd6ac8130e458c1ba9ec6729fc645f56d6e3ef7b122e`, 74 pages,
cover dated 18 November 2025. The record's metadata and file were read on
2026-10-05 into a scratch folder, not into the repository. Research's lineage
copy `legacy/UTHA.md` (blob `bafda475` at `380f5c4`) is the same text. A
word-level comparison with the PDF's text gives a similarity ratio of 0.9965.
The differences are the copy's section labels (COVER, QUOTE, ABSTRACT, INDEX,
CAP 1–14, APPENDIX A), the author's website address and words split inside
the PDF's tables. This settles the edition question that the architecture
record left open (its L28 and L347). Two oddities of the text remain: its body
calls itself "UTHA v2.0" ten times while the record is version 1.0, and the
"Appendix D" its abstract cites (§1, p.3) is GTPA v1.2's App D, not a UTHA
appendix. This edition is the immutable source for every UTHA quote in
Part H, in the Modelo del Reino and in FORMACION (EG-07.c, §H.5): adopted
by the theory lead on 2026-10-05 (architecture record, S5).

### H.1 Name and scope

**Definition H.1 (Part H, the human sector).** `DECLARED`. Part H of GTPA
(added in v2.1), short name GTPA-H, is the class of declared GTPA v2 models
(Definition 2.1 and §4) that are offered as readings of a human agent under
the mapping assumptions of Definition H.2, together with the results proved
for them. It is proposed as a candidate sector of the one GTPA, a typed
specialization in the sense of GTPA-C0111 (ledger, ADMITTED DEF); it is not a
valid or admitted sector while rows of Σ_H are `OPEN` (Definition H.3). It
adds no axiom to the core and
inherits only what GTPA v2 states for every agent. By itself it gives no
applicability to any person (C0111: "no sector specialization creates a new
GTPA or real-system applicability by itself"). UTHA's subtitle, "The
Anthropomorphic Instance (Class A)", and its architecture "TECD (Law) -> GTPA
(Geometry) -> UTHA (Instance)" (p.7) are not carried: the base is the UFD
nucleus (GTPA v2 §1), and TECD is not used.

This answers the three open items of
`handoffs/gtpa-lab/2026-08-02-utha-reabsorption-proposal.md` (ROADMAP 16),
as adopted with the v2.1 release:
(1) UTHA's content enters as a chapter: Part H of GTPA v2.1, by re-derivation
statement by statement (Annex H-A), not by renaming. (2) The name is
"Part H, the human sector" (GTPA-H). "GTPA Class A" is not used, because a
class is a property of a declared model (Def D.1), not of the sector: the
class is declared per model, and UTHA and v1.2 read a person as Class A
(Definition H.2, M4).
(3) Lineage marking: `legacy/UTHA.md` and the public UTHA v1.0 are
LINEAGE_ONLY. Reino texts that use UTHA keep the tag `[LINAJE: UTHA §…]`
(Annex H-A lists the moves, executed in the Reino on 2026-10-06).

**Definition H.2 (Mapping assumptions of the human sector).** `DECLARED`.
Each assumption is a reversible choice of the reading; none has been tested.

- M1 (state). A person is read through a declared finite state `x ∈ R^n`
  (Model 4.7: one coordinate). Which features of the person the coordinates
  stand for is not declared here.
- M2 (lens). The person's perception of that state is a declared lens `Π`
  (Model 4.7: `Π_s(x) = sx`).
- M3 (constitution). What the person weighs as error is a declared weight on
  the perceived error (Model 4.7: `θ`).
- M4 (class). The class is declared per model. UTHA and v1.2 read the person
  as Class A: the constitution moves (Def D.1, `μ_Θ > 0`). This is UTHA's
  thesis and v1.2's "Biological Analogy" (App D.2, p.75: "Class A agents
  model humans and animals"). It is an assumption of the reading, not a
  finding. Part H keeps Class B only as the excluded case, the comparison
  arm (Model H.5 (ii), Model H.10).
- M5 (action and cost). The person acts through a declared coupling `B` with
  the effort metric `λ_effort|u|²` (Definition 2.4). "Metabolic", "ATP" and
  "energy" are names of declared costs (Definition 2.9), not physics.
- M6 (time and noise). A time unit is a declared mobility scale (U-13 (c)).
  Noise is a declared amplitude `σ` or schedule `ε_cog(t)`, not a
  temperature (Definition 1.5).
- M7 (territory). The person's surroundings are a declared territory
  (Model 4.7: `ẋ = ax + u`). "Chaos" and "shock" are declared properties of
  that territory (Model H.10), not observations. Model H.10 is stationary
  and ergodic for every `ν > 0`; UTHA's non-ergodic territory is not
  modelled here and would need a separate declared non-stationary model.

The evidence for M1–M7 as a description of any person is zero. The lab's
census leaves human identity UNRESOLVED and states its burden: "Define
population, state, observables, dynamics, outcomes, boundary and a
non-reduction witness before asking whether identity is a domain"
(GTPA-CENSUS-HUMAN-IDENTITY). GTPA-C0126 stays HOLD with zero evidence.
Nothing in Part H says that a person, a group, a brain or a body satisfies
a model. A model result here is never a fact about people, minds, biology or
physics.

### H.2 A first sector signature Σ_H

**Definition H.3 (Σ_H).** `DECLARED`, with the status of each row. GTPA-C0111
types a sector by its signature (boundary, scale, referent, observation,
coupling, constraints, topology) and requires each sector to transport
state/domain, dynamics, model/error signal, policy/action/ablation, D_E/Γ,
equivalences and falsifiers. The lab's generator view GTPA-ZO-12 also
requires outcomes, a core bridge, an independent explanandum, non-reduction
under the declared equivalences and a discriminating falsifier. Here the
outcomes are the D_E/Γ row, the core bridge is Definition H.1 (every model of
Part H is a GTPA v2 model), and the falsifier is in the last declared row.
GTPA v2 names C0111's signature in words (§0.3). Σ_H fills it in the table
form of Definition 1.2.

| Obligation | Filled by, in the human sector | Status · level |
|---|---|---|
| boundary | per model: the agent's coordinates (lens gain `s`, constitution `θ`, any declared model state) and the world's (territory `x`), as in Model 4.10 Boundary; a person's boundary is not declared | `DECLARED` per model; person: `OPEN` |
| scale | one agent; collectives only through Model 4.6, which states no self-similarity law: a joint landscape (CO-10, CO-11), a common order, composed self-models and two locked phases, each under its exact conditions | `DECLARED` |
| referent | the human agent under Definition H.2; no population, unit or identity measure is declared (GTPA-CENSUS-HUMAN-IDENTITY) | `OPEN` |
| observation | inside a model, the lens `Π` (Definition 2.1); there is no measurement channel from a model to a person | `DECLARED`; channel to a person: `OPEN` |
| coupling | the action coupling `B` and the effort metric `λ_effort\|u\|²` (Definitions 2.1, 2.4); declared costs (Definition 2.9); between two agents of one declared model, a term of their joint landscape (CO-10; Model 4.6, two phases) | `DECLARED` |
| constraints | (H) and the noise of the base; the base's coefficients do not depend on time (C6), so a moving territory is a declared model (Model H.10); declared budgets (Model 4.10, Model H.9); no physical constant, temperature or metabolic law | `DECLARED` |
| topology | `R^n` (C1); no manifold singularity, horizon or vortex topology is carried (H-26, H-42); Model 4.9's flow acts only on a declared model manifold | `DECLARED` |
| state/domain | Model H.5: `x ∈ R`, `(s, θ) ∈ (0, ∞)²` | `DECLARED` |
| dynamics | Model H.5 (Model 4.7 with a moving territory, noise, a brake and a raising law) and Model H.10 | `DECLARED`; Results H.6–H.8, H.11, H.14 `PROVED` · 2 |
| model/error signal | `E_model` (the perceived error) and `E_base` (the territory's error) | `DECLARED` |
| policy/action/ablation | the myopic rule of Definition 2.10, `u = −kθ²s²x`, in every model of Part H with an action (Models H.5, H.10); it is the control law of Result 2.5 only for the demand of Result 2.11 (a), built from it, and with the demand that gives both the same linear term it takes the gradient step where the control law takes the Newton step (Result 2.11 (b)); the ablation `u ≡ 0` recovers the base exactly (Definition 2.1; Result 3.2 (a)); the brake of Model H.5 is that ablation on an interval | `DECLARED`; `PROVED` in B-10 · 2; Result 2.11 (a), (b) `PROVED` · 2 |
| D_E/Γ | `Γ_T` (Definition 3.1) with an observable of the territory fixed in advance; Part H compares agents by `E_base` and effort, never by `E_model` alone (the reading note after Result 2.5) | `DECLARED` |
| equivalences and falsifiers | equivalences: a change of time unit, which maps `(a, k, γ_s, γ_θ)` to `(a, k, γ_s, γ_θ)/c` (and Model 4.7's time `τ_m` to `cτ_m`, as a change that keeps the running cost up to a constant factor does, Model 4.7), and a linear recoding `x' = ℓx`, `s' = s/ℓ`, which maps `(k, γ_s, γ_θ)` to `(kℓ², γ_s/ℓ², γ_θ)`; both keep `kr²/a` and `E_model`, so the verdicts of Results H.6–H.8 do not change. Falsifiers: a verdict that changes under an allowed equivalence (C0111); inside the models, one witness decides the clash of Conjectures H.12 and H.13, and Result H.14 gives it (H.12 false, H.13 holds) | `DECLARED`; the two maps `PROVED` here · 2 |
| independent explanandum | none yet: every result of Part H is a core result on a declared model, read under Definition H.2 (GTPA-ZO-12) | `OPEN` |
| non-reduction | none shown: without a witness of non-reduction (Result H.14 decides the clash, but it is a core result on a declared model), Part H is the core plus a reading (GTPA-ZO-12) | `OPEN` |

Σ_H is written out, so the sector has a type. It is not admitted. Five rows
are `OPEN` (a person's boundary, referent, the observation channel to a
person, independent explanandum, non-reduction), and the empirical bridge that
C0111 requires before any real application is absent (C0126). Part H can fail
in three named ways. (1) As a specialization: a verdict of Results H.6–H.8
changes under an allowed equivalence. (2) As a sector: no independent explanandum is
found, so Part H reduces to the core plus a reading. GTPA-ZO-12 then says
there is no human sector, only human readings, and every result of Part H
stays, as a worked model of the core. (3) As an application: a reading of a
person under Definition H.2 fails its first empirical test. Such a test is
outside this text.

### H.3 Statements

**Result H.4 (What Part H takes from GTPA v2 and the notes).** The statements
below hold for their declared models and are cited, not restated. Each
replaces a UTHA kernel named in Annex H-A. The notes' readings about persons
stay separate in the notes and are not part of Part H.

| Statement | What it gives, inside its model | Status · level |
|---|---|---|
| Definition 2.1, Result 3.2 (a) | at `η = 0` the base is recovered exactly: UTHA's Mode I with `u = 0`, and the brake of Model H.5, are this ablation | `DECLARED`; `PROVED` in B-10 · 2 |
| Definition 2.4, Results 2.5, 2.6 | the control law `u* = Z⁻¹BᵀG_regF_req`, with `Z ⪰ λ_effort I` never singular; the SVD computes `Z⁻¹` (UTHA §6.1.1, §6.2.1, Mode II) | `PROVED` in CO-01, CT-05 · 2 |
| Definition 2.10, Result 2.11 | the myopic rule, the action of the models below, is the control law only for a demand built from it; with the demand that gives both rules the same linear term, it takes the gradient step where the control law takes the Newton step, and with `G_reg = βτ_m` (`= β` with `τ_m` one unit) CT-12 and CT-13 hold for the control law with `k/(1 + k)` | `DECLARED`; `PROVED` in GTPA v2, Result 2.11 · 2 |
| Result 2.7 | holding a point costs exactly at the points that are not critical points of `J` | `PROVED` in CT-01 · 2; level 1 (Lean, since GTPA v2.3) |
| Model 4.4 | a move with zero rate at both ends: no interval of zero action under quadratic effort; push, zero, reverse under an L1 cost with a cap (UTHA §6.1.2's "pause") | `PROVED` in CT-06, CT-07 · 2 |
| Model 4.5 | added potentials (identity, social) are declared; a gradient field has no curl; without noise, leaving a well needs added control (CT-08 (b); on the declared well of Model 4.5, at effort at least `4λ_effort ΔJ`, AB-5 (d)); with noise, the first-order base leaves the declared well of Model 4.5 without control, with `ε ln E[τ_D] → ΔJ` as `ε → 0` | `PROVED` in CT-08 · 2; Poincaré lemma `STANDARD_FACT` · 3; AB-5 (d) `PROVED` in the note · 2, its bound for `C¹` paths · 1 (Lean, since GTPA v2.3); AB-5 (b) `PROVED` in the note · 3 |
| Model 4.6 | full coherence reaches one ray and has a blind spot; the maximizers of Eff·Res lie below full coherence under a sufficient condition (UTHA §13.5) | `PROVED` in CT-09–CT-11, CO-10, CO-11 · 2 |
| Model 4.7 | Class A: collapse from one open set of starts, recovery from another; Class B: coupling, not stability or corrigibility | `PROVED` in CT-12, CT-13 · 2 |
| Model 4.9 | the optional Ricci flow of a model metric; it can end in finite time (UTHA §9.3, §10.1.2) | `PROVED` in CO-03–CO-06 · 2; CO-02 (c) `STANDARD_FACT` · 3 |
| Model 4.10 | opacity (a lower-dimensional proxy merges states); the exact budget condition; complexity as a declared measure; algorithm costs with no cubic law | `STANDARD_FACT` · 3; `PROVED` in D-04 · 3 and in D-06 · 2 |
| Model 4.11 | the gross value of acting on calibrated information | `PROVED` in GTPA v2, Model 4.11 · 2 (its conditioning step · 3) |
| notes MEM-2–MEM-4 | the exact loss of a final code and of a two-symbol compression (UTHA §4.2.2, §11.1) | `PROVED` · 2 |
| notes MEM-7, MEM-8 | an interface that changes: calibrated history helps; a filter that assumes the wrong temporal law can do worse than the current signal alone; learning between two laws | `DECLARED` + `PROVED` · 2 |
| notes ACT-1–ACT-4 | acting in order to learn one's own interface, with a cost; when not to experiment; a symmetry no adaptive policy breaks | `DECLARED` + `PROVED` · 2 (ACT-3 and ACT-4's recoding · 3) |
| note CONS-08 | a miscalibrated self-model can make the decision worse (UTHA §2.3.2) | `PROVED` · 2 |

**Model H.5 (Class A and Class B, read in the human sector).** Declared
model: Model 4.7 (CT-12, CT-13) with four declared extensions. The action is
Model 4.7's myopic action, the myopic rule of Definition 2.10,
`u = −kθ²s²x = −kr²x`. The minimization that gives
it does not involve the territory's rate, so it stays the same when the rate
varies (recomputed symbolically).

- (i) Territory: `ẋ = a(t)x + u`, with `a(·)` measurable and bounded on
  bounded intervals (Model 4.7: `a` constant); with noise,
  `dx = (a(t)x + u)dt + σ dW`, `W` a standard Brownian motion.
- (ii) Descent law: `ṡ = −γ_s ∂_sE_model = −γ_sθ²sx²`,
  `θ̇ = −γ_θ ∂_θE_model = −γ_θθs²x²`, with `γ_s, γ_θ ≥ 0` not both `0`.
  `γ_s = γ_θ` is Model 4.7's Class A (CT-12). `γ_s = 0` is a mutable
  constitution with an anchored lens: v1.2's subclass A2, whose response to
  the error is "Apathy: Modify Theta to ignore pain" (App D.4, p.76).
  Class B is the excluded case `γ_s = γ_θ = 0` (CT-13), kept as the
  comparison arm.
- (iii) Brake: `u ≡ 0` on a declared interval `[0, T]`, then the myopic
  action again. This is a declared rule: UTHA §6.2.2's "The Control Engine is
  forcibly shut down (`u -> 0`)" (p.37), the action part of v1.2's watchdog
  (Def 10.3, p.57) and the action gate of Model 4.8 (iii). On `[0, T]` the
  action is the ablation `η = 0` of Definition 2.1.
- (iv) Raising law: `s` fixed and `θ̇ = +γθs²x²`, `γ > 0`. This is the
  `θ`-law of (ii) with the opposite sign: the weight on the perceived error
  grows with that error. It is a mutable constitution in the sense of
  Def D.1, but the opposite of v1.2's "Apathy".

"Human" enters only through Definition H.2; the model is the same object as
Model 4.7. `DECLARED`.

**Result H.6 (The descent law only lowers authority).** `PROVED` here ·
level 2; the convergence of a continuous local martingale used in (c) is a
`STANDARD_FACT` · 3. In Model H.5 with the descent law (ii), from
`x_0 ≠ 0`, `s_0, θ_0 > 0`:

- (a) With or without noise, `s` and `θ` stay positive and do not increase.
  So `r(t) ≤ r(0)` and `ṙ = −(γ_θs² + γ_sθ²)rx² ≤ 0`.
- (b) Without noise, for every territory `a(·)`: `|x(t)| ≥ |x^B(t)|` for all
  `t ≥ 0`, where `x^B` is the Class B agent frozen at the same start
  (`r ≡ r(0)`). On no territory, however its rate changes, does this
  plasticity make the territory's error smaller than the frozen agent does.
- (c) With noise (`σ > 0`) and `a(·)` bounded: `τ(t) → ∞` and `r(t) → 0`
  almost surely, from every start. For a constant `a > 0`, it follows that
  from an almost surely finite time on `kr(t)² < a`, which is the condition
  under which CT-12 (b) gives collapse without noise. The recovery of
  CT-12 (c) does not survive noise.

Proof. The coefficients are locally Lipschitz and grow at most linearly in
`x`, so the solution is global. (a) `s(t) = s_0 exp(−γ_s∫_0^t θ²x²)` and
`θ(t) = θ_0 exp(−γ_θ∫_0^t s²x²)`; differentiate `r = sθ`. (b)
`d ln|x|/dt = a(t) − kr(t)² ≥ a(t) − kr(0)² = d ln|x^B|/dt`; integrate. (c)
By Itô's formula, `x_t² = x_0² + ∫_0^t (2(a − kr²)x² + σ²) ds + M_t` with
`M_t := 2σ∫_0^t x dW` and `⟨M⟩_t = 4σ²τ(t)`. On the event `{τ(∞) < ∞}`, `M_t`
converges (a continuous local martingale converges on `{⟨M⟩_∞ < ∞}`:
Revuz–Yor 1999, Ch. IV, Prop. 1.26), and the drift integral is bounded by
`2(sup|a| + kr(0)²)τ(∞)`. So `x_t² ≥ σ²t − C → ∞` there, which contradicts
`τ(∞) < ∞`; hence `τ(t) → ∞` almost surely. The rates of `s` and `θ` are
`x²` times functions of `(s, θ)`, so `(s, θ)(t) = Φ(τ(t))`, where `Φ` solves
`ds/dτ = −γ_sθ²s`, `dθ/dτ = −γ_θs²θ` from `(s_0, θ_0)`. If both had positive
limits `s_∞, θ_∞` along `Φ`, a positive rate, say `γ_θ`, would give
`dθ/dτ ≤ −γ_θs_∞²θ_∞ < 0` for all `τ`, which is impossible for a positive
function. So `r(Φ(τ)) → 0` as `τ → ∞`, and `r(t) → 0` almost surely. ∎

Checks: the descent rates, `ṙ`, the Itô drift of `x²` and the conservation
of `γ_θs² − γ_sθ²` along `Φ` were recomputed symbolically. (b) was recomputed
numerically on a sign-changing territory, and (c) on one noisy path: from
the start of Result H.7's witness with `σ = 0.3`, `r ≈ 0.013` at `t = 20`
and `|x| > 10⁸` by `t ≈ 36`. The paths are illustrations; the proof is the
argument.

**Result H.7 (A brake feeds the drift).** `PROVED` here · level 2. Model H.5
without noise and with `a` constant (Model 4.7's territory), the descent
law (ii) and the brake (iii) on `[0, T]`. The comparison arm is the agent
with no brake from the same start (`x_0 ≠ 0`, `s_0, θ_0 > 0`).

- (a) The brake does not enter the plasticity law. In both arms
  `(s, θ)(t) = Φ(τ(t))`, with the same curve `Φ` of Result H.6. The brake
  changes only how fast the constitution moves along its curve.
- (b) For `0 < t ≤ T`, `|x_brake(t)| > |x(t)|`. Hence
  `τ_brake(t) > τ(t)` and `r_brake(t) < r(t)`; also `θ_brake(t) < θ(t)` if
  `γ_θ > 0`, and `s_brake(t) < s(t)` if `γ_s > 0`.
- (c) If `a > 0`, there is a `T* < ∞` such that for every brake longer than
  `T*`, `kr(T)² < a` at the release and `E_base → ∞` afterwards. With Model
  4.7's rates (`γ_s = γ_θ`), also `E_model → 0` (CT-12 (b) from the state at
  `T`). This holds from every start with `x_0 ≠ 0`, including the recovery
  set of CT-12 (c).
- (d) If `a ≤ 0`, `E_base` does not increase in either arm.
- (e) With the raising law (iv) in place of (ii),
  `ln r(t) = ln r_0 + γs²τ(t)`, and the same comparison gives
  `r_brake(t) > r(t)` on `(0, T]`: the brake speeds up that drift as well.

Witness (level 2, numeric): `a = k = γ_s = γ_θ = 1`, `x_0 = 0.3`,
`s_0 = θ_0 = (2√2)^{1/2}`, a start in the recovery set of CT-12 (c). Without
a brake, `E_base → 0` (below `10⁻¹⁰⁰` at `t = 25`). With `s = θ`,
`r(τ) = r_0/(1 + 2r_0τ)` and `τ_brake(T) = x_0²(e^{2T} − 1)/2`, so
`T* = ½ ln(1 + 2τ*/x_0²)` with `τ* = (r_0 − 1)/(2r_0)`, that is
`T* ≈ 1.051`. A brake of `T = 1.5` leaves `r ≈ 0.483` (`kr² ≈ 0.233 < a`).
After the release, `E_base(12) ≈ 1.0·10⁹` and `E_model(12) ≈ 2.4·10⁻¹⁰`.

Proof. (a) The right sides of `ṡ` and `θ̇` are `x²` times functions of
`(s, θ)`; uniqueness. (b) `d ln|x_brake|/dt = a > a − kr(t)² = d ln|x|/dt`,
because `r > 0` (Result H.6 (a)); integrate from `0`, then use (a) and the
strict decrease along `Φ` of each component with a positive rate. (c)
`τ_brake(T) = x_0²(e^{2aT} − 1)/(2a) → ∞`, and `r(Φ(τ)) → 0` as `τ → ∞`
(proof of Result H.6 (c)). Let `T*` be the first `T` with
`kr_brake(T)² ≤ a`; `r_brake` decreases strictly, so every longer brake ends
with `kr(T)² < a`. After the release `r` does not increase, so
`d ln|x|/dt ≥ a − kr(T)² > 0`. (d) `d ln|x|/dt ≤ a ≤ 0` in both arms. (e) As
(b), with `ṙ = γs²rx²`. ∎

Checks: the closed form of `r(τ)`, the time change (the two arms give the
same `θ` at the same `τ`, to `5·10⁻⁸`), the strict inequalities of (b), the
witness and (e) were recomputed numerically.

**A brake or a low authority** (added in v2.3 from the research note
`notas/reflexiones/forma-de-la-mejor-accion.md`, FA-3, whose ID is cited;
adjudicated result by result on 2026-11-08). In Model H.5 without noise,
with `a > 0` constant and the descent law (ii), compare two arms, each from
its own start `x_0 ≠ 0`, `s_0, θ_0 > 0`, with `r_0 := s_0θ_0`: a brake (iii)
on `[0, T]` in the first, which gives the action `0` there; a low `r_0` in
the second, which gives an action with a small gain, `u = −kr²x` with
`kr(t)² ≤ kr_0²` at all times (Result H.6 (a)). The action alone does not
tell them apart; the release does. After the brake the gain `kr(T)²` comes
back strictly below the first arm's `kr_0²`, because on `[0, T]`
`x = x_0e^{at} ≠ 0`, so `ṙ < 0` (Result H.6 (a)), and strictly below the gain
at `T` without the brake (Result H.7 (b)). The action at the release,
`−kr(T)²x(T)`, can still be larger in size than at the start, because the
brake let `|x|` grow. With a low authority there is nothing to release.
Inside the model the ratio `E_model/E_base = r²` also separates them at the
start: with a low authority it is `r_0²`, small, and it never grows (Result
H.6 (a)); `E_model` alone does not, since each arm has its own `x_0`. How
either would be measured from outside is not in the model. `PROVED` here (from
Results H.6 (a), H.7 (b) and the law (ii)) · level 4 for this step (the
results it uses are at level 2); that the action at the release can be larger,
by the illustration · level 2 (FA-3; recomputed by machine on 2026-10-28).

Illustration: `a = k = 1`, `γ_s = γ_θ = 1`, `s_0 = θ_0 = 1.2^{1/2}` (so
`r_0 = 1.2`) and `x_0 = 0.3`. With a brake of length `1`, the gain goes from
`1.44` at the start to `0.50` at the release (`1.06` at `T = 1` without the
brake, computed on 2026-11-08, not in the note); with a brake of length `½`,
the action at the release has size `0.507`, against `0.432` at the start.
With a low authority, `r_0 = 0.2` and
the same law, the gain never exceeds `0.04`. Brake, authority and gain are
objects of the declared model; nothing here says that any person brakes or
has a low authority, or which. `DECLARED`.

A brake that is too long (added in v2.4 from the research note
`notas/reflexiones/conexiones-de-lo-declarado.md`, CX-3 and CX-4, whose IDs
are cited; adjudicated result by result on 2026-12-13). Model H.5 without
noise, Class A, one coordinate, with constants `a > 0` and `k`,
`γ_s, γ_θ > 0`, the descent law (ii) and the brake (iii) once, of a fixed
length `T`, from a
start `x_0 ≠ 0` on the slice `𝒞 := γ_θs_0² − γ_sθ_0² = 0` (the slice
is preserved by the descent law (ii), and `γ_s = γ_θ` with `s_0 = θ_0` is on
it). Write `γ̄ := (γ_sγ_θ)^{1/2}`, `r_crit := (a/k)^{1/2}` (so `kr² < a` is
`r < r_crit`), and, for `r > 0`,

    ϖ(x, r) := (r − r_crit)²/r − γ̄x²/k ,
    ℛ := {(x, r) : r > r_crit, ϖ(x, r) ≥ 0} .

On the slice `ṙ = −2γ̄r²x²` (by (ii), since `γ_sθ² = γ̄r`). The set `ℛ` is
the exact recovery set on the slice; that of CT-12 (c) with `s_0 = θ_0` lies
inside it (see (b)). "Recovers" means `x(t) → 0`; at the edge of `ℛ` it is
algebraic, not exponential. Everything
below is for this model, with these conditions: no noise, `a > 0`, one
coordinate, `𝒞 = 0`, a single fixed brake, and a start in `ℛ` (where a result
says otherwise it says so). `DECLARED`.

- (a) Two invariants. Along the myopic action, `ϖ` is constant. Along the
  brake, `r − ϖ` is constant. Hence the number `r_rec := r_0 − ϖ_0`, from a
  start `(x_0, r_0)` in `ℛ`, satisfies `r_rec > r_crit`, because
  `r − r_crit − ϖ = (r − r_crit)r_crit/r + γ̄x²/k > 0` for `r > r_crit`.
  Proof: under the action `ẋ = (a − kr²)x`, so `ϖ̇ = ∂_rϖ ṙ + ∂_xϖ ẋ =
  −2γ̄x²(r² − r_crit²) − 2γ̄x²(a − kr²)/k = 0`. Under the brake `ẋ = ax`, so
  `ϖ̇ = −2γ̄x²(r² − r_crit²) − 2γ̄ax²/k = ṙ`. `PROVED` here · level 2
  (CX-3 P1, P2; the two derivatives and the identity recomputed
  symbolically on 2026-12-13).
- (b) Without a brake. Let `r_± := r_crit + ϖ/2 ± (ϖr_crit + ϖ²/4)^{1/2}`
  for `ϖ ≥ 0`, the roots of `(r − r_crit)² = ϖr`; `r_+r_− = r_crit²`, and
  `γ̄x²r = k(r − r_+)(r − r_−)`. On the slice, `x(t) → 0` if and only if the
  start is in `ℛ`. In `ℛ` with `ϖ > 0`, `r` decreases to `r_+ > r_crit`
  and `|x|` decays exponentially at the rate `kr_+² − a > 0`. With `ϖ = 0`,
  `r → r_crit` and `|x|` decays like `1/t`:
  `t|x(t)| → (2kr_crit)^{-1}(k/(γ̄r_crit))^{1/2}`. Outside `ℛ`,
  `r → 0` and `|x| → ∞`. The recovery set of CT-12 (c) with `s_0 = θ_0` is
  inside the interior of `ℛ`. Proof: by (a), `r` is the solution of
  `ṙ = −2kr(r − r_+)(r − r_−)`, a one-dimensional autonomous equation, which
  decreases while `x ≠ 0`, and `x²` is given by `r`. In `ℛ` with `ϖ > 0`,
  `r_− < r_crit < r_+ ≤ r`, so `r ↓ r_+`, where `x = 0`;
  near it `ẋ = (a − kr²)x` with `kr_+² > a`. With `ϖ = 0` both roots are
  `r_crit` and `ṙ = −2kr(r − r_crit)²`. With `ϖ < 0`, or `ϖ ≥ 0` and
  `r ≤ r_−`, `r` falls to `0` and `γ̄x²r → kr_crit²`. For the last claim, the
  recovery condition of CT-12 (c) with `s_0 = θ_0` is `r_0 > √2r_crit` and
  `γ̄x_0²r_0 < a ln(r_0/(√2r_crit))`; with `y := r_0/r_crit` it gives
  `γ̄x_0²/k < (r_0 − r_crit)²/r_0` because
  `ln(y/√2) < (y − 1)²` on `[√2, ∞)`. `PROVED` here · level 2 (CX-3 P1-P4;
  recomputed on the full system `(x, s, θ)` by machine on 2026-12-13).
- (c) The safe brake. Put `τ_brake(T) := x_0²(e^{2aT} − 1)/(2a)`, as in
  Result H.7, and `r_T := r_brake(T)`, `ϖ_T := ϖ(x_brake(T), r_T)`, the
  values at the release. From a start in `ℛ`, the agent recovers after a
  brake of length `T` if and only if `r_T ≥ r_rec`, where
  `1/r_T = 1/r_0 + 2γ̄τ_brake(T)`; that is, if and only if
  `T ≤ T_rec`, with

      T_rec := (1/2a) ln(1 + aϖ_0/(γ̄x_0²r_0(r_0 − ϖ_0))) .

  `T_rec` is `0` on the edge `ϖ_0 = 0` of `ℛ` and `T_rec < T*`, where `T*` is
  the `T*` of the proof of Result H.7 (c), the first `T` with
  `kr_brake(T)² ≤ a`, strictly. At `T = T_rec` the release is on the
  edge of `ℛ` (`ϖ = 0`), so `x → 0` algebraically, as in (b); for
  `T > T_rec` the release is outside `ℛ` and `|x| → ∞`. From a start
  outside `ℛ` no brake helps. Proof: by (a), at the release `r_T − ϖ_T =
  r_rec`, so `ϖ_T ≥ 0` if and only if `r_T ≥ r_rec`, and then `r_T > r_crit`;
  (b) classifies the release. `1/r_T ≤ 1/r_rec` is the formula, since
  `1/r_rec − 1/r_0 = ϖ_0/(r_0(r_0 − ϖ_0))`. `T*` is the first `T` with
  `r_T = r_crit` (that is, `kr_T² = a`), and `r_rec > r_crit`. `PROVED`
  here · level 2 (CX-3 P3, P4, the closed form `T_rec`; recomputed by
  machine on 2026-12-13: on the full system, a brake of `0.97T_rec`
  recovers and one of `1.03T_rec` collapses in 120 of 120 starts).
- (d) Along the trajectory. Let a brake start at time `t` of the unbraked
  motion, with `ϖ_0 > 0`, `r = r(t)`. Then

      T_rec(t) = (1/2a) ln(1 + aϖ_0/(k(r − ϖ_0)(r − r_+)(r − r_−))) ,

  which is continuous and strictly increasing in `t`, with
  `T_rec(t) = ((kr_+² − a)/a)t + O(1)` as `t → ∞`. For a length `T` put
  `t_crit(T) := inf{t ≥ 0 : T_rec(t) ≥ T}`: it is `0` if `T ≤ T_rec(0)`, and
  otherwise `t_crit(T) = t(r_cut(T))`, where `r_cut(T)` is the only root in
  `(r_+, ∞)` of `k(r − ϖ_0)(r − r_+)(r − r_−) = aϖ_0/(e^{2aT} − 1)`; it lies
  in `(r_+, r_0)`; and

      t(r) = (1/2k)[ ln(r_0/r)/(r_+r_−)
                     + ln((r_0 − r_+)/(r − r_+))/(r_+(r_+ − r_−))
                     + ln((r_0 − r_−)/(r − r_−))/(r_−(r_− − r_+)) ] .

  So a brake of length `T` begun at `t` is safe if and only if
  `t ≥ t_crit(T)`. With `ϖ_0 = 0`, `T_rec ≡ 0`. Proof: by (b),
  `γ̄x²r = k(r − r_+)(r − r_−)`, so (c) gives the formula; `r` decreases
  strictly to `r_+` and each factor `r − ϖ_0`, `r − r_+`, `r − r_−` is
  positive and decreasing; `r_+ > ϖ_0`, since
  `r_+ − ϖ_0 = r_crit − ϖ_0/2 + (ϖ_0r_crit + ϖ_0²/4)^{1/2} > r_crit`, so on
  `(r_+, ∞)` the left side of the cubic is a product of three positive
  increasing factors, from `0` to `∞`, and its root there is unique; the
  asymptotic rate is `2(kr_+² − a)` for
  `ln(1/(r − r_+))`, since `kr_+(r_+ − r_−) = kr_+² − a`; `t(r)` is the
  integral of `dr/ṙ` by partial fractions. `PROVED` here · level 2 (the
  monotonicity that CX-3 P6 assumes; recomputed on the full system, the
  cubic form against the direct one, the asymptotic slope and `t_crit`
  against a bisection on the equations).
- (e) With the detector. With `ϖ_0 > 0`, let a detector as in Model 4.11,
  Detector, with no
  horizon (`T = ∞` there; the `T` of this paragraph is the brake's) raise an
  alarm at `τ_Λ`, and let the brake start at the alarm and run for `T`. Write
  `Ξ(t) := P(τ_Λ ≤ t) = ((1 − p₀) + p₀e^{−d})IG(ϱ_dt; d)`
  (Detector (c)). Declared: the alarm time is independent of `T`, and its law
  does not depend on the state of the motion (without noise the state is a
  function of `t`, so only that `Ξ` does not change with `T` is used).
  `DECLARED`. Then the agent is harmed (does not recover) if and only if
  `τ_Λ < t_crit(T)`, so

      P(harm) = Ξ(t_crit(T)) ,

  `Ξ` is continuous and strictly increasing, `Ξ(0) = 0` and
  `Ξ(∞) = (1 − p₀) + p₀e^{−d} < 1`; `Ξ(t)` falls strictly with `d` for
  every `t > 0` (Detector (e)); so `P(harm)` falls strictly with `d` if
  `T > T_rec(0)` (then `t_crit(T) > 0`, and it does not depend on `d`), and it
  is `0` for every `d` if `T ≤ T_rec(0)`. For
  `p_harm ∈ (0, 1)` put `t_{p_harm} := sup{t : Ξ(t) ≤ p_harm}` and
  `T_{p_harm} := T_rec(t_{p_harm})`
  (`+∞` when `p_harm ≥ Ξ(∞)`); then `P(harm) ≤ p_harm` if and only if
  `T ≤ T_{p_harm}`. Proof: by (d), a brake begun at `τ_Λ` is harmful if and
  only if `T > T_rec(τ_Λ)`, that is `τ_Λ < t_crit(T)`, and `Ξ` is the law of
  `τ_Λ` (Detector (c)); the rest is monotonicity of `Ξ` and of `T_rec`.
  `PROVED` here, given the declaration · level 2 (CX-3 P6, P7; recomputed
  by machine on 2026-12-13, with a Monte Carlo on the channel and the
  equations: the alarm and the harm agree in 138 of 138 cases).
- (f) Reading `γ̄` from the record. On the slice, where `x ≠ 0` and an action
  is taken, `r² = −u/(kx)`, and `1/r(t) = 1/r_0 + 2γ̄τ(t)` with
  `τ(t) := ∫_0^t x²`, also through a brake. So `γ̄` is half the slope of
  `1/r` against `τ`. In other units, `x' = ℓx`, `t' = ct` (Definition H.3)
  and `k'` in place of `k`, the same reading gives `γ̄(k'/(ck))^{1/2}/ℓ²`,
  which is `γ̄` when this factor is `1`. Off the slice (`𝒞 ≠ 0`) it is not
  `γ̄`. Proof: by (ii) and the slice, `d(1/r)/dt = 2γ̄x²`; under the
  recoding, `r' = r(k/(ck'))^{1/2}` and `τ' = cℓ²τ`. `PROVED` here · level 2
  (CX-4 (A)-(C); recomputed
  symbolically and on the equations on 2026-12-13). Only `γ̄` is read, with
  the model's `k`; that the record cannot tell `γ_s` from `γ_θ` is not
  claimed, and nor is that `γ̄` has a value.
- (g) How `T_rec` moves with `γ̄`. With `x_0`, `r_0`, `a` and `k` fixed and
  the start in `ℛ`, that is `γ̄ ∈ (0, γ̄_crit]` with
  `γ̄_crit := k(r_0 − r_crit)²/(r_0x_0²)`, `T_rec` falls strictly with `γ̄`,
  `T_rec → 0` as `γ̄ → γ̄_crit`, and `T*` falls strictly with `γ̄`; for
  `γ̄ > γ̄_crit` the start is outside `ℛ` and no brake helps. Proof: the
  argument of the logarithm in (c) is `aϖ_0/(γ̄x_0²r_0(r_0 − ϖ_0))`. Its
  numerator `ϖ_0` is positive and decreasing in `γ̄`, since
  `kϖ_0 = k(r_0 − r_crit)²/r_0 − γ̄x_0²`; its denominator is positive and
  increasing, since `k(r_0 − ϖ_0) = 2(ak)^{1/2} − a/r_0 + γ̄x_0²` and
  `2(ak)^{1/2} > a/r_0` for `r_0 > r_crit`. `T*` follows from
  `2γ̄τ* = 1/r_crit − 1/r_0`. `PROVED` here · level 2 (CX-4 (D), (E);
  recomputed symbolically and on the equations on 2026-12-13, for starts with
  `γ_s ≠ γ_θ` too).

Example (level 2). `a = k = γ̄ = 1`, `x_0 = 0.3`, `s_0 = θ_0`, `r_0 = 2√2`,
the witness of Result H.7. Then `ϖ_0 ≈ 1.0920`, `r_rec ≈ 1.7364`,
`T_rec ≈ 0.6221` and `T* ≈ 1.0510`. A brake of `T = 1` leaves
`kr² ≈ 1.160 > a`, so the test of Result H.7 (c) is not yet met, and the
agent collapses after it, since `T > T_rec`. A brake of `T = 0.6` recovers
(`ϖ ≈ 0.042`). Along the unbraked motion, `r_+ ≈ 2.7250`, `r_− ≈ 0.3670` and
`T_rec(t)` grows with the asymptotic slope `≈ 6.426`. With the detector of
Model 4.11's example (`p₀ = 0.95`, `ϱ_d = 1`, `d = d_b ≈ 1.036`;
`Ξ(∞) ≈ 0.387`): for `T = 1, 2, 3` the brake is harmful only if the alarm
comes before `t_crit ≈ 0.066, 0.226, 0.382`, with
`P(harm) ≈ 3.4·10⁻⁵, 0.0186, 0.0589`; for `T = 2` and `d = 0.25` it is
`0.531`. For `p_harm = 0.05`, `T_{p_harm} ≈ 2.787`; for `p_harm = 0.20`,
`T_{p_harm} ≈ 7.847`. With
`γ̄ = 0.25, 0.5, 1, 2, 4`: `T_rec ≈ 1.239, 0.919, 0.622, 0.366, 0.169`,
`T* ≈ 1.696, 1.366, 1.051, 0.762, 0.514`, and `γ̄_crit ≈ 13.13`. `DECLARED`
(the numbers); `PROVED` · level 2 with their statements.

This is a number-and-law of the declared model. It is not a guarantee of
safety: Definition 10.3's "no safety guarantee is proved" stays, and (c) says
only when the brake of Model H.5 (iii) is harmless in the model, with no
noise and on the slice. With noise, none of these results is claimed; the
case `σ > 0` is left open (see "What Part H does not say"). Nothing here says
that any person, organism or system brakes, has a detector, or has a value
of `γ̄`, `d` or `ϱ_d`, or which. `DECLARED`.

**Result H.8 (A raising law: viable without noise, unsettled with it).**
`PROVED` here · level 2; Barbalat's lemma and the martingale convergence
used in (b) are `STANDARD_FACT` · 3. Model H.5 with the raising law (iv), `s`
fixed, from `x_0 ≠ 0` and `θ_0 > 0`.

- (a) Without noise, for every bounded measurable `a(·)`, whatever its bound
  and however fast it changes, `x(t) → 0`, and `r(t)` increases to a finite
  limit. For every fixed authority `r` (a Class B agent) there is such a
  territory, `a ≡ kr² + 1`, on which `|x(t)| = |x_0|e^t → ∞`. Against
  territories with no known bound on their rate, this plastic law keeps the
  territory and no fixed constitution does.
- (b) With noise (`σ > 0`) and `a(·)` bounded, `r(t) → ∞` almost surely: the
  weight on the perceived error, and with it the action gain `kr²`, grows
  without bound.

Proof. (a) Let `M ≥ sup|a|` and `r* > 0` with `kr*² > M`. Along
`ṙ = γs²rx²`, the function
`V := ½x² + (k/(2γs²))(r² − r*² − r*² ln(r²/r*²))` satisfies
`V̇ = (a(t) − kr*²)x² ≤ −(kr*² − M)x² ≤ 0`. The second term of `V` is
`≥ 0` and tends to `∞` as `r → 0` or `r → ∞`. So `r` stays in a compact
subset of `(0, ∞)`, `x` is bounded, and `∫_0^∞ x² ≤ V(0)/(kr*² − M)`. The
derivative of `x²` is bounded, so `x²` is uniformly continuous and tends to
`0` (Barbalat's lemma; Khalil 2002, Lemma 8.2). `r` does not decrease and is
bounded, so it converges. The fixed-authority case is
`ẋ = (a − kr²)x = x`. (b) On the event `{τ(∞) < ∞}`,
`ln r(t) = ln r_0 + γs²τ(t)` stays bounded, so the gain is bounded there,
and the argument of Result H.6 (c) gives `τ(∞) = ∞` on that event. So the
event has probability `0`, and `r(t) → ∞` almost surely. ∎

Checks: the identity for `V̇` and the properties of its second term were
recomputed symbolically. (a) was recomputed on a territory that switches at
random times between `−2` and `6` (`x(60) < 10⁻³⁰⁰`; the gain `kr²` settles
near `36.5`). (b) was recomputed on one noisy path (`a = 1`, `σ = 0.3`: the
gain grows from `2` to about `42` by `t = 400`). The paths are
illustrations.

**Model H.9 (A three-part budget).** Declared model, from UTHA §2.2.1 (p.21),
for EG-07.c. A declared total `P_total > 0` is split into three declared
non-negative parts `p = (p_def, p_rep, p_ext)` with
`p_def + p_rep + p_ext = P_total` (the Reino's MR-K05 writes the same sum).
When `P_total` and `p_ext` are held fixed by declaration, a change of
`p_def` is matched by the opposite change of `p_rep`. This is UTHA §2.2.2's
"`Delta P_repair = - Delta P_defense`" (p.22), and it is arithmetic, not a
law. If a model follows the split over time, the parts are declared rates,
and whether the budget lasts is Model 4.10's exact condition (D-04). Not
carried: that `P_total` is "finite and strictly conserved", that the parts
are "mutually exclusive modes" of an organism (physics is CLOSED; this is a
claim about people), and the safety gate that moves the split (H-16).
`DECLARED`; the identity recomputed symbolically · 2.

When the three parts are the rates of Model 4.10's spending, so that this
spending is `P_total` (with no unit or time scale, as there), whether the
budget lasts depends on the split only through the total: moving spending
from one part to another with the total fixed leaves Model 4.10's reserve
`b` unchanged at every time (ML-7 (b), in
`notas/reflexiones/motivacion-y-liquidez.md`). `PROVED` here (by Model 4.10,
Reserve and inflow (g), the reserve depends on the spending only through its
rate, here `P_total`, which the move leaves unchanged) · level 2 (recomputed
symbolically by machine on 2026-10-14).

### H.4 The Class A clash: two rival conjectures

GTPA v1.2 calls Class A, with mutable constitution and floating perception,
"Natural/Pathological" and "thermodynamically prone to "Wireheading" and
Narcissistic Collapse" (summary, pp.3–4). Its law is Thm 10.1 (p.56), and
Ch. 10 ends with Class A agents "mathematically destined for insanity or
obsolescence" (p.58). UTHA re-evaluates the same class as "the Optimal
Strategy for Chaos" (abstract §1, p.3). It gives Class B the static and
ergodic environments, where it is "thermodynamically optimal", and "Brittle
Fracture in radical uncertainty" (p.3). The architecture record enters this
clash as two rival conjectures (its L143 and L200).

What is already settled:

- Thm 10.1 fails as a law about Class A. In Model 4.7, collapse happens from
  one open set of starts and recovery from another, and `E_base` never grows
  when `a ≤ 0` (CT-12; EG-03.3). Its "maximizing" of `S_total` is an erratum
  (CT-12 (e)). Class B gives coupling, not stability or corrigibility
  (CT-13; EG-03.4).
- Model 4.7's own plasticity can only lower the agent's authority. On any
  territory it never makes the territory's error smaller than its frozen
  start does, and with noise its authority vanishes from every start
  (Result H.6). The pathology lies in the sign of the response, not in
  plasticity as such: the law lowers the gain on the perceived error,
  through the lens (v1.2's "Denial") and through the constitution (its
  "Apathy"; App D.4, p.76).
- The opposite response is viable uniformly over all bounded territories,
  which no single fixed constitution is. Without
  noise, the raising law keeps every bounded territory, at any speed of
  change, while each fixed constitution loses some territory
  (Result H.8 (a)). With noise its authority grows without bound
  (Result H.8 (b)).
- In a static territory with a known rate, the right fixed constitution is
  optimal among all policies, plastic or not (Result H.11 (b)). In this
  model, that is the static half of UTHA's clause for Class B.

What remains is the comparison that UTHA actually asserts: a moving
territory, noise, an effort cost, and a criterion that compares the best
plastic agent with the best fixed one. Model H.10 declares it.

**Model H.10 (A switching territory).** Declared model, Model H.5 with:

- territory `dx = (a(t)x + u)dt + σ dW`, `σ > 0`. Here `a(t) ∈ {a₋, a₊}`,
  `a₋ < a₊`, is a Markov chain that switches at rate `ν > 0` in each
  direction, is independent of `W`, starts in its stationary law `(½, ½)`,
  and is not observed by the agent;
- an anchored lens, `s = 1`, so the agent sees `x`; the action is
  `u = −kr(t)²x`;
- Class B: `r` constant. Class A: `r(t) = R(z(t))`, where `z ∈ R^p` is an
  internal state with `ż = ψ(z, x)`, `ψ` locally Lipschitz, `R ≥ 0`
  continuous, and the closed loop well posed. `𝒜` is the set of these
  laws. They read the territory only through the lens image and their own
  state; Class B is the case `p = 0`. The descent law, the raising law and
  laws with a set point are in `𝒜`; a law that reads `a(t)` is not;
- criterion: `𝒥 := limsup_{T→∞} T⁻¹ E∫_0^T (½λ_effort u² + ½βx²) dt`. This is
  Model 4.7's running cost with the territory's error `E_base` in place of
  `E_model`, the comparison fixed in advance (the reading note after
  Result 2.5).

`DECLARED`.

UTHA's text points both ways in Model H.10. The model is stationary and
ergodic, and UTHA's clause for Class B covers ergodic environments (p.3); its
regime clause (p.4) gives H.13⁺ below. Conjecture H.13 is attributed to UTHA
through the regime clause only (level 4). Result H.14 goes against the
ergodic clause. It gives H.13⁺, the comparison in the regime clause, but not
as a regime, since plasticity pays at every switching rate (H-04).

**Result H.11 (The Class B side, explicitly).** `PROVED` here · level 2; the
clause of (a) on a matrix that is not Hurwitz is level 3 (its argument, in
step (1) of Result H.14, was checked by hand in the release read of
2026-10-06).

- (a) For a constant `r`, with `ρ± := kr² − a±`, the second moments
  `m± := E[x²; a = a±]` solve
  `ṁ± = −2ρ±m± + ½σ² + ν(m∓ − m±)`. They converge iff the matrix
  `[[−2ρ₊ − ν, ν], [ν, −2ρ₋ − ν]]` is Hurwitz, that is iff
  `ρ₊ + ρ₋ + ν > 0` and `2ρ₊ρ₋ + ν(ρ₊ + ρ₋) > 0`. Then
  `E[x²] → σ²(ρ₊ + ρ₋ + 2ν)/(4ρ₊ρ₋ + 2ν(ρ₊ + ρ₋))` and
  `𝒥_B(r) = ½(λ_effort k²r⁴ + β)·σ²(ρ₊ + ρ₋ + 2ν)/(4ρ₊ρ₋ + 2ν(ρ₊ + ρ₋))`.
  As `ν → 0` the stationary value tends to the mean of the two modes'
  values `σ²/(2ρ±)`, that is `σ²/(4ρ₊) + σ²/(4ρ₋)`, and as `ν → ∞` to `σ²/(ρ₊ + ρ₋)`, the value of the
  averaged territory. When the matrix is not Hurwitz, `𝒥_B(r) = +∞` (its
  dominant eigenvalue is `≥ 0` and the forcing is positive). So
  `inf_r 𝒥_B(r)` is an explicit minimization in one variable.
- (b) One mode with a known rate `a` (a static territory): let
  `kr_*² := a + (a² + β/λ_effort)^{1/2}` and `P := λ_effort kr_*²`. Then
  `½λ_effort u² + ½βx² + Px(ax + u) = ½λ_effort(u + kr_*²x)²`, and Itô's
  formula for `½Px²` gives `𝒥 ≥ ½Pσ²` for every non-anticipative policy:
  along a sequence `T_n` with `E x_{T_n}²/T_n → 0` if one exists, and
  `𝒥 = +∞` otherwise. The fixed authority `r_*` attains `½Pσ²`. In a static
  territory with a known rate, no plastic law beats the right fixed
  constitution.

Proof. (a) Itô's formula for `x²` within each mode, plus the switching terms;
solve the stationary 2×2 system; take the limits. (b) Complete the square,
as written. ∎ Checks: the stationary solution, its two limits, the completed
square and `𝒥_B(r_*) = ½Pσ²` were recomputed symbolically. A Monte Carlo
time average for `a± = ±1`, `ν = 0.5`, `kr² = 2`, `σ = 1` gave `0.312`
against the formula's `5/16 = 0.3125`.

The fixed gain of (b) is a third rule of action, next to the two one-step
rules of GTPA v2 (Result 2.11): it is the myopic rule at the one authority
`r_*`, picked by the long-run cost of Model H.10 in a static territory with
noise (`σ > 0`) and a known rate, and it reads that rate,
`∂(kr_*²)/∂a = 1 + a(a² + β/λ_effort)^{−1/2} > 0`, while the myopic rule does
not read the territory's rate (Model H.5) and neither does the control law
for the demand of Result 2.11 (a). Class B at `r_*` is this rule. `PROVED`
here (from (b) and Definition 2.10) · level 2 (recomputed symbolically by
machine on 2026-11-08).

**Conjecture H.12 (v1.2's side: plasticity does not pay).** `OPEN` until
2026-10-06; now false: its negation is `PROVED` · 2 (Result H.14), and it
fails at every instance and every `ν > 0`. In Model H.10, for every instance
(`a₋ < a₊`, `σ`, `λ_effort`, `β`), every `ν > 0` and every law in `𝒜`,
`𝒥_A ≥ inf_r 𝒥_B(r)`.

This is the strongest form of v1.2's side that GTPA v2.0 does not already
refute: in a moving territory, a constitution that moves never does better
than the best fixed one. Result H.14 refutes it.

**Conjecture H.13 (UTHA's side: plasticity pays where the territory
moves).** `OPEN` until 2026-10-06; now `PROVED` · 2 by Result H.14, with
H.13⁺: for every instance and every `ν > 0`, and so wherever `ν > ρ̄*`, for
instance at the instance of the exploration below with
`ν = 10 > ρ̄* ≈ 1.452`. In Model H.10 there are an instance (`a₋ < a₊`, `σ`,
`λ_effort`, `β`), a `ν > 0` and a law in `𝒜` with
`𝒥_A < inf_r 𝒥_B(r)`. UTHA also names the regime: "In environments where
`grad(J)` evolves faster than the system's relaxation time" (p.4). In Model
H.10 this is `ν > ρ̄* := ½(ρ₊ + ρ₋)` at a best fixed authority; call that
stronger form H.13⁺.

What decided between them. H.12 and H.13 are each other's negation, so
exactly one holds, and one argument decides. Result H.14 is that argument.

- For H.13: one instance (`a±, ν, σ, λ_effort, β`; `k = βτ_m/λ_effort`) and one
  law in `𝒜` whose `𝒥` is shown, by proof, to lie below the explicit
  `inf_r 𝒥_B(r)` of Result H.11 (a). Result H.14 gives such a law for every
  instance and every `ν`, so also with `ν > ρ̄*` (H.13⁺).
- For H.12, a verification argument like that of Result H.11 (b) would have
  needed a value function that does not use the hidden mode. There is none:
  a best fixed constitution `g*` is not a local optimum along the family
  `kr² = g* + αφ(z)`, `α → 0+` (Result H.14).
- Where the witness is (a reading, level 4): the descent law ends with no
  authority (Result H.6 (c)), and the pure raising law's authority does not
  settle (Result H.8 (b)). The explicit witness of Result H.14 (b) is a
  raising law with a leak: its authority rises with a leaky average of the
  squared lens image, up to a cap, and falls back when that average is
  small.

An exploration, not a decision. It ran in a scratch folder, with Euler step
`0.005` and 400 paths, and has no certified error bound, so it carries no
check level. Take `a± = ±2` and `σ = λ_effort = β = k = 1`, and the law that
moves the gain `kr²` at the relative rate `γ(x²/m_* − 1)`, with
`m_* = 1/(2√5)`. Each path starts at `x = 0` with gain `kr² = 2` and the mode
drawn from `(½, ½)`; the horizon is `T = 3000` at `ν = 0.01` and `1500`
otherwise, with the first `200` time units discarded; numpy seeds `777` (the
runs at `ν = 0.01` with `γ = 0.25` and the fixed-gain check) and `12345` (the
rest). This `m_*` is the stationary `E[x²]` under the optimal gain of
either mode alone (Result H.11 (b)), so in a mode that lasts, the law's set
point is that gain. At `ν = 0.01` it gave `𝒥 ≈ 1.285 ± 0.020` (two standard
errors; `γ = 0.25`) against `inf_r 𝒥_B = 1.400`, a value the same scheme
reproduces (`1.396 ± 0.014`). At `ν = 0.1`, `1` and `10` the law with
`γ = 0.5` gave `𝒥 ≈ 1.55`, `1.51` and `1.01`, against `1.385`, `1.249` and
`0.705`. Here `ρ̄*` is about `3.64`, `3.59`, `3.09` and `1.45` at
`ν = 0.01`, `0.1`, `1` and `10` (Result H.14 (c)). The exploration did not
decide the clash. Result H.14 does, by proof and with another law, at every
`ν`, including UTHA's regime (`ν = 10 > ρ̄*`). So the explored law is not
the witness; the exploration suggests (no level) that it does worse at
`ν = 0.1`, `1` and `10`. Which laws pay, and by how much, is left open
(§H.6).

**Result H.14 (Plasticity pays in Model H.10, at every switching rate).**
`PROVED` here · level 2 for its decisive calculations, and level 3 for the
argument of (1) off the stable set, the estimates of (3) and the argument
of (4), which independent readers checked by hand; Itô's formula for the switching diffusion (Mao and
Yuan 2006, Ch. 1) and the fact that a finite measure is determined by its
integrals of bounded Lipschitz functions (Billingsley 1999, Thm 1.2) are
`STANDARD_FACT` · 3. Model H.10, with any instance
(`a₋ < a₊`, `σ, λ_effort, β > 0`, `k = βτ_m/λ_effort`), any `ν > 0` and any
start `x(0) = x_0`. Write `g := kr²` for the gain, so `u = −gx` and the
running cost is `½(λ_effort g² + β)x²`.

- (a) `𝒥_B` has a minimizer `g* > 0`, in the open set of gains where the
  matrix of Result H.11 (a) is Hurwitz, so `inf_r 𝒥_B(r) = 𝒥_B(g*)`. There
  are a filter rate `κ > 0`, a bounded Lipschitz profile `φ ≥ 0` and an
  `α_0 > 0` such that, for `0 < α < α_0`, the law `ż = κ(x² − z)`,
  `z(0) = 0`, `kr² = g* + αφ(z)` is in `𝒜` and has `𝒥 < inf_r 𝒥_B(r)`. So,
  for every instance and every `ν > 0`, Conjecture H.12 is false and H.13
  holds, and H.13⁺ holds wherever `ν > ρ̄*`.
- (b) An explicit witness. Suppose `S₂ := 4ρ₊*ρ₋* + ν(ρ₊* + ρ₋*) > 0`, so
  that the loop with the fixed gain `g*` has a finite stationary fourth
  moment; this holds whenever `g* ≥ a₊`. Then for every `κ > 0`,
  `D_z := E_*[z f_a x²] < 0`, and there are a cap `z̄ > 0` and an `α_0 > 0`
  such that the law of (a) with `φ(z) = min(z, z̄)` beats every fixed
  constitution for `0 < α < α_0`. Its authority rises with `z`, a leaky
  average of the squared lens image `x²`, up to the cap, and falls back
  when `x²` stays small.
- (c) The instance of the exploration above (`a± = ±2`,
  `σ = λ_effort = β = k = 1`), certified in the table below (`g*` isolated
  exactly, every entry enclosed by interval arithmetic, here rounded). So
  (b) applies at all four rates. At `ν = 10 > ρ̄*` this is H.13⁺, with
  `g* < a₊`: the best fixed loop is unstable while the mode `a₊` lasts and
  stable only on average.

| `ν` | `g* = ρ̄*` | `inf_r 𝒥_B(r)` | `S₂` | `D_z` at `κ = 0.1, 1, 10` |
|---|---|---|---|---|
| 0.01 | 3.640920 | 1.400254 | 37.10 | −0.02064, −0.03564, −0.06203 |
| 0.1 | 3.586538 | 1.385489 | 36.17 | −0.009389, −0.03252, −0.06200 |
| 1 | 3.093325 | 1.248587 | 28.46 | −0.002939, −0.02170, −0.06129 |
| 10 | 1.452369 | 0.704693 | 21.48 | −0.0002654, −0.002219, −0.01163 |

The condition of (b) can fail: at `a₊ = ¼`, `a₋ = −7/4`, `ν = ½`,
`σ = λ_effort = 1`, `β = 10⁻³`, `g* ≈ 0.0740` and `S₂ ≈ −0.46` (exact
isolation and sign). There only (a) applies, and no explicit witness is
given. The gain shown is of first order in `α`; Result H.14 computes
neither its size nor the best law of `𝒜`, and it does not compare the
descent law, the raising law or the explored law with the best fixed
constitution. And it needs no regime: plasticity pays at every `ν`, whether
the territory switches slower or faster than the loop relaxes.

Proof. (1) Fixed gain. For a constant gain `g` in the stable set,
`V(x, a) = ½P_a x² + v_a` solves the Poisson equation
`½(λ_effort g² + β)x² + 𝓛_gV = 𝒥_B(g)`, with `𝓛_g` the generator of
`(x, a)`, iff `(ρ± + ½ν)P± − ½νP∓ = ½(λ_effort g² + β)`, that is
`P± = (λ_effort g² + β)(ρ∓ + ν)/S₁` with `S₁ := 2ρ₊ρ₋ + ν(ρ₊ + ρ₋) > 0`
(Result H.11 (a)). Both are positive, and the constant terms give
`𝒥_B(g) = ¼σ²(P₊ + P₋)`, which is Result H.11 (a)'s closed form. `𝒥_B` is
`+∞` off the stable set: there, let `μ ≥ 0` be the largest eigenvalue of the
symmetric matrix of Result H.11 (a) and `ω > 0` its eigenvector (its
off-diagonal entries are `ν > 0`). The moments `m±(t)` of `x(t)²` on
`{a = a±}` give
`(d/dt)(ω₊m₊ + ω₋m₋) = μ(ω₊m₊ + ω₋m₋) + ½σ²(ω₊ + ω₋) ≥ ½σ²(ω₊ + ω₋)`,
so `E x(t)²` grows at least linearly from every start, and `𝒥_B = +∞`
because `β > 0`. On the stable set, `𝒥_B` tends to `+∞` at its boundary
(where `S₁ → 0`) and as `g → ∞`; if `g = 0` is stable, `𝒥_B′(0) < 0` by
(2). So a minimizer `g* > 0` exists and is interior.

(2) The identity. Let `V*` be this `V` at `g*`. For any law with a bounded
gain `g(t)` and `sup_t E x(t)² < ∞`, Itô's formula for `V*(x, a)` and the
Poisson equation give, since `E V*(x(T), a(T))/T → 0`,
`𝒥 = 𝒥_B(g*) + limsup_{T→∞} T⁻¹ E∫_0^T (g − g*)(½λ_effort(g + g*) − P_a)x² dt`.
For constant gains the same computation gives
`𝒥_B′(g) = E_g[(λ_effort g − P_a)x²]`, under the stationary law at `g`. At
the minimizer this is `f₊m₊ + f₋m₋ = 0`, with `m±` of Result H.11 (a) at
`g*`. As `P₊ − P₋ = (λ_effort g*² + β)(a₊ − a₋)/S₁ > 0`, `f₊ < 0 < f₋`:
while the mode `a₊` lasts the fixed gain is too low, while `a₋` lasts too
high.

(3) First order. Let `φ ≥ 0` be bounded and Lipschitz, `κ > 0` and
`D_φ := E_*[φ(z) f_a x²]`, where `E_*` is the stationary law of `(x, z, a)`
with the fixed gain `g*`. It exists: with a two-sided chain and Brownian
motion, `x(t) = σ∫_{−∞}^t exp(∫_s^t (a(t′) − g*) dt′) dW_s` converges in
mean square because `g*` is in the stable set, and
`z(t) = κ∫_{−∞}^t e^{−κ(t−s)}x(s)² ds`. We show that the law
`kr² = g* + αφ(z)`, `z(0) = 0` (well posed: its gain is bounded), has
`𝒥(α) ≤ 𝒥_B(g*) + αD_φ + o(α)` as `α → 0+`. By (2),
`𝒥(α) − 𝒥_B(g*) = limsup T⁻¹∫_0^T E[αφ(z) f_a x² + ½λ_effort α²φ(z)²x²] dt`.
Moments: for real `n ≥ 1` let `μ_n` be the largest eigenvalue of
`[[−2nρ₊* − ν, ν], [ν, −2nρ₋* − ν]]` and `ω⁽ⁿ⁾ > 0` its eigenvector.
`μ_1 < 0` (Result H.11 (a)), so by continuity `μ_n < 0` for some real
`n > 1` (`n = 2` needs `S₂ > 0`, as in (5)); since the gain is `≥ g*`,
`𝓛(ω⁽ⁿ⁾_a|x|^{2n}) ≤ μ_n ω⁽ⁿ⁾_a|x|^{2n} + n(2n − 1)σ²ω⁽ⁿ⁾_a|x|^{2n−2}`, so
`E|x(t)|^{2n}` is bounded in `t` and in `α ≤ 1`, and the `α²` term is
`O(α²)`. Coupling: run the law and the fixed loop `(x°, z°)` on the same
`W`, chain and start. Then `ξ := x − x°` solves `ξ̇ = (a − g*)ξ − αφ(z)x`,
with no noise, so, with `ω := ω⁽¹⁾`,
`(d/dt)E[ω_aξ²] ≤ μ_1 E[ω_aξ²] + 2α(sup φ)(max ω)(Eξ²)^{1/2}(Ex²)^{1/2}`
and `sup_t Eξ² = O(α²)`. Next, `|z − z°| ≤ κ∫_0^t e^{−κ(t−s)}|ξ||x + x°| ds`
has mean `O(α)`; with the Lipschitz bound and the uniform integrability of
`x²` (moments of order `2n > 2`),
`sup_t |E[φ(z) f_a x²] − E[φ(z°) f_a x°²]| → 0` as `α → 0`. The same coupling
of the fixed loop with its stationary version (`E[ω_aξ²]` then decays like
`e^{μ_1t}`) gives `T⁻¹∫_0^T E[φ(z°) f_a x°²] dt → D_φ`. So if `D_φ < 0`,
`𝒥(α) < inf_r 𝒥_B(r)` for all small `α > 0`.

(4) Proof of (a): some `κ` and `φ` have `D_φ < 0`. Under `E_*`, `x²` has no
atom (given the chain, `x` is Gaussian with positive variance), and
`m₊ ≠ m₋` (equal values would force `ρ₊* = ρ₋*` in the equations of Result
H.11 (a)). If `E_*[χ(x²) f_a x²] = 0` for every bounded Lipschitz `χ`, the
measure `B ↦ E_*[1_B(x²) f_a x²]` is zero (Billingsley 1999, Thm 1.2 and its
proof), so `f₊y L₊(dy) = −f₋y L₋(dy)` for the laws `L±` of `x²` on
`{a = a±}`. On `(0, ∞)` this makes `L₊` a multiple of `L₋`; both have mass
`½`, so `L₊ = L₋` and `m₊ = m₋`, a contradiction. So some such `χ` has
`E_*[χ(x²) f_a x²] ≠ 0`, and, since `E_*[f_a x²] = 0`, one of
`φ := sup|χ| ± χ ≥ 0` has `E_*[φ(x²) f_a x²] < 0`. As `κ → ∞`, `z → x²` in
`L¹` under `E_*` (time shifts of `x²` are continuous in `L¹`), so
`D_φ → E_*[φ(x²) f_a x²]` by uniform integrability. Take `κ` large and
apply (3).

(5) Proof of (b). Under `S₂ > 0` the bound of (3) holds with `n = 2`, so
`E_*x⁴ < ∞`, and the stationary moments `m±`, `E_*[x⁴; a = a±]`,
`E_*[z; a = a±]` and `w± := E_*[zx²; a = a±]` are finite. They are the
limits of the moments of the fixed loop started at `x = z = 0`, which solve
the linear equations of Itô's formula for `x²`, `x⁴`, `z` and `zx²` in each
mode (given the chain, `x` is Gaussian, so every moment is finite at finite
times; the coupling of (3) contracts fourth moments too when `S₂ > 0`).
Since `f₊m₊ + f₋m₋ = 0`, `D_z = f₊N/m₋` with
`N := w₊m₋ − w₋m₊`, and solving the system gives
`N = κσ⁶(a₊ − a₋)Q/(8(κ + 2ν)S₁²S₂S₃)`, where `ρ̄* > 0` (the matrix of
Result H.11 (a) is negative definite and its quadratic form at `(1, 1)` is
`−4ρ̄*`), `S₃ := κ² + 2κν + 4κρ̄* + 2S₁ > 0` and
`Q := S₂² + S₂(3κ² + 12κν + 12κρ̄* + 8ν² + 22νρ̄*) + 6κ²ν(ν + 2ρ̄*) + 12κν(ν + ρ̄*)(ν + 2ρ̄*) + 24ν²ρ̄*(ν + 2ρ̄*) > 0`.
So `N > 0` and `D_z < 0`, for every `κ > 0`. As `E_*[zx²] ≤ E_*x⁴`
(Jensen for `z`, then Cauchy–Schwarz), dominated convergence gives
`D_{min(z, z̄)} → D_z` as `z̄ → ∞`; take `z̄` with `D_{min(z, z̄)} < 0` and
apply (3). If `g* ≥ a₊`, both `ρ±* ≥ 0`, so `S₂ > 0`. (c) `g*` is the only
root of the numerator of `𝒥_B′`, a quartic with rational coefficients,
above the stability bound; it is isolated exactly, and the rest is interval
arithmetic on the closed forms. ∎

Checks: by the producer, 23 symbolic checks for (1), (2) and (5): the
Poisson solution and `𝒥_B = ¼σ²(P₊ + P₋)` against Result H.11 (a), the
identity of (2) in both modes, `𝒥_B′(g) = E_g[(λ_effort g − P_a)x²]`, the
generator of `zx²`, the moment system, the formula for `N` with its
denominator, `D_z = f₊N/m₋`, and `Q` with all its coefficients positive in
`(S₂, ρ̄*, κ, ν)`; the estimates of (3) and the argument of (4) are written
only. For (c), exact root isolation at the four rates and 30
interval-certified signs, all as stated; for the failing instance, exact
isolation and sign. Illustrations, with no level: a Monte Carlo over the
hidden chain only (given the chain, `x` is Gaussian; 2,000 chain paths) gave
`D_z ≈ −0.0217 ± 0.0006` (two standard errors) at `ν = 1`, `κ = 1` and
`−0.0023 ± 0.0009` at `ν = 10`, against `−0.02170` and `−0.00222`; and with
an Euler scheme (step `0.005`, 2,000 paths, `T = 400`, common random
numbers), the law of (b) with `ν = κ = 1`, `z̄ = 4` and `α = 0.05` cost
`0.0009 ± 0.0001` less than the fixed loop on the same paths. At `ν = 10`
the same law cost more at `α = 0.1`, `0.2` and `0.4`, but at that step the
scheme's bias in the first-order coefficient is larger than `D_z` (the
Euler scheme's own coefficient is about `+0.009` at `κ = 1`, from its exact
stationary moments, against `D_z ≈ −0.0022`), so no run at step `0.005` can
show the gain at `ν = 10`. Read independently on 2026-10-06 by two Claude
readers. A proof lens recomputed (1), (2) and (5) symbolically, `g*` and
every entry of the table with its own scripts, and checked (3) and (4) by
hand. A recomputation lens, from scratch and before opening the producer's
scripts, recomputed 19 symbolic checks, `g*` by exact isolation, every
certified sign of (c) and of the failing instance, and the Euler scheme's
exact stationary moments. Neither found a disagreement with any number
here. The release read of GTPA v2.1 (2026-10-06) checked the argument of
(1) off the stable set by hand.

Both conjectures, and Result H.14, are statements about a declared model.
That H.13 holds in it says nothing about people.

### H.5 EG-06.b and EG-07.c

**EG-06.b.** Triage of 2026-09-25, row 32 (`.json`, group G2-EG01-06-07-08,
`items[4]`, `reviews[4]`). FORMACION asked: «Within the formalism, are the
brake (u->0) and Θ-drift «Apathy» independent, coupled, or one mechanism?»
The reviewer held it as `HOLD_BRAKE_OBJECT_UNSETTLED`: «it needs an exact v1.2
brake object, or admission of an immutable UTHA edition. After that it
re-enters as a DERIVATION_REQUEST.» GTPA v2 §5 left it for Part H.

Answer. The reviewer's condition is met: UTHA v1.0 is the adopted pin
(H.0.1), and its brake, the thermal fuse of §6.2.2 (p.37), is the declared rule (iii) of
Model H.5. That rule is also the action part of Def 10.3 and Model 4.8's
gate. The triage's exact question asks about an agent with `μ_Θ > 0` when
«u is held at 0 over [0,T] with the error O(x)<0 unresolved». Posed on Model
4.7, Result H.7 answers it: **coupled; neither independent nor one
mechanism.** The two are separate rules on separate variables: the brake acts
on `u`, the drift on `(s, θ)`, and each occurs without the other (Class B
with a brake, Class A without one). They are coupled through the territory's
state. The brake changes neither the drift's law nor its curve, only its
speed, and in the direction of more drift (Result H.7 (a), (b)). Held long
enough when the territory runs away (`a > 0`), it makes `E_base → ∞` from
every start, including the starts from which the agent without a brake
recovers; with Model 4.7's rates (`γ_s = γ_θ`) this is the full collapse of
CT-12 (b) (Result H.7 (c)). While the brake holds, the accumulated drift is
larger (`θ_brake(t) < θ(t)` for `0 < t ≤ T`); Result H.7 does not order the
instantaneous rates.

The second question, whether Def 10.3 can co-occur with Class A, is answered
yes. GTPA v2 keeps Def 10.3 as a declared stopping rule with no class tag
(Model 4.7; CROSSWALK §3), and Result H.7 is such a co-occurrence. Def 10.3
also sets `Γ_cog -> Infinity`, a model-side freeze. A model that reads this
as also freezing `(s, θ)` stops the drift while the brake holds; the coupling
is then part of the declared rule, not a result.

What it does not say. The question's «S_total-optimal d(Theta)/dt» is not
defined in GTPA v2: the plasticity law is declared (Model 4.7), and v1.2's
"maximizing" is an erratum (CT-12 (e)). The answer is therefore for the declared descent
law; another plasticity law needs its own computation. For the raising law,
the brake speeds up the opposite drift (Result H.7 (e)). Nothing here is
about apathy, willpower or diets in people. FORMACION may quote the model
result as a model result. Status: **answered in a declared model** (Result
H.7, `PROVED` · 2). Adopted by the theory lead on 2026-10-05.

**EG-07.c.** Triage row 38 (`items[10]`, `reviews[10]`). The demand was
«Sport echo: «tres partidas» (UTHA §2.2)», and the exact question: «Is UTHA an
admitted immutable source (edition + page)? Or should the three energy items
be restated against a GTPA v1.2 locator?» The reviewer held it as
`HOLD_SOURCE_NOT_ADMITTED (UTHA §2.2.1)`.

Answer. (1) Source: UTHA v1.0 (H.0.1). The three items are at §2.2.1,
p.21: «`P_total = P_defense + P_repair + P_external`», with `P_total` «finite
and strictly conserved» and the parts «mutually exclusive modes». That
edition is the adopted immutable source (H.0.1). (2) Mapping: the items
enter Part H as Model H.9, a declared three-part budget. Its sum and its
reallocation identity are arithmetic. Strict conservation and the reading as
an organism's metabolism are not carried. The in-work rivals keep their own
objects: Model 4.4's push, zero and reverse are phases of one control, not
items of a budget (CT-07); v1.2's Ax 4.2 splits `S_total` into
`L_physical + β·L_informational` (pp.30–31; kept as a declared cost,
Definition 2.9); the
switch of Result 2.8 has two modes. FORMACION's card may cite UTHA v1.0 p.21
as lineage and Model H.9 as a declared model, and neither as a law. Status:
**answered**: source pinned, mapped to a declared model with no theorem.
Adopted by the theory lead on 2026-10-05.

### H.6 What Part H does not say, and what is left open

- Nothing about any person, group, brain, body or society; no diagnosis,
  therapy or advice. The readings of the notes about persons (CONS-02,
  MEM-6, ACT-5, LA-17 and the like) stay in the notes.
- No physics: no energy, power, heat, temperature, entropy, mass, momentum,
  impedance, resonance, Landauer bound or Noether charge as a physical
  object. UTHA's names appear only as names.
- No ledger claim and no sector admission. Σ_H is a typed candidate
  (Definition H.3).
- Open: the four `OPEN` rows of Σ_H; in Model H.10, where Result H.14
  settled Conjectures H.12 and H.13, the size of what plasticity gains, the
  best law of `𝒜`, whether the descent, raising or explored law beats the
  best fixed constitution, and an explicit witness where the fourth-moment
  condition of Result H.14 (b) fails; the full basins of Model H.5 with a
  moving territory; the noisy Class A model beyond Result H.6 (c) (whether
  `E_base → ∞` almost surely); a declared model for UTHA's hyperbolic
  discounting (H-22).
- Done with the adoption of 2026-10-05: one independent read of this text
  (13 findings, all fixed), the crosswalk line and GTPA v2 §5's line on
  EG-06.b and EG-07.c, and ROADMAP 16. The triage record of 2026-09-25 is a
  dated record and is not edited. The Reino moves of Annex H-A were executed on
  2026-10-06 (Annex H-A, Reino moves).

### Annex H-A. UTHA v1.0 → Part H

One row per statement of UTHA v1.0: 68 statements, from the abstract, the
index, chapters 1–14 and Appendix A, with their PDF pages. The cover, the
epigraph and the correspondence and rights notes are not statements.
Dispositions:

- `PART H`: enters Part H, at the place named.
- `GTPA v2.0`: settled by GTPA v2.0, positively or negatively, at the place
  named.
- `REINO`: goes to the Modelo del Reino as lineage (the architecture
  record's [LINAJE-UTHA], which the Reino writes `[LINAJE: UTHA …]`).
  "Carried" means a Reino file carried it before Part H; "proposed" names
  where Part H placed it. The proposed moves were executed on 2026-10-06
  (Reino moves, below).
- `DROPPED`: dropped as a statement, because it is physics, a claim about
  people that cannot be proved, or ill-posed.

A row may carry more than one disposition, the first being the main one.
Rows are a reading (level 4); each cited result keeps its own level. Reino
files are named by their number under `modelo-del-reino/` (5.4 is
`05-ANEXOS/5.4-diagnostico-patologias.md`); reino-compacto is
`modelo-del-reino/reino-compacto.md`, and the MR-K cards are those of
`modelo-del-reino/projections/MR-P5-COMPANION-FORMAL-01.md`.

| # | UTHA v1.0 (§, p.) | Statement | Disposition | Where and why |
|---|---|---|---|---|
| H-01 | index header, p.7; abstract, p.3 | TECD (Law) → GTPA (Geometry) → UTHA (Instance); UTHA is GTPA's "Layer 4" Class A instance | `PART H`, `GTPA v2.0` | Definition H.1: one GTPA, a typed candidate sector (C0111), not admitted; TECD and its generator are not carried (GTPA v2 §0.4, Ch 0–1 row; §5) |
| H-02 | abstract §1, p.3; summary, p.7; §14.1, p.67 | Class A (plastic, human) is "the Optimal Strategy for Chaos"; the antifragile agent survives because of chaos | `PART H` | Conjecture H.13 holds and its rival H.12 fails (Result H.14): in Model H.10 a plastic law beats every fixed constitution at every switching rate; "optimal" is not shown (the best law of `𝒜` and the size of the gain are open); settled around it: CT-12, Results H.6–H.8, H.11 (b) |
| H-03 | abstract §1, p.3; §14.1, p.67 | Class B (`dΘ/dt = 0`, anchored) is optimal in static or ergodic environments and suffers "Brittle Fracture" in radical uncertainty | `PART H`, `GTPA v2.0`, `DROPPED` | static territory with a known rate: Class B optimal among all policies (Result H.11 (b)); in Model H.10, stationary and ergodic, Class B is not optimal among the laws of `𝒜` (Result H.14), so the ergodic half fails there; for each fixed constitution there is a bounded constant rate (`a ≡ kr² + 1`) that defeats it, while the raising law keeps every bounded territory (Result H.8 (a)); Class B gives coupling, not stability (CT-13); "brittle fracture" is materials physics |
| H-04 | abstract §1, p.4; summary, p.7 | where `grad(J)` changes faster than the relaxation time, plasticity is the only viable strategy, "the necessary Hamiltonian solution" | `PART H`, `DROPPED` | Result H.8 (a): without noise a raising law keeps every bounded territory at any speed of change, and no fixed constitution does; with noise its authority does not settle (H.8 (b)); the regime clause is H.13⁺, which holds in Model H.10 (Result H.14) but not as a regime: plasticity pays there at every switching rate; and, with "viable" read as finite cost, it is not the only viable strategy there, since every fixed gain in the stable set has finite cost (Result H.11 (a)); "Hamiltonian" not carried (U-11; §0.3) |
| H-05 | abstract §1, p.4 | high-temperature plasticity rewrites the objective (`dΘ/dt ≠ 0`) by Ricci flow in response to shock | `GTPA v2.0`, `PART H`, `DROPPED` | Ricci flow is Model 4.9's optional flow of a model metric, not of `Θ` (CO-04); a response law for `Θ` is declared (Model H.5 (ii), (iv)); noise is not a temperature (Definition 1.5) |
| H-06 | §1.1.1, p.14; abstract §2, p.4 | `V_identity = ½k_id‖q − q_self‖²_G`; the Self as a virtual attractor; `k_id` as "Ego Strength" | `REINO`, `GTPA v2.0` | carried: MR-K12 `[LINAJE: UTHA Cap.1 §1.1.1]`, also 0.1, 1.2, 4.2, 5.1 and reino-compacto; formally a declared potential (Model 4.5); ledger: identity as a fixed point is an analogy (C0020), C0017, C0018; human identity UNRESOLVED |
| H-07 | §1.1.2, p.15 | `F_total = −grad(J_survival) − grad(V_identity)`; willpower raises `k_id`; the natural drift is "Hamiltonian Flow" | `GTPA v2.0`, `REINO`, `DROPPED` | a sum of gradients is a gradient and an added potential is a declared model (Model 4.5; CT-08 (a)); willpower as stiffness carried as analogy (1.2-identidad `[LINAJE: UTHA L322 — ANALOGÍA …]`); "Hamiltonian" not carried (U-11; §0.3) |
| H-08 | §1.1.3, p.15 | `B_effective = B_biological · Sensitivity(q_self)`; attention creates a "Phantom Gradient" | `GTPA v2.0`, `REINO` | a multiplicative coupling is a declared `B` (Definition 2.1); `Ω = \|∇J_est\|²·Sensitivity` is a definition once `Sensitivity` is declared (Model 4.10); carried: reino-compacto, 1.2, 5.1 `[LINAJE: UTHA Cap.1 §1.1.3, sin veredicto: T-11]`; 5.6 F37 |
| H-09 | §1.2–§1.2.1, p.16; abstract §2 | Axiom of Federalism; Kuramoto subsystems; dissociation for `K < K_critical`, agency above | `REINO`, `DROPPED` | carried: MR-K13 `[LINAJE: UTHA Cap.1 §1.2]` (phase toy), also 3.7, 4.1, 4.3, 5.1, 5.2, 5.3, 5.5, reino-compacto; 5.6 P2 (now pointing to this annex); the Kuramoto transition is a standard fact outside GTPA; dissociation and agency as states of a person: claims about people |
| H-10 | §1.2.2, p.17 | an Arbitration Core (mapped to the ACC) raises `K` above `K_critical`; `P_metabolic ~ K²` | `REINO`, `DROPPED` | carried: `P_coupling ~ K²` in reino-compacto, 3.6, 5.1 `[LINAJE: UTHA Cap.1 §1.2.2]`; 5.6 F37; the ACC mapping is a claim about people (§0.1); metabolic power is physics |
| H-11 | §1.2.3, pp.17–18 | "Aliasing Theorem": the cortex (~40 Hz) oversamples the soma (~0.05 Hz); anxiety is aliasing noise; calm is a low-pass filter | `DROPPED`, `REINO` | no sampling model is declared; the frequencies and the anxiety reading are claims about people; carried as lineage and analogy: 5.4 D.2, 5.1, reino-compacto `[LINAJE: UTHA Cap.1 §1.2.3]` |
| H-12 | §1.3–§1.3.2, pp.18–19 | `P_sim ~ β_eff N³`; recursion saturates at `L_max ~ 2–3` on ~20 W; the opacity of the Self is a hardware safety feature | `GTPA v2.0`, `REINO` | dropped as law: the cubic barrier fails (D-06), the resolution capacity fails (D-07), Thm 2.1 is ill-posed (D-05), opacity as law is ill-posed (D-03); opacity kept as a declared proxy (Model 4.10); ledger REJECTED C0016, C0019, C0021; `L_max` stays illustrative in the Reino (5.6 D5; reino-compacto `[LINAJE: UTHA §1.3.2; ilustrativo, no medido]`; also 0.1, 3.4, 5.1) |
| H-13 | abstract §2, p.4 | willpower is the metabolic work that holds a phase-locked state (`K > K_critical`) | `DROPPED` | ill-posed: UTHA defines willpower in three incompatible ways (abstract §2; §1.1.2, raising `k_id`; §6.1, impedance inversion); metabolic work is physics |
| H-14 | §2.1.1, p.20; abstract §4, p.5 | perception as frequency tuning; at resonance reactive power → 0; understanding as conjugate impedances; a true belief as minimum dissipation | `GTPA v2.0`, `REINO` | fails: at a mode's frequency the minimum is the damping (B-08; EG-04.1); `Z` is a fixed matrix, not a frequency response; "equal frequencies" is ill-posed (CO-07; EG-04.2); survival is no proof of truth (D-04); kept as an [MR] reading (3.1; 5.2 `[LINAJE: UTHA Cap.2 §2.1]`) |
| H-15 | §2.2.1, p.21; index §2.2 | `P_total = P_defense + P_repair + P_external`, finite and strictly conserved, mutually exclusive modes | `PART H`, `REINO`, `DROPPED` | Model H.9 (declared three-part budget; EG-07.c); carried: MR-K05 `[LINAJE: UTHA Cap.2 §2.2.1]`, also 0.1, 4.3, 5.1, 5.2, 5.5, reino-compacto; strict conservation of metabolic power is physics |
| H-16 | §2.2.2, pp.21–22 | `Prob(Danger)` gates the current between defence and repair; `ΔP_repair = −ΔP_defense`; damped relaxation; placebo and nocebo | `PART H`, `REINO`, `DROPPED` | the reallocation is arithmetic in Model H.9; the gate is carried as lineage (5.1, reino-compacto `[LINAJE: UTHA Cap.2 §2.2.1 y §2.2.2]`); placebo, the gate's "mass" and its damped curve are claims about people and physics |
| H-17 | §2.3.1, p.22 | Law of Narrative Continuity: the internal manifold must stay connected and simply connected; a causal gap is a puncture (dissociation, psychosis) | `DROPPED`, `REINO` (proposed) | ill-posed: no internal manifold with that topology is declared; ledger REJECTED C0016, C0019; proposed: 3.3-artista §4 (Confabulación) |
| H-18 | §2.3.2, p.22 | `Cost(Continuity_Break) >> Cost(Factual_Error)`; the interpreter confabulates | `DROPPED`, `REINO` (proposed) | a claim about people with no model; in a declared model a miscalibrated self-model can make the decision worse (CONS-08; Result H.4); proposed as H-17 |
| H-19 | §3.1.1, p.24 | `β_eff = β_min·Z`, `β_min = k_B T ln 2`; `Z → 1` is "superconducting"; `Z` grows exponentially with `‖ε‖`; ego depletion as inefficiency | `GTPA v2.0`, `REINO` | the Landauer floor is dropped with the physics (Ax 4.1, Def 4.1; §5); `β` is a declared weight (Definition 2.9); `Z ⪰ λ_effort I` is a matrix (Definition 2.4), so the product needs a declared scalar reading (5.6 D6); carried literally: 5.1, 5.2, 5.5, reino-compacto `[LINAJE: UTHA Cap.3 §3.1.1, literal; sin veredicto, T-11]`, also 0.0, 4.2 |
| H-20 | §3.2.1, p.25 | `dτ/dt = k‖dState/dt‖`; time dilates in danger and collapses in flow | `DROPPED`, `REINO` (proposed) | the base has no clock (Definition 1.5; U-13 (c)); the phenomenology is a claim about people; proposed: 2.3 §3 (Relatividad Temporal) |
| H-21 | §3.3.1, p.26 | `P(Survival_t) = exp(−∫_0^t h)`, with `h` depending on `Σ_env` | `DROPPED` | a standard identity of survival analysis, outside GTPA; a human hazard rate is an empirical claim; no GTPA object is needed (CT-15's discounted compensation is tangential) |
| H-22 | §3.3.2, Thm 3.1, p.27 | hyperbolic discounting is the correct Bayesian response to a non-ergodic environment | `DROPPED` | ill-posed as written: no proof, and the hazard's uncertainty is not typed; it could re-enter as a declared model with a proof (a known route is an uncertain constant hazard, Sozou 1998: a pointer, not checked here); the horizon stays a declared parameter (Model 4.8) |
| H-23 | §4.1.1, p.28 | flow: `F_correction → 0`, `Z → 1`, `β_eff → β_min`, subjective time collapses, the Self goes offline; mastery reshapes `G_model` | `GTPA v2.0`, `REINO` | zero demand gives zero action (Result 2.5); `u = 0` recovers the base exactly (Definition 2.1); "`Z → 1`" fails (`Z ⪰ λ_effort I`; B-08); reshaping a metric is the optional Model 4.9; carried: 4.1 (`Z → 1` as [MR]), MR-K15 and 5.6 D7 (Mode I) |
| H-24 | §4.2.1, p.29 | "Zombie Mode": the Arbitration Core runs Mode I ~95% of the time; routine in Mode II would exceed `P_max` | `DROPPED`, `REINO` | an empirical claim about people; the regime is carried with Mode I (MR-K15 `[LINAJE: UTHA §3 Mode I-III]`; 5.6 D7) |
| H-25 | §4.2.2, Thm 4.1, p.30 | `Logic = Projection(Intuition) + ε_quantization` (`d ~ 10⁵ → 1`); trusting the gut is physically rational | `GTPA v2.0`, `PART H`, `DROPPED` | kernel: a lower-dimensional continuous proxy merges states (Model 4.10; D-03); exact code losses in declared models (MEM-2–MEM-4; Result H.4); the dimensions and the "gut" claim are claims about people |
| H-26 | §5.1, p.31 | addiction: reward decouples from survival; a dissipative vortex; past an "event horizon" escape needs external energy | `GTPA v2.0`, `REINO`, `DROPPED` | without noise, leaving a well needs added control (CT-08 (b), Model 4.5); with noise, the first-order base leaves the declared well of Model 4.5 without control, the mean time spent in it growing like `e^{ΔJ/ε}` on the logarithmic scale, `ε ln E[τ_D] → ΔJ` as `ε → 0` (Model 4.5, since v2.2; AB-5 (b); U-13), so its kernel, escape needs added control, fails on the noisy base; a vortex on the base needs `A` or a mobility that does not commute with the Hessian (CT-08 (a), (c)); internal error → 0 with external divergence is CT-12 (b); carried: 5.4 `[LINAJE: UTHA §5.1]`, also 3.7, 5.1, 5.2, reino-compacto; ATP and the horizon are physics |
| H-27 | §5.2, p.32 | compulsion is a stable limit cycle; a low signal-to-noise ratio keeps the stop signal below threshold | `GTPA v2.0`, `REINO`, `DROPPED` | without noise and with `A = 0`, `J` decreases strictly wherever `G∇J ≠ 0`, so the base has no nonconstant periodic orbit (from U-04; cycles need `A`); a stopping rule is declared (Def 10.3; Model 4.7); carried: 5.4 `[LINAJE: UTHA §5.2]`; serotonin is a claim about people |
| H-28 | §5.3, pp.33–34 | ludomania: chasing reward prediction error, not value; a hijacked Genesis Operator pursuing `dK/dt` in noise | `REINO`, `GTPA v2.0`, `DROPPED` | carried: 5.4 `[LINAJE: UTHA §5.3]`; Kolmogorov complexity is not computable, so a model declares a measurable substitute (Model 4.10); the RPE reading is a claim about people |
| H-29 | §6.1.1, p.35; App A.1, p.71 | `u_opt = Z⁻¹F_wish` with `Z ~ BᵀB`; an ill-conditioned `B` makes `Z⁻¹` huge | `GTPA v2.0`, `REINO` | replaced by the control law `u* = Z⁻¹BᵀG_regF_req`, `Z = BᵀG_regB + λ_effort I` (Definition 2.4, Result 2.5; CO-01, CT-05); UTHA's form mismatches dimensions unless `k = n` and omits `λ_effort`; v1.2's printed forms fail (EG-02.1, EG-03.8); carried: MR-K09 `[LINAJE: UTHA Cap.6 §6.1.1]`, also 5.1, 5.2, reino-compacto |
| H-30 | §6.1.2, p.36 | tuning protocol: minimize `‖Z(ω)‖`; at resonance reactive impedance drops to zero; tap the pendulum at the apex | `GTPA v2.0`, `REINO` | fails: the minimum is the damping, and `Z` has no frequency (B-08; EG-04.1); the "pause" has a model form: no interval of zero action under quadratic effort (CT-06), push, zero, reverse under an L1 cost with a cap (CT-07; Model 4.4); carried as analogy in MR-K09 |
| H-31 | §6.2.1, p.37; abstract Mode II, p.5 | ego depletion: `B` loses rank, `det Z → 0`, `u` diverges, cost → ∞ | `GTPA v2.0`, `REINO` | fails: `Z ⪰ λ_effort I` is never singular and `\|u*\| ≤ \|BᵀG_regF_req\|/λ_effort` (Result 2.5; §5; EG-02.1, EG-03.8); without `λ_effort` the least-norm solution is finite (Result 2.6); carried with this correction: 5.4 D.1 `[LINAJE: UTHA §6.2]`, MR-K09 |
| H-32 | §6.2.2, p.37 | thermal fuse: if cost > `P_max`, a hard interrupt sets `u → 0` and reverts to Mode I; diets fail at night | `PART H`, `REINO`, `DROPPED` | the declared brake of Model H.5 (iii); in Model 4.7 it feeds the constitution's drift (Result H.7; EG-06.b); Def 10.3 is a declared rule with no safety guarantee (Model 4.7); carried: 5.4 D.1 `[LINAJE: UTHA §6.2.2]`; diets and the prefrontal cortex are claims about people |
| H-33 | §7.1, pp.39–40 | `T_soc ~ Σ M_cog v vᵀ`; the hero senses social curvature (`‖grad V_social‖ >> ‖grad V_survival‖`) and blows as a fuse that lowers collective entropy | `GTPA v2.0`, `REINO`, `DROPPED` | `T_soc` is ill-posed (EG-03.10); `M_cog` is not a mass (EG-02.4); a social term is a declared potential (Model 4.5); `T_soc` carried (5.1, 5.2, 5.5 `[LINAJE: UTHA Cap.7 §7.1.1]`); heroism proposed: 4.4-mundo-exterior; entropy and the fuse are physics |
| H-34 | §7.2, p.41 | faith: at `grad(J) ~ 0`, `F_net = 0 ⇒ dq/dt = 0` (Buridan); a virtual target creates a gradient as a metabolic loan, repaid if a real gradient is found | `GTPA v2.0`, `REINO` (proposed) | the deadlock fails on the noisy base, where noise moves the state (U-05, U-06); only the noiseless base stops at critical points (U-04); a virtual target is a declared demand or potential (Definitions 2.1, 2.4; Model 4.5); acting in order to learn: Model 4.11, ACT-1–ACT-4 (Result H.4); the loan is a Reino hypothesis (architecture record) not carried before Part H; proposed: 1.1-rol-del-soberano §2 |
| H-35 | §8.1.1, p.42 | `J_expansion = Minimize(E_pred) + Maximize(dK(Stream)/dt)`; boredom triggers a risk injection | `GTPA v2.0`, `REINO`, `DROPPED` | ill-posed as written (a minimum and a maximum with no weight); `K` is not computable (Model 4.10; Constraint 11.1 kept as a declared model); dimensions are fixed (Definition 1.2); carried: 5.2, 5.4 `[LINAJE: UTHA Cap.8 §8.1]` |
| H-36 | §8.1.2, p.43 | `Cost_Inflation ≈ β_eff((N+1)³ − N³) ≈ 3β_eff N²`; stress kills curiosity | `GTPA v2.0`, `REINO` | the premise fails (no cubic law: D-06; §5); the arithmetic `(N+1)³ − N³ = 3N² + 3N + 1` is right (level 2); the Reino keeps a fenced cubic reading (decision O-1; MR-K05; 3.4, 4.3) |
| H-37 | §8.2, p.44 | play is a subsidized state, `Γ_risk → 0`; `Cost_Play_Total = Cost_Internal + Cost_External(Sponsor)` | `REINO` (proposed) | no GTPA object (Model 4.10's budget is tangential); proposed: 4.1-jardines §B (Juego Puro) |
| H-38 | §8.3, pp.44–45 | sublimation: `G_external = Project(G_internal_chaos)` stabilizes `G_model` | `REINO` | carried: 5.2 `[LINAJE: UTHA §8.3]` (5.1, 5.4, 5.5 also name it); no GTPA object (an agent boundary is a declared rule, Model 4.10) |
| H-39 | §9.1.1, p.46 | sleep: REM injects `T_info` to escape local minima (`B → 0`); slow-wave sleep minimizes `E_pred + λ·Complexity` | `GTPA v2.0`, `REINO`, `DROPPED` | noise-driven exit times (U-13); a noise schedule is declared and lags (Definition 2.9; B-09); `B → 0` is the ablation (Definition 2.1); complexity is a declared measure (Model 4.10); carried: 2.3, 4.1 `[LINAJE: UTHA §9.1.1]`; `T_info` is not a temperature; the biology is a claim about people |
| H-40 | §9.2, p.47 | awe: `Scale(O) >> Scale(I)` collapses the recursive stack to L0 and resets `W_ego` to zero | `REINO` (proposed), `DROPPED` | the recursion-depth premise falls (D-06, D-07; H-12); 1.2-identidad already cites `W_ego` (UTHA §9.2) as nearest lineage; proposed there |
| H-41 | §9.3, p.48 | grief: Ricci flow around a deleted attractor; `J_grief = ∫(β‖dG/dt‖² + α‖PE‖)`; an exponential decay is optimal | `GTPA v2.0`, `REINO` (proposed), `DROPPED` | Ricci flow is the optional Model 4.9 (CO-02 (c), CO-03); it can end in finite time and does not flatten in general (CO-06); `J_grief` is ill-posed (`PE` is not a declared function of `G`) and its exponential optimum is not derived; grief stays in the Reino (architecture record): 4.3-taller (Dique Seco) mentioned "proceso de duelo" without a tag; proposed there (tagged on 2026-10-06) |
| H-42 | §10.1.1, p.50 | trauma: `g_rr ~ 1/(‖q − q_trauma‖ − R_s)`; infinite geodesic distance at a "Schwarzschild Radius"; flashbacks frozen at `t = 0`; dissociation as lensing | `DROPPED`, `REINO` | a physics analogy (CLOSED); and the printed metric gives a finite distance, `2√r_0` from `R_s` to `R_s + r_0` (level 2), so "infinite distance" does not follow (divergence needs `g_rr ~ (r − R_s)⁻²`); carried literally: 3.7, 5.1, 5.4, reino-compacto `[LINAJE: UTHA §10.1]`; a note was proposed (added on 2026-10-06, except in 3.7) |
| H-43 | §10.1.2, pp.50–51 | topological hysteresis: `Work_Healing >> Work_Damage`; healing is Ricci flow, driven by therapy, back to a Euclidean baseline | `GTPA v2.0`, `REINO` | Ricci flow does not relax to a flat metric in general (CO-06); exit times are asymmetric (U-13); the work inequality has no object; v1.2's hysteresis is another object (EG-05.c, lab HOLD); carried: 4.3, 5.1, 5.4 `[LINAJE: … UTHA §10.1.2]` |
| H-44 | §10.2.1, Thm 10.1, p.51 | Noether: a vetoed impulse cannot vanish (constraint forces do no work) and turns into `L_spin`, the Shadow | `GTPA v2.0`, `REINO` | fails: momentum is dropped with the physics (§5; U-11); conservation is a condition, not a default (U-14); in a damped declared model `Ψ` decreases at rate `ζ\|ẋ\|²` (CT-08 (b)); `u = 0` removes a drift term and recovers the base exactly (Definition 2.1): it is not a constraint force; carried: 0.1, 3.7, 5.1, 5.4, reino-compacto `[LINAJE: UTHA §10.2]` |
| H-45 | §10.2.2, p.52 | psychic torque `τ_shadow = r × F_repressed`: precession (slips), projection (tidal locking onto a scapegoat), integration | `DROPPED`, `REINO` | physics and claims about people; carried literally: 5.1 `[LINAJE: UTHA Cap.10 §10.2.1 y §10.2.2, literal]` |
| H-46 | §11.1.1, Ax 11.1, p.54; abstract §5 | language as an ADC, `s = Quantize(Project(q))`; `f_speech << 2·BW_thought`, so aliasing and `ε_quant` are irreducible | `GTPA v2.0`, `PART H`, `REINO`, `DROPPED` | kernel: Model 4.10's opacity; exact code losses (MEM-2–MEM-4; Result H.4); the numbers (10¹⁴ synapses, 39 bit/s) are empirical; carried: 3.6, 5.1, 5.2, reino-compacto `[LINAJE: UTHA Cap.11 §11.1]`, with the numbers marked as external data |
| H-47 | §11.1.2, p.55 | `v_received = Parallel_Transport(v_sent, G_i -> G_j)`: meaning rotates with the difference in curvature | `DROPPED`, `REINO` (proposed) | ill-typed: parallel transport runs inside one connection, not between two metrics; in `R^n` with a constant metric it is the identity (CROSSWALK §3, Ax 9.1); proposed: 3.6 §3 |
| H-48 | §11.2, pp.55–56; abstract §5 | ritual as forced oscillation: entrainment `ν_i → ν_driver`, Hebbian alignment of `G_model`, zero quantization noise | `REINO`, `DROPPED` | ritual stays in the Reino (architecture record): carried as an analog bypass in 3.6, 5.1, reino-compacto `[LINAJE: UTHA Cap.11 §11.1 y §11.2.1]`; entrainment by a phase that does not respond is a standard fact, worked for a declared pair in Model 4.6; "zero quantization noise" is a claim |
| H-49 | §11.3, pp.56–57 | laughter is a broadcast cooling signal, `d(T_social)/dt << 0` | `DROPPED`, `REINO` (proposed) | physics (a temperature) and a claim about people; proposed: 3.6 §3 |
| H-50 | §12.1.1, p.58 | Curvature Transfer Law `R_B(X) ~ coupling_coeff · R_A(X)`: desire is induced | `REINO`, `GTPA v2.0` | carried: 5.2 `[LINAJE: UTHA Cap.12 §12.1]`; an influence term is a declared potential (Model 4.5) |
| H-51 | §12.1.2, Ax 12.1, p.59; abstract §5 | love = parallel cores and orthogonal actions; `Vol_pair = Vol_A ∧ Vol_B`; the dyad uses the cubic law | `GTPA v2.0`, `REINO` | at a fixed total the effort is least when the intents are equal (CT-09); full correction needs intents that positively span, so some pair with `C_ij < 0` (CT-10), and an orthogonal pair does not positively span; the cubic leverage fails (D-06); the Reino has reopened the question (5.6 P10) |
| H-52 | §12.2.1, pp.58–59 | Social Zeno Effect: being observed collapses drift into a persona eigenstate | `DROPPED`, `REINO` | quantum physics is CLOSED; ledger: a mask may be described as a second-order model of how another agent models the focal agent (C0022, ADMITTED MET); carried: 5.2 `[LINAJE: UTHA Cap.12 §12.2]` |
| H-53 | §12.2.2, p.60; App A.4, p.73 | `W_social = T_info · D_KL(P‖Q)`; the introvert's tax; privacy as cooling; burnout under total observation | `REINO`, `DROPPED` | carried: MR-K17 `[ANALOGÍA; LINAJE: UTHA Cap.12 §12.2.2]`, also 0.1, 3.6, 5.1, 5.2, 5.4; a rival form on HOLD: mask cost proportional to the squared mismatch (C0023, EMP-HYP); `D_KL ≥ 0` is standard; `T_info` is not a temperature (Definition 2.9); introversion and burnout are claims about people |
| H-54 | §13.1, Thm 13.1, p.62 | `P_total = Σ β_eff dim(M_j)³ ≤ P_max` gives `N_max ≈ 150`; out-group agents compressed to scalars | `GTPA v2.0`, `DROPPED` | the derivation fails (D-06, D-07); the largest affordable size is the inversion of a declared cost (Model 4.10; D-05); 150 is an empirical input, not a result; dehumanization is a claim about people |
| H-55 | §13.2, Mech. 13.1, pp.63–64 | the scapegoat: all project their shadow momentum onto one victim; its elimination drops `S_total` discontinuously | `DROPPED` | physics (momentum, entropy) and a claim about groups; no Reino home is proposed (it would read harm as a function) |
| H-56 | §13.3, p.64 | cruelty as an entropy pump: `dS_victim/dt >>> 0` cools the sadist | `DROPPED` | physics and a claim about people; no Reino home is proposed (same reason) |
| H-57 | §13.4, Def 13.1, p.64 | forgiveness as active damping, `W_forgive = ½ m v_attack²` | `DROPPED`, `REINO` (proposed) | mass and kinetic energy are dropped (§5; EG-02.4); declared damping is CT-08 (b); the notes' forgiveness reading (LA-17) stays separate; proposed: 3.6 §3 |
| H-58 | §13.5, p.65; abstract §5 | Kuramoto social phases: gas (`K < K_c`), crystal (`K → ∞`, `C_ij → 1`, zero resilience), fluid (`K ≈ K_c`, an excited state) | `GTPA v2.0`, `REINO` | formal analog: full coherence gives one ray and a blind spot (CT-10); the maximizers of Eff·Res lie below full coherence under a sufficient condition (CT-11); v1.2's Thm 9.2, 9.3 ill-posed and "shatters instantly" withdrawn (EG-03.11, EG-03.2; §5); `K_c` is a standard fact outside GTPA; `T_social` is physics; carried: 4.4, 5.1, 5.2, 5.6, reino-compacto `[LINAJE: UTHA Cap.13 §13.5]` |
| H-59 | §14.1, Mech. 14.1, pp.67–68; index, p.13; App A.2, p.72 | the Class A agent is a thermodynamic diode that harvests plastic work and maximizes the Rectification Ratio `η_rect` | `DROPPED` | physics; and ill-posed: `η_rect` has three incompatible definitions (`Work_Absorbed / Entropy_Generated`, p.13; `Work_Absorbed_from_Stress / Structural_Complexity_Generated`, p.68; `W_absorbed / K_generated`, p.72) |
| H-60 | §14.2, Ax 14.1, p.68 | Darwinian in hardware, Lamarckian in topology: artifacts impose `G_child → G_template` | `DROPPED`, `REINO` (proposed) | no object; a claim about evolution; proposed: 4.2-gran-obra |
| H-61 | §14.3.1, p.69; abstract | `d(S_environment)/dt ≥ k_dissipation · d(K_internal)/dt`: intelligence must export disorder | `DROPPED` | thermodynamics is CLOSED; `K` is not computable (Model 4.10) |
| H-62 | abstract, p.3 | one variational principle: maximize `η_rect` subject to the Entropy Exclusion Principle | `DROPPED` | ill-posed (H-59, H-61); a different error from v1.2's "maximizing" `S_total` (an erratum, CT-12 (e)) |
| H-63 | abstract §3, p.4; App A.3, p.72 | Mode I: `F_net ≈ 0`, `Z(ω) → 1`, `u = 0`, `dq/dt = X_H(q)` (pure Hamiltonian drift), ~95% of existence | `GTPA v2.0`, `PART H`, `REINO` | `u = 0` is the ablation, which recovers the base exactly (Definition 2.1; C0107); the drift is `(A − G)∇J` with noise, not `X_H` (§0.3; U-11); `Z(ω) → 1` fails (B-08); the brake of Model H.5 (iii) is this ablation on an interval; carried: MR-K15, 5.6 D7 `[LINAJE: UTHA §3, Modos I–III]` |
| H-64 | abstract §3, p.5; App A.3, p.73 | Mode II: `Bu = F_wish`, `u_opt = Z⁻¹F_wish` by SVD, cost `∫β_eff‖u‖²`; `det Z → 0` trips the fuse | `GTPA v2.0`, `REINO` | the law, the effort metric and the SVD: Definition 2.4, Results 2.5, 2.6; the singularity fails (Result 2.5); the fuse is a declared rule (Def 10.3; Model H.5 (iii)); carried: MR-K09, MR-K15 |
| H-65 | abstract §3, p.5; App A.3, p.73 | Mode III: inflation `M_new = M_old ⊕ R¹`, `P_inflation ~ β_eff N³`, Ricci flow `dG/dt = −2R`, rectification `ΔG = η_rect ∫F_shock·dq` | `GTPA v2.0`, `REINO`, `DROPPED` | the cubic cost fails (D-06); Ricci flow is the optional Model 4.9; inflation has no object (dimensions are fixed, Definition 1.2); rectification is ill-posed (H-59); carried: MR-K15, 5.6 D7 |
| H-66 | App A.1–A.2, pp.71–72 | glossary: `q`, `p`, `G`, `B(q)`, `Z ≈ BᵀGB`, `T_soc`; `β_eff`, `β_min = k_B T ln 2`, `K_couple`, `K_comp`, `η_rect`, `T_info` (a temperature), `D_met = P_reactive`, `τ_soma`; with physical units | `GTPA v2.0`, `DROPPED` | `q`: the base state (U-01); `p`: not carried (U-11); `G`: the mobility, a model metric is `h` (§0.3); `B`: Definition 2.1; `Z`: Definition 2.4, with `+ λ_effort I`; `T_soc`: ill-posed (EG-03.10); `β_eff`, `β_min`: dropped (`β` a declared weight); `K_couple`: Reino (MR-K13); `K_comp`: Model 4.10; `η_rect`: dropped (H-59); `T_info`: the schedule `ε_cog(t)`, not a temperature (Definition 2.9; B-09); `D_met`: a declared mismatch cost (Model 4.1; C0005); `τ_soma`: no object; units: none (U-01) |
| H-67 | App A.4, p.73 | Kuramoto synchronization; `Vol_pair = Vol_A ∧ Vol_B`; the KL tax `W_social = T_info Σ P log(P/Q)` | `REINO`, `GTPA v2.0` | as H-09, H-51 and H-53: MR-K13, MR-K17, 3.6 `[LINAJE: UTHA glosario A.2/A.4]`; Model 4.6 |
| H-68 | abstract, conclusion, p.6; §14.3.2, pp.69–70 | human "flaws" are safety valves and rectification circuits; humans are antifragile phase-transition engines and the most expensive objects in the universe | `REINO` (proposed), `DROPPED` | non-formal surplus (architecture record): proposed: 0.0-manifiesto; "the most expensive objects" and the heat death are physics |

Counts. Each tag is counted once per row that carries it: `PART H` 11,
`GTPA v2.0` 35, `REINO` 52 (40 carried, 12 proposed), `DROPPED` 45. By the
first disposition of each row: 7, 29, 12 and 20. Eight rows are dropped with
nothing else (H-13, H-21, H-22, H-55, H-56, H-59, H-61, H-62).

**Reino moves, executed on 2026-10-06.** The moves that this annex
proposed were made in `modelo-del-reino/` on 2026-10-06 (research
`22058b5`, merged at `6c0d41a`), for the theory lead and before the v2.1
release. They are text edits only: lineage tags and notes were added, and
nothing was removed or renumbered. Each locator is UTHA v1.0's section and
page (H.0.1). One independent read of the edits found 1 real error (an
overstated status) and 4 minor points, all fixed; not re-read. The Reino
keeps its own register of the moves in the section «Parte H de GTPA v2.1 —
movimientos aplicados» of `05-ANEXOS/5.6-pendientes-teoricos.md`. Where
they landed:

1. New lineage tags, for UTHA statements that the Reino used without a tag
   or not at all:
    - faith (H-34): 01-SOBERANO/1.1-rol-del-soberano.md §2.B (the Freno), a
      new entry, `[LINAJE: UTHA Cap.7 §7.2, p.41] [HIPÓTESIS]`;
    - grief (H-41): 04-ESPACIOS/4.3-taller.md §2 (Dique Seco), on
      "proceso de duelo", `[LINAJE: UTHA Cap.9 §9.3, p.48] [HIPÓTESIS]`;
    - play (H-37): 04-ESPACIOS/4.1-jardines.md §3.B (Juego Puro), a new
      sentence, `[LINAJE: UTHA Cap.8 §8.2, p.44] [ANALOGÍA]`;
    - awe (H-40): 01-SOBERANO/1.2-identidad.md §5.B (Parpadeo del Ego), a
      new entry, `[LINAJE: UTHA Cap.9 §9.2, p.47] [ANALOGÍA]`;
    - heroism (H-33): 04-ESPACIOS/4.4-mundo-exterior.md §2, a new entry,
      `[LINAJE: UTHA Cap.7 §7.1, pp.39–40] [ANALOGÍA]`;
    - narrative continuity and confabulation (H-17, H-18):
      03-CONSEJO/3.3-artista.md §4, a new sentence,
      `[LINAJE: UTHA Cap.2 §2.3, p.22] [ANALOGÍA]`;
    - subjective time (H-20): 02-TERRITORIO/2.3-cronobiologia-y-tiempo.md §3,
      a new sentence, `[LINAJE: UTHA Cap.3 §3.2.1, p.25] [ANALOGÍA]`;
    - misunderstanding as a metric mismatch, laughter and forgiveness (H-47,
      H-49, H-57): 03-CONSEJO/3.6-embajador.md §3, a new entry among the
      lineage pieces,
      `[LINAJE: UTHA Cap.11 §11.1.2, p.55, §11.3, pp.56–57; Cap.13 §13.4, p.64] [ANALOGÍA]`;
    - the extended phenotype (H-60): 04-ESPACIOS/4.2-gran-obra.md §2, a new
      sentence, `[LINAJE: UTHA Cap.14 §14.2, p.68] [ANALOGÍA]`;
    - the conclusions (H-68): 00-FUNDAMENTOS/0.0-manifiesto.md §6, item 3,
      a new sentence, `[LINAJE: UTHA, conclusión, p.6] [HIPÓTESIS]`.
2. Notes on lineage the Reino already carried, each dated 2026-10-06:
    - trauma (H-42), in 5.1 §D.5, 5.4 §C.1 and reino-compacto §8: the
      printed metric gives a finite distance (`2√r_0`), so the "infinite
      distance" is not in the formula. In 3.7 the UTHA §10.1 lineage tags a
      passage that does not speak of distance, and it has no note;
    - the thermal fuse and the Freno (H-32), in 5.4 §D.1 and 1.1 §2.B: in
      the declared Model 4.7, holding `u = 0` feeds the constitution's drift
      and, held long enough, turns recovery into collapse (Result H.7);
    - the three-part budget (H-15, H-16), in 5.1 §D.9 and reino-compacto §8:
      Model H.9 is its declared form; strict conservation is not carried;
      the source is UTHA v1.0 p.21. The card MR-K05 was not touched;
    - 5.6 P2 ("Parte H de UTHA", T-11) now points to this annex.
3. Nothing in the Reino was removed. The scapegoat and cruelty readings
   (H-55, H-56) are not in the Reino and were not brought into it.

## Annex. Errata = `CROSSWALK-v1.2.md`

The errata annex of GTPA v2 is `gtpa-v2/CROSSWALK-v1.2.md`, cited, not
copied. §1 answers the 29 (+2) questions on v1.2 in 34 verdict rows (16
`ILL_POSED_AS_WRITTEN`, 15 `FAILS_WITH_COUNTEREXAMPLE`, 3
`HOLDS_UNDER_STATED_HYPOTHESES`) plus one convention row, each with its check
level; §2 is the v1.2 proof inventory; §3 gives each of the 71 numbered v1.2
statements its disposition; §4 gives short verdicts D-01..D-10 to the twelve
statements that no question asked.

## References

The proofs cited here carry their references in the block files: UFD §9,
Block B §6, Block C theorems §6, Block C objects §6 and the crosswalk's
"References and sources for §3 and §4". Cited directly in the core
(§0–§5):

- M. Li, P. Vitányi, *An Introduction to Kolmogorov Complexity and Its
  Applications*, 3rd ed., Springer, 2008 — §2.3.
- A. Hatcher, *Algebraic Topology*, Cambridge University Press, 2002 — §2.B.
- S. H. Strogatz, *Nonlinear Dynamics and Chaos*, 2nd ed., Westview Press,
  2015 — §9.3; §4.5 and §8.6 for Model 4.6 (§4.5, "Fireflies", checked
  against the book's table of contents on 2026-10-13; §8.6 not checked).
- I. Karatzas, S. E. Shreve, *Brownian Motion and Stochastic Calculus*, 2nd
  ed., Springer, 1991 — Thm 5.2.5.
- S. Karlin, H. M. Taylor, *A Second Course in Stochastic Processes*,
  Academic Press, 1981 — ch. 15 ("Diffusion Processes"; the chapter title
  checked on 2026-10-13, the section not given).
- A. Wald, "On cumulative sums of random variables", *Annals of
  Mathematical Statistics* 15 (1944), 283–296 (doi:10.1214/aoms/1177731235;
  its bibliographic record checked on 2026-11-08).
- R. S. Chhikara, J. L. Folks, *The Inverse Gaussian Distribution: Theory,
  Methodology, and Applications*, Marcel Dekker, 1989 — ch. 2–3 (ch. 3,
  "Genesis", opens with "First Passage Time in a Wiener Process"; the
  chapter and section titles from a bookseller's table of contents on
  2026-11-08, not checked against the book; some catalogues give 1988).
- N. Berglund, "Kramers' law: validity, derivations and generalisations",
  *Markov Processes and Related Fields* 19 (2013), 459–490
  (arXiv:1106.5799; its bibliographic record checked on 2026-10-13, and
  eqs. (1.8), (3.15) against that arXiv version on 2026-10-14).
- K. J. Åström, B. Wittenmark, *Adaptive Control*, 2nd ed., Addison-Wesley,
  1995.
- W. M. Wonham, "Some applications of stochastic differential equations to
  optimal nonlinear filtering", *J. SIAM Control Ser. A* 2 (1965), 347–369.
- R. S. Liptser, A. N. Shiryaev, *Statistics of Random Processes I: General
  Theory*, 2nd ed., Springer, 2001 — ch. 9.

Cited directly in Part H:

- P. Billingsley, *Convergence of Probability Measures*, 2nd ed., Wiley,
  1999 — Thm 1.2 and its proof (a finite measure on a metric space is
  determined by its integrals of bounded Lipschitz functions; used in
  Result H.14).
- X. Mao, C. Yuan, *Stochastic Differential Equations with Markovian
  Switching*, Imperial College Press, 2006 — Ch. 1 (the generalized Itô
  formula for a diffusion whose coefficients switch with a Markov chain;
  used in Result H.14; the theorem number was not checked here).
- D. Revuz, M. Yor, *Continuous Martingales and Brownian Motion*, 3rd ed.,
  Springer, 1999 — Ch. IV, Prop. 1.26 (a continuous local martingale converges
  on `{⟨M⟩_∞ < ∞}`).
- H. K. Khalil, *Nonlinear Systems*, 3rd ed., Prentice Hall, 2002 — Lemma 8.2
  (Barbalat's lemma).
- P. D. Sozou, "On hyperbolic discounting and uncertain hazard rates",
  *Proc. R. Soc. Lond. B* 265 (1998), 2015–2020 — a pointer for H-22 only,
  not checked here (level 4).

Research notes used here (revisable notes, not part of this text and not
ledger claims): `gtpa-v2/notas/informacion-y-margen-de-decision.md`, §§1–4
(delivered at `85d5b4bc36548ada44e1a06eb10495d0dc79fcfd`), for Model 4.11;
`gtpa-v2/notas/libre-albedrio.md`, §§6–7 (delivered at
`5379e72072eb4911398284ef62a257a611c012d9`), for the additions after
Definition 2.1 and Result 2.5; `gtpa-v2/notas/asociacion-potencial-y-vida.md`
(delivered at `af5cf3fc96258a2902bbeddcb28b3dde2e1af352`, adjudicated on
2026-10-05), for the research-note paragraph at the end of §4. For the
additions of 2026-10-13, each adjudicated result by result by an independent
AI context (record: `handoffs/integration/2026-10-13-v2.2-adjudicacion.md`)
and read at research `1be97970c69f37f820666a5383742849c25f66fd`:
`gtpa-v2/notas/reflexiones/disenar-el-terreno.md`, TER-1, TER-2, TER-3
(without discount), TER-4 (a) and TER-7 (a), for Model 4.1;
`gtpa-v2/notas/reflexiones/atraccion-frente-a-borde.md`, AB-1, AB-2 (b) and
AB-3 to AB-7, for Model 4.5;
`gtpa-v2/notas/informacion-y-accion-colectiva.md`, IAC-4,
`gtpa-v2/notas/fronteras/automodelo-colectivo.md`, AC-5, AC-7 and AC-9, and
`gtpa-v2/notas/reflexiones/acoplamiento-entre-dos.md`, AC-1 to AC-7, for
Model 4.6; `gtpa-v2/notas/informacion-y-accion-colectiva.md`, IAC-0 to
IAC-3, `gtpa-v2/notas/conocer-y-cambiar-la-interfaz-de-accion.md`, CCI-1 to
CCI-3, CCI-5 (with the witness of CCI-6) and CCI-7 to CCI-10, and
`gtpa-v2/notas/reflexiones/calibrado-y-ganancia.md`, CG-1 to CG-5 (c) and
CG-8, for Model 4.11. The notes automodelo-colectivo and
acoplamiento-entre-dos both number their statements AC-n; the IDs are not
renumbered, and this text cites each with its note. The five notes on which
"`PROVED` in the note" rests (those cited above for Models 4.1, 4.5 and
4.6) are deposited with the GTPA v2.2.1 record as `RESEARCH-NOTES-v2.2.1.pdf`:
public copies as the adjudication read them, at that commit, without their
provenance line, their pointers to unpublished working files and, in one
note, a closing remark on internal use; their status lines, check levels and
what they say GTPA contains are those of the notes before the adjudication
(their base is GTPA v2.1), and where this text states a result with other
hypotheses, wording or level, this text governs.

For the additions of v2.3 to Model 4.10 and Model H.9, adjudicated result by
result by an independent AI context on 2026-11-02 (record:
`gtpa-v2/draft-2.3/ADOPCION-ML.adjudicacion.md`) and read at research
`ed4de016d452e978c609c5e9a791dabe50bcdf83`:
`gtpa-v2/notas/reflexiones/motivacion-y-liquidez.md`, ML-1 to ML-7. It is
deposited with the GTPA v2.3 record as a public copy in Spanish, in
`RESEARCH-NOTES-v2.3.pdf` with the five above, unchanged, as the
adjudication read it, at that commit, without its provenance line and its
pointers to unpublished working files; its status lines, check levels and what
it says GTPA contains are those of the note before the adjudication (its base
is GTPA v2.2.1), and where this text states a result with other hypotheses,
wording or level, this text governs. For the additions of v2.3 after
Definition 2.4 and after Result 2.5 and to Model 4.4, adjudicated result by
result by an independent AI context on 2026-11-08 (record:
`gtpa-v2/draft-2.3/ADOPCION-FA.adjudicacion.md`) and read at research
`b6136491bf4c79182b67f37acc5291366f49a88d`:
`gtpa-v2/notas/reflexiones/forma-de-la-mejor-accion.md`, FA-1, FA-2 and FA-4.
Their proofs are written in this text; the note is not deposited. For the
addition of v2.3 to Model 4.5 (Threshold by accumulation), adjudicated result
by result by an independent AI context on 2026-11-08 (record:
`gtpa-v2/draft-2.3/ADOPCION-UA.adjudicacion.md`) and read at research
`b6136491bf4c79182b67f37acc5291366f49a88d`:
`gtpa-v2/notas/reflexiones/umbral-por-acumulacion.md`, UA-1 to UA-3. No result
of that addition is `PROVED` in the note: its proofs are written here, and its
textbook facts carry their references, so the note is not deposited.

For the additions of v2.4 to Model 4.11 and Model 4.7 (a look, its
threshold and a detector over time), adjudicated result by result by an
independent AI context on 2026-12-13 (record:
`gtpa-v2/draft-2.4/ADOPCION-DETECTOR.adjudicacion.md`) and read at research
`d04195fe200d4328b11ce23f96eeb9a920220e11`:
`gtpa-v2/notas/reflexiones/modo-manual-como-modo-meta.md`, MM-3 (b), (c) and
MM-4 (d), and
`gtpa-v2/notas/reflexiones/conexiones-de-lo-declarado.md`, CX-1. No result of
those additions is `PROVED` in a note: their proofs are written here, and
their textbook facts carry their references, so the notes are not deposited.

Sources read for the core: research main `ff91d6f` (`ufd/UFD-NUCLEO.md`; the three block
files; `gtpa-lab/THEORY-STATE.md`, N0–N3; `gtpa-lab/CLAIM-LEDGER.md` for
GTPA-C0001, C0005, C0061, C0067, C0068, C0075, C0079, C0086 and C0107–C0136,
read only; `gtpa-lab/source-audits/GTPA-MR-T1-TYPED-BINDING-SOUNDNESS-RESULT-01.md`
§4, read only; `formal-framework/governance/math-owner-binding-record-n0-v1.md`);
branch `research/gtpa-v2/core/claude` for the crosswalk's §3–§4; house
`modulos/formacion/fuentes/GTPA-v1.2.txt` (blob `32787369`) for the v1.2
locators; house `modulos/teoria/gtpa/GTPA-OPERATIVA.md` and FORMACION's
course files for what the consumers use.

Sources read for Part H: research `origin/main` at `380f5c4` (`gtpa-v2/GTPA-v2.md`, the
three block files, `CROSSWALK-v1.2.md`, `gtpa-v2/notas/` for the notes
memoria-automodelo-y-control, aprender-actuando-y-referencia-del-juicio,
consciencia-y-calibracion-del-propio-mapa and libre-albedrio,
`gtpa-lab/CLAIM-LEDGER.md` read only for C0016–C0023, C0060, C0107, C0111,
C0126, GTPA-CENSUS-HUMAN-IDENTITY, GTPA-ZO-11 and GTPA-ZO-12,
`modelo-del-reino/` read only (05-ANEXOS, projections/MR-P5, reino-compacto
and the chapters named in Annex H-A), `legacy/UTHA.md` (blob `bafda475`),
`handoffs/governance/2026-09-25-theory-architecture-proposal-v1.md`,
`handoffs/governance/2026-09-25-formacion-eg01-eg10-eg19-triage-01.md` and
`.json`, `handoffs/gtpa-lab/2026-08-02-utha-reabsorption-proposal.md`,
`ROADMAP.md` row 16); the public UTHA v1.0 (H.0.1); house
`modulos/formacion/fuentes/GTPA-v1.2.txt` (blob `32787369`) for the v1.2
locators. For the sentence added in v2.3 to Model H.9:
`gtpa-v2/notas/reflexiones/motivacion-y-liquidez.md`, ML-7 (b), read at
research `ed4de016d452e978c609c5e9a791dabe50bcdf83`. For the paragraph added
in v2.3 after Result H.7:
`gtpa-v2/notas/reflexiones/forma-de-la-mejor-accion.md`, FA-3, read at
research `b6136491bf4c79182b67f37acc5291366f49a88d`.
For the paragraph "A brake that is too long" (v2.4), adjudicated result by
result by an independent AI context on 2026-12-13 (record:
`gtpa-v2/draft-2.4/ADOPCION-FRENO.adjudicacion.md`) and read at research
`d04195fe200d4328b11ce23f96eeb9a920220e11`:
`gtpa-v2/notas/reflexiones/conexiones-de-lo-declarado.md`, CX-3 and
CX-4. No result of that paragraph is `PROVED` in a note: its proofs are
written there, so the note is not deposited.
