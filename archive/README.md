# Archive (not part of the comparison)

* `bambu_only/`: Bambu re-runs that were not built for the board, and failed attempts. Numbers
  from them are quoted in the thesis only where stated (e.g. the 10 ns / 11 ns clock check).
* `early_runs/`: the first float32 MyNet runs while the flow was being made to work (the fixes
  in the top-level README, "What had to be changed"), the earlier versions of the jet integer-C
  generator (jet int_M*, pk_M*; the final sweep is rf_M*) and the phase-A probe kernel. The
  mapping of these folder names to the individual fixes is by name and NOT re-verified.
* `first_version/`: the first 8-bit study (projects 07-11 until Dec 2026: gather convolution,
  MULT=2 ADD=4, phase-A device runs), replaced in projects/ by the corrected version
  (`../results/mynet8_correction_dec2026.md`). Same layout as projects/.
* `boards/`: board builds that are not the final build of a compilation in projects/ (earlier
  attempts, stopped routing runs, other seeds), with their logs.
