---
status: "accepted"
date: 2026-12-06
decision-makers: David Conneely
---

# 18. Whether the eval guide relies on skills kept elsewhere

## Context and Problem Statement

`docs/howto/run-the-agent-evals.md` held two kinds of material: this repository's commands,
scenarios and scoring, and a general method for evaluating agent instructions - how many sessions,
which significance test, controls, grading, and what each agent's command-line tool does that its
documentation omits. The general method now lives in two skills, `evaluating-agent-instructions` and
`running-agent-clis`, in the owner's public `skills` repository, where other repositories use it and
its CLI facts are re-checked against new versions.

Keeping both copies means the guide drifts from the skills: by the time the skills existed, the
guide's OpenCode command already lacked a setting they recorded. Removing the copy means a
contributor needs the skills to follow the method. The `check-pii` hook refuses a URL that contains
the owner's account name, so the guide cannot link to them.

## Considered Options

- The guide holds this repository's process and names the skills for the general method
- The guide stays self-contained, repeating the general method
- Copies of the skills are kept in this repository

## Decision Outcome

Chosen option: **the guide holds this repository's process and names the skills for the general
method**, because one copy of the method, maintained where it is re-checked, cannot drift from the
guide.

The guide says where the skills are and how to install them, without a URL. It keeps every fact a
reader needs at the point of setting a command, such as a path form, even where a skill also has it.

This does not make the skills product: nothing an adopter receives refers to them.

### Consequences

- Good, because a correction to the method or a CLI fact is made once, in the skills.
- Good, because the guide is shorter and holds only what this repository decides.
- Bad, because a contributor without the skills installed has to fetch another repository to follow
  the method.
- Bad, because a change in the skills can make the guide's references untrue without a change here,
  and nothing checks for it.
- Neutral: copies kept here were rejected because they drift as the guide's own text did, and add a
  second repository's files to maintain.
