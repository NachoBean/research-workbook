# Descriptive Statistics Workflow

## Purpose

Use this workflow to summarize the amount, spread, distribution, and basic quality of a behavioral variable before running MFDFA or RQA.

## Analyst Notes

- Dataset:
- Analyst:
- Date:
- Task:
- Participant group:
- Condition(s):
- Behavioral variable:

## Step 1: Identify The Variable

Record the variable being summarized.

| Question | Answer |
|---|---|
| What is the variable name in the dataset? |  |
| What does the variable measure? |  |
| What are the units? |  |
| Is the variable trial-level or continuous? |  |
| Does the variable have a natural lower or upper bound? |  |
| Is higher always more of the construct? |  |

## Step 2: Confirm Data Structure

| Required Item | Column Name | Checked? |
|---|---|---|
| Participant ID |  |  |
| Condition or task block |  |  |
| Trial number or timestamp |  |  |
| Behavioral variable |  |  |
| Accuracy or validity flag, if relevant |  |  |

## Step 3: Check Data Quality

Record counts before summarizing.

| Check | Result |
|---|---|
| Total rows |  |
| Valid rows |  |
| Missing values |  |
| Impossible values |  |
| Duplicate rows |  |
| Rows removed |  |
| Final rows analyzed |  |

Write the exclusion rule:

```text

```

## Step 4: Inspect Distribution

Create at least one distribution plot.

Recommended:

- histogram,
- boxplot,
- violin plot,
- participant-level dot plot,
- line plot over time or trial.

Record observations:

| Feature | Notes |
|---|---|
| Symmetric or skewed? |  |
| Outliers present? |  |
| Heavy tails? |  |
| Multiple peaks? |  |
| Values bounded? |  |
| Temporal drift visible? |  |

## Step 5: Compute Summary Statistics

Fill this table for the full dataset and, when relevant, for each participant and condition.

| Statistic | Value |
|---|---|
| N |  |
| Mean |  |
| Median |  |
| Standard deviation |  |
| Variance |  |
| Interquartile range |  |
| Minimum |  |
| Maximum |  |
| Range |  |
| Missing percent |  |

## Step 6: Summarize By Condition

| Condition | N | Mean | Median | SD | IQR | Min | Max | Missing % |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |

## Step 7: Summarize By Participant

Use this section to check whether group-level results hide individual differences.

| Participant | Condition | N | Mean | Median | SD | IQR | Notes |
|---|---|---:|---:|---:|---:|---:|---|
|  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |

## Step 8: Decide Whether The Variable Is Ready For Temporal Analysis

| Question | Yes/No | Notes |
|---|---|---|
| Is the time or trial order correct? |  |  |
| Is the series long enough for the intended temporal analysis? |  |  |
| Are missing values handled? |  |  |
| Are outlier decisions documented? |  |  |
| Are units consistent? |  |  |
| Are participant and condition labels correct? |  |  |
| Are plots inspected? |  |  |

## Step 9: Interpretation Notes

Write a plain-language interpretation of the descriptive layer.

```text

```

## Step 10: Reporting Draft

Use this template:

> Descriptive statistics were computed for [variable] to summarize overall magnitude, dispersion, and distribution before temporal analyses. The final dataset included [N] observations after excluding [exclusion description]. The mean was [mean] and the median was [median], with a standard deviation of [SD] and interquartile range of [IQR]. Distribution plots suggested [brief distribution description].

## Step 11: Bridge To MFDFA And RQA

Answer before moving on:

| Bridge Question | Notes |
|---|---|
| What do the descriptives say happened overall? |  |
| What temporal question remains unanswered? |  |
| Would MFDFA help answer a scale-structure question? |  |
| Would RQA help answer a state-recurrence question? |  |

