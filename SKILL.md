---
name: cv-making
description: Use when creating, rewriting, formatting, or polishing a one-page resume or CV in LaTeX, especially for software engineering, data science, machine learning, AI, or quantitative roles.
---

# CV Making

Produce a finished, ATS-readable, one-page CV from supplied evidence. The rendered PDF—not the LaTeX source—is the ground truth.

## Canonical files

- Treat `resume/resume.tex` in this skill folder as the single persistent source of truth.
- Treat `resume/resume.pdf` as the latest verified build. Update both files in place; do not create dated, numbered, or alternate CV source/PDF files.
- When invoked without another explicit source path, edit the canonical `.tex`; never start a new `.tex`.
- If the user explicitly supplies a replacement `.tex`, replace the canonical source with it, then build and validate the canonical PDF.
- Preserve earlier versions through Git history. Do not commit LaTeX auxiliary files or rendered inspection images.

## Required reference

Read [references/action-verbs.md](references/action-verbs.md) before writing or materially rewriting bullets.

## Evidence and bullets

- Preserve facts. Never invent metrics, scope, technologies, rankings, ownership, or impact.
- Calibrate ownership precisely: use verbs such as `built` or `architected` only for work the candidate owned; use `revamped`, `contributed`, or a specific implemented component for inherited or collaborative systems.
- Treat the user's latest factual correction as authoritative over earlier drafts, and remove superseded claims rather than blending conflicting versions.
- Quantify only from supplied evidence. Keep claims qualitative when no defensible metric exists.
- Compare like-for-like outcomes. When evidence contrasts manual effort or turnaround with automated execution time, label each clearly and avoid implying that system runtime includes human review or approval.
- Tailor emphasis to a supplied role or job description while keeping claims truthful.
- Prioritize demonstrated business, product, user, or engineering outcomes; use technical details to explain how the result was achieved.
- Do not treat a list of tools or implementation steps as impact. When evidence permits, state the improved speed, quality, reliability, scale, coverage, or decision enabled.
- Each internship and project has 2–4 bullets unless explicitly overridden.
- Start each completed-work bullet with a precise past-tense action verb and make it exactly one visual line in the final PDF.
- Prefer `Action + what + how/why + supported result`; keep bullets in an entry visually similar in length and minimize repeated opening verbs.
- Separate the candidate's contribution from the broader team's system or result; include team-level impact only when the supplied evidence supports a clear connection.
- Tighten wording before changing typography or margins. Never delete technical substance or change meaning merely to prevent wrapping.

## Update workflow

1. Inspect the canonical source, supplied evidence, and any job description. Modify only `resume/resume.tex` unless the user explicitly requests another deliverable.
2. Preserve the existing content and visual language unless a change is required. Centralize spacing instead of stacking local negative `\\vspace` fixes.
3. Run `scripts/build.sh`. It compiles the canonical source and replaces the canonical PDF only after a successful build.
4. Confirm exactly one page, render the latest PDF to PNG at readable resolution, visually inspect every page, and extract its text for ATS checks.
5. Revise the canonical source, rebuild, and reinspect until every validation item passes.
6. Keep only `resume/resume.tex` and `resume/resume.pdf` as résumé deliverables. Commit and push them with the skill when the user requests repository synchronization.

Do not claim completion from source review or compilation alone. Completion requires visual inspection of the latest canonical PDF.

## Layout priority

When content does not fit: remove redundancy, compress low-relevance content, normalize spacing, then make small readable typography or margin changes. Never use unreadably small type, clipped content, cramped line spacing, or extreme margins.

## Validation gate

- [ ] Build exits successfully and produces `resume/resume.pdf` from `resume/resume.tex`.
- [ ] PDF is exactly one page with no clipping, overlap, or blank page.
- [ ] Every internship/project has 2–4 bullets unless explicitly overridden.
- [ ] Every bullet occupies exactly one rendered line and bullets within entries have balanced lengths.
- [ ] Opening verbs are accurate, strong, role-relevant, and minimally repeated.
- [ ] Every number and impact claim is traceable to supplied evidence.
- [ ] Spacing, dates, locations, headings, bullets, and columns align consistently.
- [ ] Typography is comfortably readable at normal zoom.
- [ ] ATS text is selectable, extractable, and follows a sensible order with standard headings.
- [ ] Links and contact details render correctly.
- [ ] The delivered canonical files correspond exactly to the visually inspected build.
