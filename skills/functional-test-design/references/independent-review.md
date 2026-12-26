# Hand off the independent review

After the feature passes lint, start a fresh agent or session with the `functional-test-design-review` skill and the matching `functional-test-design` rules. Pass the project root, target Story ID, dated snapshot, feature path and how to access the project's requirement sources. Include the Story's `note.md` when present and relevant local evidence such as referenced screenshots. Let the reviewer find related Stories itself. Withhold draft reasoning and any earlier review. Supply the path to `coverage.md` without including its contents in the starting context.

For example, give the reviewer this task:

> Use functional-test-design-review to review this Story. Check the sources and feature against the design rules. Record those findings before opening coverage.md. Then check the actual trace and return both sets of findings. Leave the Story files for me to update.

If the tool supplies file contents directly, hold back the trace until the reviewer returns its independent findings. Then give the same reviewer the trace for the comparison. Retain both responses in order in `review.md`. Report a missing or unreviewed trace explicitly.

If skill discovery is unavailable, point the reviewer to `skills/functional-test-design-review/SKILL.md` in the supplied repository. Wait for the returned review. If a separate context or the skill is unavailable, or no result returns, report "independent review not run" and the reason. Same-session self-review does not satisfy this step.

## Act on the result

Save the reviewer's returned text unchanged in `requirements/<ISSUE_ID>/review.md`. Verify each finding against the cited source and record the decision in the design report.

- **Confirmed requirement issue.** Merge the question into `note.md`. Reuse its question ID if it already exists. For a new question, use the next free ID. Give the source quote and location, both sides of a conflict, the decision needed and the branch it affects. Preserve existing answers and other questions. Link affected atoms to the question in `coverage.md`. Keep the part of the case whose expected result is supported. Remove or defer the part that depends on the answer.
- **Confirmed design defect.** Correct the feature and trace. For a duplicate, retain any distinct outcome or boundary and update affected references after renumbering.
- **Rejected finding.** Give the source and reason. If an input could not be checked, record what remains unverified.
- **No open requirement issue.** Report the checked sources and the zero result. Leave existing question history intact.

Run lint again after edits. If a fix changes the meaning of a case, have the independent reviewer recheck the changed cases against their sources before reporting them as reviewed. Identify any changes still awaiting that check.
