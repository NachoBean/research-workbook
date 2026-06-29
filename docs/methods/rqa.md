# Recurrence Quantification Analysis

## Purpose

Recurrence quantification analysis, or RQA, is used to study how a time-evolving system returns to similar states.

In this workbook, RQA answers:

> Does the behavioral system revisit, repeat, stabilize, or transition between states during the task?

RQA is especially useful for response-time series, eye movements, body movements, posture, physiology, and other temporally ordered signals where the researcher wants to describe the structure of system states rather than only the amount of variability.

## The Core Idea

Descriptive statistics summarize how much behavior occurred.

MFDFA asks how fluctuations scale across time.

RQA asks:

> When the system moves through time, does it return to states it has visited before?

This makes RQA a state-based method.

Instead of only asking whether values are high or low, RQA asks whether the pattern of the system at one moment is similar to the pattern of the system at another moment.

## What RQA Sees And Misses

RQA sees:

- recurrent states,
- repeated sequences,
- stability,
- trapping or lingering,
- transitions,
- regularity,
- disruption,
- and changes in state-space organization.

RQA does not directly see:

- average magnitude by itself,
- scale-dependent fluctuation laws,
- multifractal spectrum width,
- psychological mechanisms by itself,
- or whether recurrence is adaptive without task context.

Use descriptive statistics for amount and distribution. Use MFDFA for scaling of fluctuations.

## The Recurrence Plot

The recurrence plot is the visual foundation of RQA.

Imagine comparing every time point in a series to every other time point.

If two moments are sufficiently similar, mark a point.

If they are not similar, leave the point blank.

The result is a square plot:

- x-axis: time,
- y-axis: time,
- marked points: moments when the system returned to a similar state.

Plain-language meaning:

> A recurrence plot is a map of when the system revisited similar behavioral states.

## Why State Space Matters

Sometimes a single observed variable does not fully describe the system.

For example, one movement value at one moment may not capture whether the person is accelerating, slowing, stabilizing, or shifting.

RQA often reconstructs a state space using time-delayed copies of the same signal.

This is called delay embedding.

## Delay Embedding

Suppose we observe one signal:

\[
x(t)
\]

We construct a state vector:

\[
\mathbf{X}(t) = [x(t), x(t+\tau), x(t+2\tau), ..., x(t+(m-1)\tau)]
\]

where:

- \(\tau\) is the delay,
- \(m\) is the embedding dimension,
- \(\mathbf{X}(t)\) is the reconstructed system state.

Plain-language meaning:

> Instead of treating one value as the whole state, we represent the current state using a short pattern of values across time.

Example with \(m=3\):

\[
\mathbf{X}(t) = [x(t), x(t+\tau), x(t+2\tau)]
\]

This lets RQA compare short temporal patterns, not just isolated points.

## The Recurrence Matrix

The recurrence matrix is usually written:

\[
R_{i,j} = \Theta(\varepsilon - ||\mathbf{X}_i - \mathbf{X}_j||)
\]

where:

- \(\mathbf{X}_i\) and \(\mathbf{X}_j\) are two reconstructed states,
- \(||\cdot||\) is a distance measure,
- \(\varepsilon\) is the radius or threshold,
- \(\Theta\) is a step function.

Plain-language meaning:

> If two states are close enough, mark them as recurrent.

If:

\[
||\mathbf{X}_i - \mathbf{X}_j|| \leq \varepsilon
\]

then:

\[
R_{i,j}=1
\]

If not:

\[
R_{i,j}=0
\]

## Key Parameter Decisions

RQA is sensitive to parameter choices. Every RQA report should document these decisions.

### Delay tau

The delay \(\tau\) controls how far apart values are in the reconstructed state vector.

If \(\tau\) is too small:

> the dimensions may be redundant.

If \(\tau\) is too large:

> the dimensions may be unrelated.

Common approaches:

- first minimum of average mutual information,
- autocorrelation-based heuristics,
- theoretically selected task-relevant delay,
- sensitivity checks across multiple delays.

### Embedding Dimension m

The embedding dimension \(m\) controls how many delayed values define the state.

If \(m\) is too small:

> the reconstructed state may be incomplete.

If \(m\) is too large:

> the state space may become sparse and unstable.

Common approaches:

- false nearest neighbors,
- theory-driven selection,
- sensitivity checks.

### Radius epsilon

The radius \(\varepsilon\) defines how close two states must be to count as recurrent.

If \(\varepsilon\) is too small:

> there may be too few recurrence points.

If \(\varepsilon\) is too large:

> almost everything may look recurrent.

Common approaches:

- fixed radius,
- radius chosen to produce a target recurrence rate,
- percentage of maximum or mean distance,
- sensitivity checks.

### Norm

The norm defines how distance is calculated.

Common choices:

- Euclidean distance,
- maximum norm,
- Manhattan distance.

The chosen norm should be documented.

## Visual Structures In Recurrence Plots

The recurrence plot itself should always be inspected.

Common visual patterns:

| Pattern | Possible Meaning |
|---|---|
| Isolated points | Irregular or weakly repeated states |
| Diagonal lines | Repeated sequences or similar evolution over time |
| Vertical lines | The system remains in or near the same state |
| Horizontal lines | Similar to vertical lines because recurrence plots are symmetric |
| Blocks or squares | Regime-like periods or state clusters |
| White bands | Transitions, disruptions, missing recurrence, or nonstationarity |
| Dense plot | High recurrence, possibly too large a radius |
| Sparse plot | Low recurrence, possibly too small a radius |

Important:

> RQA measures should be interpreted with the recurrence plot, not instead of it.

## Core RQA Measures

### Recurrence Rate

Recurrence rate, often written RR, is the percentage of recurrent points in the recurrence matrix.

Plain-language meaning:

> How often does the system return to similar states?

High RR:

> many states are similar to other states.

Low RR:

> fewer returns to similar states.

Behavioral interpretation depends on context. High recurrence may reflect stability, repetition, rigidity, constrained behavior, or task routine.

### Determinism

Determinism, often written DET, is the proportion of recurrent points that form diagonal lines.

Plain-language meaning:

> How often do repeated states unfold in repeated sequences?

High DET:

> similar sequences recur.

Low DET:

> recurrence exists but is less sequence-like.

Behavioral language:

> Determinism can describe predictability or repeated temporal organization in movement, gaze, or response timing.

### Average Diagonal Line Length

Average diagonal line length describes the average duration of repeated sequences.

Plain-language meaning:

> When repeated sequences occur, how long do they tend to last?

Longer diagonal lines may suggest more sustained predictable evolution.

### Maximum Diagonal Line Length

Maximum diagonal line length is the longest diagonal structure in the recurrence plot.

It is sometimes related to system predictability.

Some traditions use its inverse as divergence:

\[
DIV = \frac{1}{L_{max}}
\]

Caution:

> Do not treat this as a direct psychological measure of instability.

### Entropy

RQA entropy often summarizes the diversity of diagonal line lengths.

Plain-language meaning:

> How varied are the repeated sequence lengths?

Higher entropy can indicate more diverse recurrent sequence structure.

### Laminarity

Laminarity, often written LAM, is based on vertical line structures.

Plain-language meaning:

> How often does the system linger in similar states?

High laminarity may reflect:

- pausing,
- holding,
- stabilization,
- rigidity,
- reduced change,
- task-specific dwelling,
- or constrained behavior.

The task context matters.

### Trapping Time

Trapping time describes the average length of vertical line structures.

Plain-language meaning:

> When the system gets held in similar states, how long does it stay there?

Behavioral examples:

- sustained fixation,
- postural holding,
- prolonged response-timing regime,
- lingering in a movement pattern.

## Response Times, Eye Movements, And Body Movement

### Response Times

RQA on response times asks:

> Does the participant return to similar response-timing states or sequences across trials?

High recurrence in RTs may suggest:

- repeated response-speed regimes,
- stable timing patterns,
- repeated fast/slow sequences,
- or constrained response production.

Low recurrence may suggest:

- less repeated timing structure,
- exploratory or unstable response timing,
- transitions across task phases,
- or noisy trial-to-trial variability.

Important:

> RTs are event-level. The time axis is often trial order rather than continuous clock time.

### Eye Movements

RQA on eye movements asks:

> Does gaze return to similar perceptual states, locations, or scanpath patterns?

High recurrence may suggest:

- repeated visual sampling routines,
- returns to the same regions,
- stable fixation patterns,
- repeated scanpath sequences.

High laminarity may suggest:

- sustained fixation,
- lingering in a region,
- stable perceptual engagement,
- or reduced exploration.

Important:

> For eye-position data, recurrence may reflect spatial return. For eye-movement metrics, recurrence may reflect similarity in the metric rather than return to a screen location.

### Body Movement

RQA on body movement asks:

> Does the body return to similar movement or postural states?

High recurrence may suggest:

- stable movement routines,
- repeated postural states,
- constrained coordination,
- repeated action patterns.

High laminarity may suggest:

- postural holding,
- bracing,
- stillness,
- task-specific stabilization,
- or reduced movement transitions.

Important:

> Body movement interpretation depends heavily on the task, sensor placement, and preprocessing.

## Expected-Pattern Language

These are conceptual hypotheses, not automatic conclusions.

### Stable Repeated Routine

Expected recurrence pattern:

- higher recurrence rate,
- higher determinism,
- clear diagonal structures,
- possibly stable blocks.

Interpretation language:

> If behavior follows a repeated routine, the recurrence plot should show repeated states and sequence-like diagonal structures.

### Sustained Holding Or Stabilization

Expected recurrence pattern:

- higher laminarity,
- longer vertical lines,
- increased trapping time.

Interpretation language:

> If the participant remains in similar movement or gaze states, RQA should show stronger vertical structures and increased laminarity.

### Exploratory Or Shifting Behavior

Expected recurrence pattern:

- lower recurrence,
- shorter diagonal lines,
- more disrupted visual structure,
- possible regime changes or blocks.

Interpretation language:

> If behavior is exploratory or shifting, the recurrence plot may show fewer repeated states or shorter repeated sequences.

### Regime Transitions

Expected recurrence pattern:

- block structures,
- white bands,
- changes in density across the plot.

Interpretation language:

> If the task involves transitions between behavioral modes, recurrence may cluster within phases and weaken between phases.

### Rigidity Or Constraint

Expected recurrence pattern:

- high recurrence,
- high laminarity,
- long vertical structures,
- reduced state diversity.

Interpretation language:

> If behavior becomes highly constrained, recurrence measures may increase, but this should be interpreted cautiously because constraint can reflect stability, rigidity, task demands, or measurement properties.

## RQA And Perception-Action

In a perception-action framework, RQA helps describe the evolving state of the task-performing system.

Instead of asking only:

> How much did the participant move?

RQA asks:

> Did the participant return to similar movement states while engaging the task?

Instead of asking only:

> How long were the participant's fixations?

RQA asks:

> Did gaze revisit similar perceptual states or scanning routines?

Instead of asking only:

> Were responses fast or slow?

RQA asks:

> Did response timing settle into recurring regimes?

## Common Mistakes

### Mistake 1: Treating High Recurrence As Automatically Good

Problem:

> High recurrence is interpreted as better performance.

Better:

> High recurrence indicates more frequent returns to similar states. Its meaning depends on task demands.

### Mistake 2: Ignoring Parameter Choices

Problem:

> RQA measures are reported without delay, embedding, radius, and norm.

Better:

> Document every parameter and use sensitivity checks where possible.

### Mistake 3: Interpreting Measures Without The Plot

Problem:

> Summary measures are reported without visual inspection.

Better:

> Inspect the recurrence plot for density, diagonal structures, vertical structures, blocks, and artifacts.

### Mistake 4: Confusing Metric Recurrence With Spatial Recurrence

Problem:

> Recurrence in a gaze metric is interpreted as returning to the same location.

Better:

> Only eye-position recurrence supports spatial return claims. Metric recurrence means recurrence in the measured variable.

### Mistake 5: Overpsychologizing State Space

Problem:

> A recurrent state is directly labeled as a mental state.

Better:

> A recurrent state is a repeated pattern in the measured signal. Psychological interpretation requires task context and converging evidence.

## Minimum Reporting Set

Report:

- signal analyzed,
- analysis unit,
- delay \(\tau\),
- embedding dimension \(m\),
- radius \(\varepsilon\) or recurrence-rate target,
- distance norm,
- minimum line lengths for diagonal and vertical structures,
- recurrence plot inspection,
- recurrence measures,
- preprocessing decisions,
- software/package used.

## Reporting Template

General:

> RQA was used to characterize recurrence structure in [signal]. The time series was reconstructed using delay [tau] and embedding dimension [m]. Recurrent states were defined using [radius or recurrence-rate rule] with [distance norm]. We inspected the recurrence plot and quantified recurrence rate, determinism, laminarity, trapping time, and entropy to describe whether the behavioral trajectory revisited, repeated, or lingered in similar states.

Response-time:

> For response times, RQA characterized whether response timing returned to similar trial-level states or repeated timing sequences across the task.

Eye-movement:

> For eye movements, RQA characterized whether gaze behavior returned to similar perceptual states or repeated sampling patterns.

Body-movement:

> For body movement, RQA characterized whether the participant returned to similar movement or postural states during task performance.

## Interpretation Summary

Use this short version for teaching:

> RQA turns a time series into a map of when the system revisits similar states.

Use this thesis-ready version:

> RQA complements descriptive statistics and MFDFA by reconstructing behavior as a trajectory through state space and quantifying the recurrence, repetition, and stability of behavioral states over time.

