# Playbook: Performance Issue

**You own the measurement story. Tie every change to vetted numbers — never optimize from source reading alone.**

## Steps

1. **Capture and vet a baseline.**
   - Write down the exact claim you want to test (metric, percentile/unit, dataset/workload).
   - Capture a reproducible baseline trace/profile on the real workload before touching code.
   - Vet the baseline with the **Benchmark Checklist** below.

2. **Find the limiter, then apply the Performance Mantras in order (cheapest first):**
   Profile in a separate run (profilers distort timings) to pinpoint the actual bottleneck (CPU hot spot, I/O wait, lock contention, allocations, network round trips, load generator saturation). Then try in order and stop as soon as the target is met:
   1. **Don't do it.** Eliminate work whose result nothing uses.
   2. **Do it, but don't do it again.** Cache, memoize, or hoist invariant work.
   3. **Do it less.** Batch, coalesce, prune, or narrow the working set.
   4. **Do it later.** Defer off the critical path / lazy-load.
   5. **Do it when they're not looking.** Precompute or move off-peak.
   6. **Do it concurrently.** Parallelize independent work cleanly.
   7. **Do it cheaper.** Micro-optimize algorithms, data layouts, or allocations last.

3. **Apply one verified change at a time.**
   - If the optimization crosses module boundaries, apply `architect` first.
   - Measure after each distinct change (**Sequence Verifiable Units**). Revert anything whose gain falls inside run-to-run noise.

4. **Vet the post-fix measurement (Benchmark Checklist).**
   Before reporting or shipping any speedup/regression claim, check all 7 questions with run evidence:
   1. **Why not double?** Name the measured limiter that bounds current speed.
   2. **Was it tuned?** Compare release/production flags, batching, pools, warm/cold caches, and versions apples-to-apples.
   3. **Did it break physical/Amdahl limits?** Sanity-check against bandwidth, core count, and the changed component's share of total runtime.
   4. **Did it error?** Count non-success/error responses and verify output correctness (fast errors fake speedups).
   5. **Does it reproduce?** Run at least 5 alternating trials (`A, B, A, B, ...`) and report median + min–max range. A delta smaller than run-to-run spread is no measurable difference.
   6. **Does it matter end-to-end?** Show impact on the end-to-end user path alongside any micro-benchmark.
   7. **Did the work even happen?** Confirm lazy iterators, unawaited promises, caches, or dead-code elimination didn't skip the timed work.

   Mark the verdict **inconclusive** if you cannot name the limiter, a side ran untuned, or questions 4 and 7 were unchecked.

## Final Report

Lead with the verdict (**faster / slower / no measurable difference / inconclusive**), followed by:
- **Baseline -> Post-fix -> Delta** (with unit, trial count, median + range).
- **Measured limiter** before and after.
- **Exact benchmark command / artifact path** so a reviewer can rerun it.
