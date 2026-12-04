# Experiments

## jsmaze4-unicursal-experiment (July 26-27, 2025)

Uncommitted work on the unicursal (single-path) maze generator in jsmaze4.html,
saved here before reverting the file to pull in changes made elsewhere.

- `jsmaze4-unicursal-experiment.patch` - diff against commit b717020
- `jsmaze4-unicursal-experiment.html` - full copy of the modified file
- `../test_unicursal.html` - scratch test harness from the same session

Contents of the change:

1. `Maze.maze_styles.unicursal` rewritten as an iterative spanning-tree walk.
   NOTE: this version is not correct. A depth-first ordering of a spanning
   tree is not a Hamiltonian path, so consecutive cells in the walk may not
   share a wall and the result is disconnected corridors.
2. Two new, uncalled Maze methods: `unicursal_advanced` (heuristic
   Hamiltonian-path search with three neighbor-ordering strategies; the
   recursive call drops the strategy argument so only strategy 0 ever runs)
   and `unicursal_limited_backtrack` (the original recursive backtracker
   with an attempt cap).
3. Minor ES6 cleanup in the touched region.

Apply with: `git apply experiments/jsmaze4-unicursal-experiment.patch`
