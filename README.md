# GTPA: Agency on a Noisy Base Motion, Without Physics

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25166635.svg)](https://doi.org/10.5281/zenodo.25166635)

**Core edition with Part H, the human sector. Version 2.4.** A mathematical
framework for modelling an agent that acts on a noisy base motion.

By **C. Valdepeñas**. Drafted by AI systems (Claude, by Anthropic) working for
the author; the first form of Model 4.11 and two short additions in §2 were
adapted from research notes produced by Codex, and the later additions were
written from research notes, as the header of the text records. **Stated up
front: parts of the core are machine-checked in Lean; the rest is checked by
machine recomputation and by AI reads from one provider. No person and no AI
system of another provider has checked this text.**

## What GTPA is

GTPA models an agent that acts on a base motion: the motion of UFD, a point
moving across a landscape with a part that circulates, a part that slides
down the slope, and noise.

- The agent reads the base through a **lens**, estimates an **error**, and
  chooses an **action** by a declared rule with one effort metric: in the
  core, the control law; in one worked model and in Part H, the myopic rule,
  a gradient step.
- The action is added to the base with a **dial**. At dial zero the base is
  recovered exactly.
- The efficacy of an action is measured against that copy without action,
  by a measure fixed in advance. Lowering its own cost is not enough to say
  that an agent improved.
- Under the hypotheses of the text, the best action exists, is unique,
  and spends nothing in directions where the action has no effect
  (Result 2.5).

Each statement carries its hypotheses and a status, and each result also its
check level. Worked models are declared as models, and their results hold for
those models only. It is not physics and it says nothing about any person.

## Status

- **Version 2.4, published on Zenodo on 2026-12-13**:
  [10.5281/zenodo.25166635](https://doi.org/10.5281/zenodo.25166635).
- **2.4 supersedes 2.3** (2026-11-09,
  [10.5281/zenodo.24094416](https://doi.org/10.5281/zenodo.24094416)). It
  removes or renumbers no statement, withdraws or changes no result of 2.3,
  and changes no existing sentence except the two that list the families of
  the research notes. It adds two things, each adjudicated result by result
  before it entered (below).
- 2.3 superseded 2.2.1 (2026-10-14,
  [10.5281/zenodo.23374852](https://doi.org/10.5281/zenodo.23374852)), a
  correction of 2.2 (2026-10-13,
  [10.5281/zenodo.23352473](https://doi.org/10.5281/zenodo.23352473)); 2.2
  superseded 2.1 (2026-10-06,
  [10.5281/zenodo.23195763](https://doi.org/10.5281/zenodo.23195763)), which
  superseded 2.0 (2026-10-05,
  [10.5281/zenodo.23172305](https://doi.org/10.5281/zenodo.23172305)), which
  superseded GTPA v1.2 (2025-12-20). The files of earlier versions in this
  repository are kept at the tags `v2.1`, `v2.2` and `v2.2.1`; 2.3 was not
  mirrored here, and its files are on its Zenodo record.
- Of the 21 theorem and corollary statements of v1.2, one holds, under
  hypotheses v1.2 does not state; each of the other twenty fails or is
  ill-posed as written (§5 of the text). The statement-by-statement audit of
  v1.2 is the errata annex, `CROSSWALK-v1.2.pdf`.
- All versions: concept DOI
  [10.5281/zenodo.17636280](https://doi.org/10.5281/zenodo.17636280).

## What 2.4 added

Each addition holds for its declared model only. They are named bullets
inside an existing worked model, or a named paragraph in Part H, not
numbered statements.

- **A detector over time (Model 4.11, with one bullet in Model 4.7).** 2.3
  listed the interrupt signal of Model 4.7 among the declared rules with no
  theorem, and gave it no emitter. 2.4 adds two bullets to the model of the
  value of calibrated information. The first is the value of one more look
  and the threshold at which it pays: the gain of a look is largest when the
  estimate is undecided and zero when the look is blind or the estimate is
  already certain, and looking beats acting on what is known exactly when the
  gain exceeds the cost. The second is a detector that watches a free channel
  over time: the alarm is the first time the log-odds of the hidden mode
  reach a declared level within a declared horizon; the law of the alarm time
  under one mode is inverse Gaussian, the probability of a false alarm and the
  delay of an alarm are in closed form, an alarm has the precision that the
  declared level stands for, and for a declared deadline and a required
  detection the channel must supply a minimum of signal. That the interrupt
  signal is the alarm of this detector is a declared substitution, not a
  derivation, and it fails when the value of running depends on the mode.
  Nothing says that any person, organism or system has such a detector.
- **A safe brake (Part H, after Result H.7).** In the human-sector model
  without noise, with one coordinate and on one slice of the state space, a
  brake of a fixed length is safe exactly when it is not longer than a
  closed-form length, shorter than the length at which the brake alone has
  lowered the authority to its critical value; that length grows strictly
  with the time at which the brake starts and falls strictly with the
  plasticity rate, which can be read from the record on the slice. With the detector above, the
  probability that a brake begun at its alarm does harm is given exactly,
  and gives the longest brake for a declared level of harm. This does not
  say that a brake is safe: the statement that no safety guarantee is proved
  stays, and with noise none of these results is claimed.

## What 2.3 added

- **Two rules of action.** The myopic rule, a gradient step run by the
  Class A model and the models of Part H, is named and related to the control
  law (Definition 2.10, Result 2.11).
- **The shape of the best action**, in one step and one dimension, with
  quadratic effort and with effort paid by its size (a dead zone).
- **A threshold reached by accumulation**: with a constant drift, the time
  to a threshold has the inverse Gaussian law, and a lens that sees a
  fraction `s` of the drift expects the crossing `1/s` times later.
- **Reserve and inflow**, in the declared budget: persistence holds exactly
  when the initial reserve exceeds the largest cumulative deficit.
- Five errata of 2.2.1, each writing out a hypothesis that its proof already
  used or correcting a count, and one correction in a worked model; and four
  statements, or parts of them, moved to a formal check in Lean.

## What 2.2 added

Each addition came from a research note and was adjudicated result by
result by an independent AI context before it entered; each holds for its
declared model only.

- **Information and action (Model 4.11).** Four declared variants of the
  value of calibrated information: a fixed subspace of actions; a menu of
  subspaces chosen on the information; an uncertain action coupling; and a
  hidden mode read through a noisy channel over time.
- **Wells and terrain (Models 4.5 and 4.1).** In a declared gradient well,
  as the noise tends to zero the barrier sets the exponential rate of the
  mean time spent in the well, and the curvatures enter only through the
  prefactor; redesigning the base, paid once, is cheaper than holding against
  it exactly past an explicit horizon.
- **Coupling between two and collectives (Model 4.6).** A common order,
  calibrated self-models that compose into the group's model under an exact
  condition, and two coupled phases with the condition to lock.

## Research notes

Some statements are marked "PROVED in the note": their proofs are in six
research notes, deposited with the record as `RESEARCH-NOTES-v2.4.pdf`
(public copies; five in Spanish, one in English), the same six that 2.3
deposited, unchanged. Each copy is as its adjudication read it, without its
provenance line, its pointers to unpublished working files and, in one note,
a closing remark on internal use. Its status line, check levels and what it
says GTPA contains predate that adjudication; where the edition states a
result with other hypotheses, wording or level, the edition governs. The
notes are not part of the edition. The notes behind the 2.4 additions are
cited and not deposited: the proofs of those additions are written in the
text.

## UTHA

UTHA v1.0, the 2025 theory of the human agent
([10.5281/zenodo.17994554](https://doi.org/10.5281/zenodo.17994554)), is
**re-derived as Part H, the human sector, inside GTPA** (since 2.1). Part H
takes UTHA statement by statement and admits what it can as a class of
declared models of the core, with written mapping assumptions and **zero
evidence about any person**. Each of UTHA's 68 statements gets a disposition
(Annex H-A of the text); most do not enter Part H: the core already settles
many of them, and the others are physics, claims about people with no
evidence, or ill-posed as written.

Part H's main result is **Result H.14**. In Model H.10, a declared model
whose territory switches at random between two rates, some constitution that
adjusts to the error beats the best fixed constitution at every switching
rate. It holds in that declared model only and says nothing about people. It
decides there the clash between GTPA v1.2 and UTHA over Class A; how much
plasticity gains, and which law is best, stay open.

The UTHA v1.0 record stays on Zenodo as lineage. There is no separate UTHA
repository: its current form is Part H of GTPA.

## How it was checked

As the record states, with check levels from strongest to weakest:
(1) formally checked in Lean; (2) the decisive calculation recomputed by
machine; (3) read by an independent AI context; (4) written only.

- **Lean (level 1).** Two files, each with no unproved step and only Lean's
  standard axioms. `GtpaControlLaw.lean` checks the core of the control law,
  Result 2.5 (the effort Hessian is never singular, the minimizer is unique,
  and it spends nothing in directions where the action has no effect), in 18
  theorems. `GtpaHoldResonanceWell.lean` (since 2.3) checks in 13 theorems
  the result on holding a point, the cost of holding against the base drift
  in the first worked model, the first clause of the frequency response of a
  second-order model, and the bound on the least effort to leave the declared
  well without noise. The toolchain and mathlib revision are in each file's
  header. No result of 2.4 is at level 1, and 2.4 does not change either
  file.
- **Machine recomputation (level 2).** The decisive calculations of the core
  and of Part H were recomputed by machine with no disagreement: those of the
  2.2 additions on 2026-10-13, of the 2.2.1 corrections on 2026-10-14, of the
  2.3 additions before 2.3 was published, and of the 2.4 additions on
  2026-12-13 (132 machine checks in the two adjudications of 2.4).
- **Independent AI reads (level 3).** The text was read by independent AI
  contexts from the same provider as the drafting model (Claude, by
  Anthropic), and their findings are fixed. For 2.4: each addition passed
  four gates (its own text, an independent read of the change, a notation
  pass, and an adjudication result by result that admitted all 27 statements,
  rejected none and raised or lowered none); then a mathematics read and a
  publication read of the assembled text, a re-read of their fixes and a
  final check by two more contexts, which found no real error. Earlier
  versions went through the same kind of gates and reads, each recorded in
  the header of the text. No AI system of another provider has checked it.

## Files

| File | On the Zenodo record | What it is |
|---|---|---|
| `GTPA-v2.4.pdf` | yes | The published edition: the core (§0–§5) and Part H. |
| `RESEARCH-NOTES-v2.4.pdf` | yes | Public copies of the six research notes behind "PROVED in the note". |
| `BLOCK-B-ANSWERS.pdf` | yes | Proofs of the core cited by number (block B). |
| `BLOCK-C-THEOREMS.pdf` | yes | Proofs of the core cited by number (block C, theorems). |
| `BLOCK-C-OBJECTS.pdf` | yes | Proofs of the core cited by number (block C, objects). |
| `CROSSWALK-v1.2.pdf` | yes | Errata annex: the statement-by-statement audit of GTPA v1.2. |
| `GtpaControlLaw.lean` | yes | The Lean check of the core of Result 2.5. |
| `GtpaHoldResonanceWell.lean` | yes | The Lean check of four more statements, or parts of them, of the core. |
| `GTPA-v2.4.md` | no | The Markdown source of `GTPA-v2.4.pdf`; same text, not deposited. |
| `notes/` | no | The Markdown sources of the six notes (the PDF adds a cover page). |
| `LICENSE` | no | CC BY-NC-SA 4.0, the licence of the Zenodo record. |
| `CITATION.cff` | no | Citation metadata (version DOI). |

The eight files deposited on Zenodo (marked "yes" above) and the Markdown
sources are copied from the author's working repository; the PDFs are
byte-identical to the Zenodo files. Text files are stored here with LF line
endings; the Zenodo copies of the two Lean files have CRLF line endings and
are otherwise identical. The texts contain a few provenance lines that name
files of the working repository (for instance `gtpa-v2/GTPA-v2.md` or
`ufd/UFD-NUCLEO.md`); those files are not part of this one.

## How to cite

Valdepenas, C. (2026). *GTPA: Agency on a Noisy Base Motion, Without
Physics. Core Edition with Part H, the Human Sector* (Version 2.4). Zenodo.
[https://doi.org/10.5281/zenodo.25166635](https://doi.org/10.5281/zenodo.25166635)

See `CITATION.cff`. This repository is a mirror of the Zenodo record and is
not connected to Zenodo's GitHub integration: the DOIs above are the only
ones.

## Relation to the other two repositories

- **UFD** ([github.com/cvaldepenas/ufd](https://github.com/cvaldepenas/ufd);
  [10.5281/zenodo.23171454](https://doi.org/10.5281/zenodo.23171454)). The
  base motion is that of UFD v2.0, unchanged.
- **MATH, Winding Metastability**
  ([github.com/cvaldepenas/winding-metastability](https://github.com/cvaldepenas/winding-metastability);
  [10.5281/zenodo.21776817](https://doi.org/10.5281/zenodo.21776817)).
  Unbound: no result of MATH is used as support for GTPA (MATH ↔ GTPA =
  UNBOUND). The torus diffusion studied there appears only as a pointer, a
  standard example of the base form (Definition 1.6), and nothing in GTPA
  rests on it.

## En español

GTPA 2.4 es un marco matemático para modelar un agente que actúa sobre el
movimiento de base de UFD: ve el mundo a través de una lente, estima su
error y elige una acción con una regla declarada; con el dial a cero queda la
base tal cual. Se publicó el 13-12-2026 (10.5281/zenodo.25166635) y sustituye
a la 2.3 sin retirar ni cambiar ningún resultado. Añade dos cosas, cada una
adjudicada resultado a resultado: un detector en el tiempo, que da a la señal
de interrupción un modelo declarado de lo que la dispara (cuándo salta la
alarma, con qué falsas alarmas y qué señal debe dar el canal), y un freno
seguro en la Parte H (hasta qué duración un freno deja que el agente se
recupere, en el modelo sin ruido). La 2.3 había nombrado la regla miope junto
a la ley de control y añadido la forma de la mejor acción, el umbral por
acumulación y la reserva con su aporte. Las pruebas que descansan en notas de
investigación van en `RESEARCH-NOTES-v2.4.pdf`. Partes del núcleo están
comprobadas en Lean, las cuentas decisivas se rehicieron por máquina y el
texto lo han leído IAs independientes del mismo proveedor (Claude, de
Anthropic); ninguna persona lo ha revisado.
