# RQA Workflow

## Purpose

Use this workflow to run and document recurrence quantification analysis on a behavioral time series.

## Analyst Notes

- Dataset:
- Analyst:
- Date:
- Task:
- Participant group:
- Condition(s):
- Signal:

## Step 1: Identify The Signal

| Question | Answer |
|---|---|
| What variable will be analyzed? |  |
| Is it response time, eye movement, body movement, or another signal? |  |
| What are the units? |  |
| What is the time or trial order variable? |  |
| Is the series event-level or continuously sampled? |  |
| What is the sampling rate, if applicable? |  |
| What does a recurrent state mean for this signal? |  |
| What would repeated sequences mean behaviorally? |  |
| What would lingering in a state mean behaviorally? |  |

## Step 2: Confirm Readiness

| Check | Yes/No | Notes |
|---|---|---|
| Missing values handled |  |  |
| Outliers reviewed |  |  |
| Time order correct |  |  |
| Series length checked |  |  |
| Units consistent |  |  |
| Participant/condition segmentation decided |  |  |
| Descriptive statistics completed |  |  |

## Step 3: Choose Analysis Unit

Decide whether RQA is run on:

- each participant,
- each participant by condition,
- each task block,
- pooled data,
- or another unit.

Record decision:

```text

```

Warning:

> Do not combine time series in a way that destroys meaningful temporal order.

## Step 4: Choose Delay

| Delay Decision | Value |
|---|---|
| Delay tau |  |
| Selection method |  |
| Rationale |  |
| Sensitivity check? |  |

Possible selection methods:

- average mutual information,
- autocorrelation,
- theory-driven delay,
- software default with justification.

## Step 5: Choose Embedding Dimension

| Embedding Decision | Value |
|---|---|
| Embedding dimension m |  |
| Selection method |  |
| Rationale |  |
| Sensitivity check? |  |

Possible selection methods:

- false nearest neighbors,
- theory-driven choice,
- software default with justification.

## Step 6: Choose Radius Or Recurrence Target

| Radius Decision | Value |
|---|---|
| Radius epsilon |  |
| Fixed radius or target RR? |  |
| Target recurrence rate, if used |  |
| Rationale |  |
| Sensitivity check? |  |

Warning:

> Radius choice strongly affects recurrence measures.

## Step 7: Choose Distance Norm

| Norm Decision | Value |
|---|---|
| Norm used |  |
| Rationale |  |

Common choices:

- Euclidean,
- maximum,
- Manhattan.

## Step 8: Choose Line-Length Parameters

| Parameter | Value | Notes |
|---|---:|---|
| Minimum diagonal line length |  |  |
| Minimum vertical line length |  |  |

These affect measures such as determinism and laminarity.

## Step 9: Run RQA

Record software or function:

| Item | Value |
|---|---|
| Software |  |
| Package |  |
| Function |  |
| Version |  |
| Code file |  |

Expected outputs:

- recurrence plot,
- recurrence rate,
- determinism,
- average diagonal line length,
- maximum diagonal line length,
- entropy,
- laminarity,
- trapping time.

## Step 10: Inspect Recurrence Plot

Before interpreting summary measures, inspect the recurrence plot.

| Visual Feature | Notes |
|---|---|
| Overall density |  |
| Diagonal lines |  |
| Vertical lines |  |
| Blocks or clusters |  |
| White bands |  |
| Very sparse or dense pattern |  |
| Possible artifacts |  |

Plain-language description:

```text

```

## Step 11: Interpret RQA Measures

| Measure | Value | Plain-Language Meaning |
|---|---:|---|
| Recurrence rate |  |  |
| Determinism |  |  |
| Average diagonal length |  |  |
| Maximum diagonal length |  |  |
| Entropy |  |  |
| Laminarity |  |  |
| Trapping time |  |  |

## Step 12: Behavioral Interpretation

Answer:

| Prompt | Notes |
|---|---|
| What does returning to a similar state mean for this signal? |  |
| What does repeated sequence structure mean? |  |
| What does lingering or trapping mean? |  |
| Does the result suggest stability, routine, exploration, transition, or constraint? |  |
| What alternative explanations are possible? |  |

Write a cautious interpretation:

```text

```

## Step 13: Guardrail Check

Before reporting, confirm:

| Guardrail | Checked? |
|---|---|
| Descriptives were inspected first |  |
| Delay documented |  |
| Embedding dimension documented |  |
| Radius or target RR documented |  |
| Norm documented |  |
| Line-length parameters documented |  |
| Recurrence plot visually inspected |  |
| Parameter sensitivity considered |  |
| Interpretation does not overclaim psychological mechanism |  |

## Step 14: Reporting Draft

```text
RQA was used to examine recurrence structure in [signal]. The analysis used delay [tau], embedding dimension [m], [radius/target recurrence rule], and [distance norm]. Recurrence plots were visually inspected before summary measures were interpreted. The results showed [brief result], suggesting [recurrence/stability/repetition/transition language] in the context of [task].
```

