# Multifractal Detrended Fluctuation Analysis

## Purpose

Multifractal detrended fluctuation analysis, or MFDFA, is used to study how fluctuations in a time series are organized across time scales.

In this workbook, MFDFA answers:

> Are behavioral fluctuations organized by one relatively uniform scaling pattern, or do small, typical, and large fluctuations follow different scaling rules?

This makes MFDFA useful for studying response times, eye movements, body movement, physiological signals, and other behavioral time series where variability may contain structure rather than only noise.

## The Core Idea

Descriptive statistics tell us how much behavior occurred and how spread out values were overall.

MFDFA asks a different question:

> If we examine behavior at short, medium, and long time scales, do fluctuations grow in a consistent way, or does the answer depend on the size of the fluctuation?

The method is called "multifractal" because it allows different parts of the signal to have different scaling properties.

Simple version:

- A monofractal signal has one dominant scaling rule.
- A multifractal signal has multiple scaling rules.

Behavioral translation:

- A narrow spectrum suggests more uniform fluctuation organization.
- A broad spectrum suggests more heterogeneous fluctuation organization.
- Asymmetry suggests that small and large fluctuations contribute differently.

## What MFDFA Sees And Misses

MFDFA sees:

- fluctuation organization across time scales,
- whether h(q) changes across q,
- whether small and large fluctuations scale differently,
- evidence for monofractal versus multifractal structure,
- spectrum width and asymmetry.

MFDFA does not directly see:

- specific repeated states,
- exact sequences of behavior,
- spatial locations,
- task phases unless they are modeled separately,
- or psychological mechanisms by itself.

Use RQA for recurrence and state structure. Use descriptive statistics for amount and distribution.

## When MFDFA Is Appropriate

MFDFA may be appropriate when:

- data are temporally ordered,
- the researcher expects structure across multiple time scales,
- the series is long enough to estimate scaling,
- nonstationarity or trends may be present,
- the question concerns fluctuation organization rather than only average behavior.

MFDFA may be inappropriate or unstable when:

- the series is very short,
- there are many missing values,
- sampling is irregular and not handled,
- preprocessing creates artificial structure,
- scale ranges are too narrow,
- q-range is too extreme for the data,
- or the researcher wants to identify exact state recurrences rather than scaling laws.

## The MFDFA Pipeline

Assume a time series:

\[
x_1, x_2, x_3, ..., x_N
\]

where \(N\) is the number of observations.

Examples:

- response times across trials,
- fixation durations across events,
- gaze velocity over time,
- movement magnitude over time,
- postural sway over samples.

## Step 1: Mean-Center The Series

Compute the mean:

\[
\bar{x} = \frac{1}{N}\sum_{i=1}^{N}x_i
\]

Then subtract it from each observation:

\[
x_i - \bar{x}
\]

Plain-language meaning:

> We remove the average level so the analysis focuses on fluctuations around the typical value.

## Step 2: Build The Profile

Construct the cumulative profile:

\[
Y(k) = \sum_{i=1}^{k}(x_i - \bar{x})
\]

for:

\[
k = 1, 2, ..., N
\]

Plain-language meaning:

> The profile turns moment-to-moment deviations into an accumulated path.

If the signal stays above its mean, the profile rises. If it stays below its mean, the profile falls.

Why this matters:

> The profile makes longer-range structure easier to detect.

## Step 3: Divide The Profile Into Segments

Choose a scale:

\[
s
\]

The scale \(s\) is the window size.

If the series length is \(N\), the number of full windows is:

\[
N_s = int(N/s)
\]

MFDFA typically divides the profile from the beginning and again from the end, producing:

\[
2N_s
\]

segments.

Plain-language meaning:

> Each scale asks what the signal looks like over a specific time window.

Behavioral examples:

- small \(s\): short-term adjustments,
- medium \(s\): local task regulation,
- large \(s\): longer-range drift, fatigue, learning, or strategy changes.

## Step 4: Fit A Local Trend In Each Segment

Within each segment, fit a polynomial trend:

\[
y_v(i)
\]

where:

- \(v\) indexes the segment,
- \(i\) indexes the position inside the segment,
- \(y_v(i)\) is the local fitted trend.

The polynomial order is often written as \(m\).

Examples:

- \(m=1\): linear detrending,
- \(m=2\): quadratic detrending,
- \(m=3\): cubic detrending.

Plain-language meaning:

> MFDFA removes local trends so that the analysis focuses on fluctuations around those trends.

Important:

> The residuals after local detrending are not simply thrown away. They become the fluctuation structure that MFDFA analyzes.

This is the careful version of the "absorbed error" idea:

> MFDFA treats deviations around local fitted trends as scale-dependent fluctuations. These residual fluctuations become the object of analysis rather than being dismissed as meaningless error.

## Step 5: Compute Local Detrended Variance

For each segment, compute:

\[
F^2(s,v) = \frac{1}{s}\sum_{i=1}^{s}\left[Y((v-1)s+i)-y_v(i)\right]^2
\]

Plain-language meaning:

> \(F^2(s,v)\) tells us how much the profile fluctuates around the local trend in segment \(v\) at scale \(s\).

This is local fluctuation strength.

## Step 6: Compute The q-Order Fluctuation Function

For each value of \(q\), compute:

\[
F_q(s) =
\left[
\frac{1}{2N_s}
\sum_{v=1}^{2N_s}
\left(F^2(s,v)\right)^{q/2}
\right]^{1/q}
\]

for:

\[
q \neq 0
\]

When \(q=0\), a logarithmic/geometric form is used because the standard formula involves division by zero.

Plain-language meaning:

> \(F_q(s)\) summarizes fluctuations at scale \(s\), but the value of \(q\) decides which fluctuations matter most.

## Understanding q-Moments

The q parameter is one of the most important ideas in MFDFA.

Positive q values emphasize large fluctuations.

Negative q values emphasize small fluctuations.

q near zero emphasizes more typical or balanced fluctuation structure.

| q Region | Emphasizes | Behavioral Language |
|---|---|---|
| Large positive q | Large fluctuations | bursts, abrupt shifts, large corrections, lapses, strong deviations |
| q near 2 | RMS-like fluctuation structure | conventional DFA-like scaling |
| q near 0 | typical fluctuation structure | balanced or central scaling behavior |
| Negative q | Small fluctuations | micro-adjustments, subtle corrections, quiet regulation |

The Kantelhardt et al. framing is crucial:

> If small and large fluctuations scale differently, h(q) will depend on q.

## Step 7: Estimate Scaling For Each q

Repeat the fluctuation calculation across many scales:

\[
s_1, s_2, s_3, ..., s_m
\]

Then examine whether:

\[
F_q(s) \sim s^{h(q)}
\]

Taking logs gives:

\[
\log F_q(s) \sim h(q)\log s
\]

So:

> The slope of log \(F_q(s)\) versus log \(s\) is \(h(q)\).

## h(q): The Generalized Hurst Exponent

\[
h(q)
\]

is the generalized Hurst exponent.

Interpretation:

> \(h(q)\) describes how fluctuations emphasized by q scale across time windows.

If \(h(q)\) is nearly constant across q:

> small and large fluctuations scale similarly.

If \(h(q)\) changes across q:

> small and large fluctuations scale differently.

| h(q) Pattern | Interpretation |
|---|---|
| Flat across q | More monofractal-like |
| Curved or decreasing across q | More multifractal-like |
| Strong q-dependence | Greater heterogeneity in scaling |

Behavioral translation:

> h(q) tells us whether subtle corrections and large deviations belong to the same temporal organization or different temporal organizations.

## tau(q): The Mass Exponent

For a one-dimensional time series, the mass exponent is often computed as:

\[
\tau(q) = qh(q) - 1
\]

Interpretation:

> \(\tau(q)\) summarizes how q-weighted fluctuation structure scales.

If \(\tau(q)\) is approximately linear:

> the signal is more monofractal-like.

If \(\tau(q)\) is nonlinear or curved:

> the signal is more multifractal-like.

This is one mathematically precise way to talk about nonlinear organization:

> Multifractality is reflected in nonlinear dependence of scaling exponents across q.

## alpha: Singularity Strength

The singularity strength is:

\[
\alpha = \frac{d\tau(q)}{dq}
\]

In practice, it is estimated numerically from the fitted \(\tau(q)\) curve.

Plain-language meaning:

> \(\alpha\) indexes local scaling strength.

Common interpretation:

- smaller \(\alpha\): stronger or sharper fluctuation structure,
- larger \(\alpha\): weaker, smoother, or more subtle fluctuation structure.

Be careful:

> alpha is not a psychological state. It is a scaling descriptor.

## f(alpha): The Multifractal Spectrum

The multifractal spectrum is computed through a Legendre transform:

\[
f(\alpha) = q\alpha - \tau(q)
\]

The spectrum is usually plotted as:

- x-axis: \(\alpha\),
- y-axis: \(f(\alpha)\).

Plain-language meaning:

> The spectrum shows the range and relative prominence of scaling strengths in the signal.

## Anatomy Of The Multifractal Spectrum

The multifractal spectrum is often an inverted arch or dome-like curve.

Important features:

| Feature | Meaning |
|---|---|
| Width | Range of scaling strengths |
| Peak location | Dominant or typical scaling strength |
| Left side | Often associated with larger fluctuations |
| Right side | Often associated with smaller fluctuations |
| Asymmetry | Imbalance in how large and small fluctuations contribute |

## Spectrum Width

Spectrum width is often described as:

\[
\Delta\alpha = \alpha_{max} - \alpha_{min}
\]

Narrow spectrum:

> more uniform scaling.

Wide spectrum:

> more heterogeneous scaling.

Behavioral interpretation:

> A wider spectrum suggests that behavioral fluctuations are organized by a broader range of scaling patterns.

Important caution:

> Wider does not automatically mean better, healthier, smarter, or more adaptive.

## Left And Right Sides

The spectrum is not best understood as four quadrants. It is better understood as a curve with regions.

Usually:

- left side: large fluctuation structure,
- center: typical scaling structure,
- right side: small fluctuation structure.

Why:

- positive q emphasizes large fluctuations,
- negative q emphasizes small fluctuations.

| Spectrum Region | q Relation | Emphasizes | Possible Behavioral Language |
|---|---|---|---|
| Left side | positive q | large fluctuations | bursts, lapses, abrupt corrections, major reorienting events |
| Center | near q = 0 | typical fluctuations | dominant behavioral regulation |
| Right side | negative q | small fluctuations | fine adjustments, subtle corrections, quiet regulation |

## Expected-Shape Language

This section gives conceptual language for talking about what a spectrum "should" look like under different kinds of behavior. These are not diagnostic rules. They are hypotheses.

### Stable, Uniform Regulation

Expected pattern:

- relatively narrow spectrum,
- h(q) changes little across q,
- tau(q) closer to linear.

Interpretation language:

> If the behavior is governed by a relatively uniform scaling process, we would expect a narrower spectrum and weaker q-dependence in h(q).

### Intermittent Bursts Or Lapses

Expected pattern:

- broader spectrum,
- stronger contribution from positive q,
- possible left-side extension or asymmetry.

Interpretation language:

> If behavior includes intermittent large deviations, the positive-q side of the analysis should become especially informative because positive q emphasizes large fluctuations.

### Fine-Grained Corrective Regulation

Expected pattern:

- negative-q structure becomes important,
- possible right-side extension or asymmetry,
- small fluctuations may show different scaling from large fluctuations.

Interpretation language:

> If behavior is dominated by subtle corrections or micro-adjustments, the negative-q region may reveal scaling structure not visible in average fluctuation measures.

### Multiple Behavioral Modes

Expected pattern:

- broader spectrum,
- stronger curvature in tau(q),
- h(q) varies across q.

Interpretation language:

> If the task involves shifts among behavioral modes, the time series may show heterogeneous scaling because different kinds of fluctuations are organized differently across time.

### Random-Like Or Weakly Structured Variability

Expected pattern:

- weak or unstable scaling,
- narrow spectrum may occur,
- log-log fluctuation plots may not show a clean scaling region.

Interpretation language:

> If variability lacks consistent temporal organization, the scaling fits may be weak or unstable. In that case, the absence of clear scaling is itself important.

## Response Times, Eye Movements, And Body Movement

### Response Times

MFDFA on response times asks:

> Are trial-to-trial response-time fluctuations organized across scales?

Positive q may emphasize:

- very slow trials,
- lapses,
- hesitations,
- difficult trials,
- major response delays.

Negative q may emphasize:

- subtle changes among faster or more typical trials,
- fine response-timing adjustments.

Reporting language:

> MFDFA characterized whether response-time variability reflected uniform or heterogeneous scaling across trial-level time scales.

### Eye Movements

MFDFA on eye metrics asks:

> Are perceptual sampling fluctuations organized across time scales?

Positive q may emphasize:

- large gaze shifts,
- long fixations,
- abrupt reorienting,
- large saccades,
- strong pupil changes.

Negative q may emphasize:

- micro-corrections,
- small gaze adjustments,
- low-amplitude scanning,
- quiet stabilization.

Reporting language:

> MFDFA characterized the multi-scale organization of perceptual sampling behavior.

### Body Movement

MFDFA on body movement asks:

> Are movement fluctuations organized similarly across short, medium, and long time scales?

Positive q may emphasize:

- movement bursts,
- large postural shifts,
- abrupt corrections,
- gross reorientation.

Negative q may emphasize:

- subtle sway,
- small adjustments,
- fine motor regulation,
- low-amplitude stabilization.

Reporting language:

> MFDFA characterized whether body movement variability reflected uniform or heterogeneous scaling across behavioral time scales.

## Parameter Decisions

### Scale Range

The scale vector determines which window sizes are analyzed.

Document:

- smallest scale,
- largest scale,
- number of scales,
- whether scales are linear or logarithmic,
- why the range is appropriate for the task.

Warning:

> Too few scales or poorly chosen scales can make h(q) unreliable.

### q-Range

The q-range determines how strongly small and large fluctuations are weighted.

Common teaching range:

```text
q = -5 to +5
```

Some examples use:

```text
q = -10 to +10
```

Warning:

> Extreme q values can be unstable, especially in short or noisy behavioral series.

### Detrending Order m

The polynomial order \(m\) controls the local trend removed inside each segment.

Document:

- selected m,
- rationale,
- whether results were checked across more than one m.

Common starting point:

```text
m = 1
```

for linear detrending.

Warning:

> Higher-order detrending is not automatically better. It can remove meaningful structure if poorly matched to the data.

## Outputs To Inspect

The R MFDFA package returns outputs such as:

- Hq: generalized Hurst exponent,
- tau_q: mass exponent,
- spec: multifractal spectrum,
- Fq: fluctuation function.

The analyst should inspect:

1. log-log fluctuation plots,
2. h(q) versus q,
3. tau(q) versus q,
4. f(alpha) versus alpha.

Do not interpret the spectrum without first checking whether the fluctuation functions show reasonable scaling behavior.

## Common Mistakes

### Mistake 1: Interpreting Width As Automatically Good

Problem:

> A broad spectrum is treated as better or more adaptive.

Better:

> A broad spectrum indicates more heterogeneous scaling. Its meaning depends on the task.

### Mistake 2: Ignoring q

Problem:

> The spectrum is discussed without explaining positive and negative q.

Better:

> Explain that positive q emphasizes large fluctuations and negative q emphasizes small fluctuations.

### Mistake 3: Calling Residuals "Error" Without Clarification

Problem:

> MFDFA is described as analyzing the error of descriptive statistics.

Better:

> MFDFA analyzes residual fluctuations around local trends across scales.

### Mistake 4: Skipping Scaling Diagnostics

Problem:

> The final spectrum is interpreted without checking Fq(s) scaling.

Better:

> Inspect log-log fluctuation plots and fitted scaling regions before interpreting h(q) or f(alpha).

### Mistake 5: Overpsychologizing The Spectrum

Problem:

> Left-side structure is directly labeled as a specific cognitive process.

Better:

> Left-side structure indicates large-fluctuation scaling; task knowledge is needed to interpret what large fluctuations mean behaviorally.

## Reporting Template

General:

> MFDFA was used to characterize the scale-dependent organization of fluctuations in [signal]. The time series was mean-centered, integrated into a profile, divided into windows across scales [scale range], locally detrended using polynomial order [m], and used to estimate q-order fluctuation functions across q values [q range]. We inspected Fq(s), h(q), tau(q), and the multifractal spectrum f(alpha) to evaluate whether small and large fluctuations showed similar or different scaling behavior.

Response-time:

> For response times, MFDFA characterized whether trial-to-trial fluctuations in response timing were organized uniformly or heterogeneously across scales.

Eye-movement:

> For eye movements, MFDFA characterized the scale-dependent organization of perceptual sampling fluctuations.

Body-movement:

> For body movement, MFDFA characterized whether movement variability reflected a uniform scaling process or heterogeneous scaling across fluctuation magnitudes.

## Interpretation Summary

Use this short version for teaching:

> MFDFA asks whether small, typical, and large fluctuations in behavior scale the same way across time. If they do, the signal is more monofractal-like. If they do not, the signal is more multifractal-like.

Use this thesis-ready version:

> MFDFA extends descriptive analysis by preserving temporal order and estimating how detrended behavioral fluctuations scale across multiple time windows and q-moments. This allows the analyst to evaluate whether behavioral variability is governed by a relatively uniform scaling pattern or by heterogeneous scaling across small and large fluctuations.

