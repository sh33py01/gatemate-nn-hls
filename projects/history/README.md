# Early runs (history)

Early runs, kept as they are (names as on disk). They are the steps of the float32 MyNet
flow described in the top-level README ("What had to be changed ..."); the mapping below is by
name and NOT re-verified file by file:
* baseline, sim: first Bambu runs (default MLIR lowering)
* sim_bareptr: bare-pointer calling convention (fix 1)
* sim_noheap: no heap / weights on chip (fix 2)
* sim_share: shared floating-point units (fix 3)
* sim_nt, sim_n1, sim_11, regress: transpose folding (fix 4) and regression runs
* jet int_M*, pk_M*: earlier versions of the integer-C generator (the final sweep is rf_M*)
* phaseA_probe: phase-A device check on a small probe kernel
* board_*: board builds whose versions.txt does not name the Bambu run they used
