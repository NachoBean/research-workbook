# Computational Modeling Workbook Blueprint

## Purpose

This workbook is a teaching, analysis, and reporting resource for computationally modeling behavioral task data. It is designed to help a researcher, teaching assistant, or research assistant move from raw behavioral observations to interpretable summaries of perception-action dynamics.

The workbook treats behavior as a time-evolving process rather than only a set of isolated outcomes. Summary and descriptive statistics are included as necessary foundations, but the project also introduces multifractal detrended fluctuation analysis (MFDFA) and recurrence quantification analysis (RQA) as complementary ways of describing temporal organization.

The guiding question is:

> How can observed movement, gaze, and response data be used to describe the evolving state of a perception-action system during task performance?

## Intended Audience

The workbook should be usable by readers with different levels of preparation:

- A beginner who understands columns, rows, means, and standard deviations.
- A psychology student learning time-series methods for the first time.
- A research assistant who needs to follow a reproducible workflow.
- A graduate researcher who needs defensible language for interpreting dynamic behavioral analyses.
- A thesis committee member or collaborator who wants to understand why these methods were used.

Each major topic should be written at three levels:

1. Plain-language explanation.
2. Computational or mathematical explanation.
3. Research interpretation and reporting guidance.

## Scientific Commitments

This project should be rigorous, cautious, reproducible, and teachable.

### Conceptual Accuracy

Each method must be described in terms of what it actually estimates. Metaphors are allowed, but they should be labeled as metaphors and not replace the mathematics.

For example, it is useful to say that MFDFA treats residual fluctuations around local trends as meaningful structure. It is less precise to say that MFDFA analyzes "the error of descriptive statistics." The workbook should help readers understand why that shorthand is attractive while also teaching the more accurate version.

### Reproducibility

Every workflow should state:

- Required input columns.
- Expected data structure.
- Preprocessing decisions.
- Parameter choices.
- Diagnostic checks.
- Output files.
- Interpretation limits.

### Interpretive Restraint

Each method section must include:

- What this method can tell us.
- What this method cannot tell us.
- Common overinterpretations.
- Minimum checks before interpreting the result.

### Digestibility

The workbook should use repeated structure, visual aids, clear examples, and reporting templates. It should avoid assuming that the reader already understands nonlinear dynamics, fractals, recurrence plots, or perception-action theory.

## Core Conceptual Architecture

The workbook is organized around four levels of behavioral description.

| Level | Method | Primary Question | What Time Means |
|---|---|---|---|
| Amount and distribution | Summary and descriptive statistics | How much behavior occurred, and how variable was it overall? | Time is usually collapsed or summarized. |
| Fluctuation structure | MFDFA | How are fluctuations organized across time scales? | Time is treated as nested scales of variability. |
| State recurrence | RQA | Does the system return to similar states, repeat sequences, or become trapped in states? | Time is treated as a trajectory through state space. |
| Integrated dynamics | Cross-method interpretation | What do the methods jointly suggest about perception-action organization? | Time is treated as the evolving coordination of perception, action, and task constraints. |

## Perception-Action Framing

The workbook assumes that perception and action are coupled. A participant does not simply perceive a stimulus, decide, and then act. Instead, body movement, eye movement, attention, and task constraints continuously shape what information is available and how the participant responds.

In this frame:

- Response times are event-level traces of response production.
- Eye movements are traces of perceptual sampling.
- Body movements are traces of postural, exploratory, or regulatory action.
- Variability is not automatically noise.
- Temporal structure can reveal organization that means and standard deviations cannot show.

The central teaching claim is:

> Descriptive statistics summarize the amount and spread of behavior, MFDFA models the scale-dependent organization of behavioral fluctuations, and RQA models the recurrence and stability of behavioral states. Together, these methods allow observed behavior to be treated as a trace of the evolving perception-action system during task performance.

## Analysis Roles

### Summary And Descriptive Statistics

Descriptive statistics provide the first layer of behavioral understanding. They answer questions about center, spread, range, distribution, and group or condition differences.

They are necessary because they establish the basic empirical shape of the data. However, they often collapse temporal order.

Core question:

> What happened overall?

### MFDFA

MFDFA asks whether fluctuations in a behavioral time series are organized similarly across time scales or whether small, typical, and large fluctuations follow different scaling rules.

MFDFA is especially useful when the researcher wants to discuss scale-dependent organization, long-range dependence, heterogeneous variability, or multifractal structure.

Core question:

> How is behavioral variability organized across time scales?

### RQA

RQA reconstructs behavior as a trajectory through state space and quantifies when the system returns to similar states or repeats similar sequences.

RQA is especially useful when the researcher wants to discuss stability, recurrence, transitions, repeated patterns, rigidity, exploration, or changes in system state.

Core question:

> How does the behavioral system revisit, stabilize, or transition between states?

### Integrated Interpretation

The integrated layer prevents the methods from being treated as interchangeable. The goal is not to make all measures tell the same story. The goal is to understand how each method contributes a different view of the same task.

Core question:

> What kind of perception-action organization is suggested when amount, scale structure, and state recurrence are considered together?

## Planned Folder Structure

```text
D:\ResearchWorkbook
  00_Project_Blueprint.md
  README.md
  01_Foundations
    01_Perception_Action_Framework.md
    02_Time_Series_Thinking.md
    03_Why_Nonlinear_Methods.md
  02_Method_Guides
    01_Descriptive_Statistics.md
    02_MFDFA.md
    03_RQA.md
    04_Integrated_Interpretation.md
  03_Workbook
    01_Data_Dictionary_Template.md
    02_Preprocessing_Checklist.md
    03_Descriptives_Workflow.md
    04_MFDFA_Workflow.md
    05_RQA_Workflow.md
    06_Reporting_Templates.md
  04_Visual_Aids
    individual_methods
    integrated_framework
    perception_action_model
  05_Code_Templates
    R
    Python
  06_Example_Data
  07_Citations
    references.bib
    citation_notes.md
```

## Citation Strategy

The workbook should include citations in a way that supports learning without overwhelming the reader.

### Citation Layers

1. Foundational method citations.
2. Applied interpretation citations.
3. Software or package citations.
4. Optional further reading.

### Candidate Citation Areas

Descriptive statistics:

- Basic statistical reasoning.
- Data visualization and exploratory data analysis.
- Robust summaries and distribution-aware reporting.

MFDFA:

- Original or foundational MFDFA papers.
- Multifractal formalism.
- Detrended fluctuation analysis.
- Applied behavioral or physiological uses of multifractal analysis.

RQA:

- Recurrence plots.
- Recurrence quantification analysis.
- State-space reconstruction.
- Applied behavioral, movement, or cognitive science uses of RQA.

Perception-action:

- Ecological psychology.
- Embodied cognition.
- Coordination dynamics.
- Active perception and perception-action coupling.

## Interpretation Guardrails

### General

- Do not infer mechanism directly from one measure.
- Do not treat complexity as automatically better.
- Do not interpret a plot without checking data quality.
- Do not compare participants or conditions unless preprocessing and parameters were comparable.
- Do not use nonlinear methods as a substitute for understanding the task.

### Descriptive Statistics

- Means can hide distribution shape.
- Standard deviations do not reveal temporal organization.
- Group summaries can hide individual dynamics.

### MFDFA

- A broad spectrum suggests heterogeneous scaling, not a specific psychological cause by itself.
- Positive q emphasizes larger fluctuations; negative q emphasizes smaller fluctuations.
- Scale-range choices matter.
- Detrending order matters.
- Short or noisy time series can produce unstable spectra.

### RQA

- Recurrence measures depend on embedding, delay, radius, and norm.
- High recurrence is not automatically good or bad.
- Laminarity may reflect stability, pausing, rigidity, or task constraints depending on the signal and context.
- A recurrence plot should be inspected visually before relying on summary measures.

## Build Order

The project should be built in this order:

1. Project blueprint.
2. Perception-action framework.
3. Integrated method overview.
4. Individual method guides.
5. Data dictionary and preprocessing checklist.
6. Visual aids.
7. Code templates.
8. Example data walkthrough.
9. Reporting templates.
10. Final review for consistency, citations, and accessibility.

## Definition Of Done

The workbook is complete when a TA or RA can:

1. Identify the required data columns.
2. Clean and prepare a behavioral time series.
3. Run descriptive statistics, MFDFA, and RQA using documented parameters.
4. Read the main output plots and tables.
5. Explain what each method contributes.
6. Avoid common overinterpretations.
7. Write a cautious results paragraph.
8. Connect the analysis back to perception-action theory.

