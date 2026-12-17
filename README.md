# Compilation and Specification Fidelity in Lean 4

Reproduction materials for the elementary-mathematics case study by Hiromitsu Tokita. This package reruns verification on archived answers; it does not regenerate model responses or independently repeat the specification reviews.

## Reproduce the recorded Lean checks

Use Python 3 and the [official Lean 4.35.0 release](https://github.com/leanprover/lean4/releases/tag/v4.35.0), commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`. Mathlib is not needed.

```sh
python3 reproduce.py --lean /absolute/path/to/lean
```

If the pinned version is available as `lean` on your PATH, omit the flag. The runner checks source hashes before doing any work, runs the original verifier on a temporary copy, applies the two checked repairs to that copy, and compares all 48 statuses, exit codes and kernel dependencies for both runs. It does not alter the archived first-pass files or call a model.

| Checks | First pass | After repair |
| --- | ---: | ---: |
| gpt-6.3-astra | 24/24 | 24/24 |
| gpt-6.2-astra | 22/24 | 24/24 |
| Total | 46/48 | 48/48 |

## What to inspect

- `prompts.json` and `sealed/reference.tsv`: 24 source tasks and their reference conditions.
- `sealed/protocol.md`, `frozen_at.txt`, and `freeze.sha256`: original design snapshot. It records the original plan; see the report and review rubric for what actually happened.
- `gen_63/` and `gen_62/`: exact first-pass answers. Each model received the same task batch, at the recorded medium reasoning setting.
- `repairs/`: two patched Lean files and line-level diffs for A03 and F02. Neither theorem declaration changed.
- `sealed/mapping.csv`: file checksums and artifact IDs of the form model–task. These IDs are not the private blind-review IDs.
- `expected/` and `REVIEW.md`: stored verification results, anonymized aggregate ratings, and the specification-review rubric.

The main experiment observed no specification mismatches and does not measure mismatch detection sensitivity or rank models generally. The review totals are documentary evidence, not an outcome computed by Lean. No raw reviewer records, unrelated workspace files, or conversation traces are included.
