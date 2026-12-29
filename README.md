# Profiling and Optimisation

An assignment to practice profiling and optimisation within Julia.

# Assignment 2

This assignment is dependent on completing Assignment 1 (Getting Started with Julia), making sure you have properly setup your working environment (VS Code + Git etc).

## Project Setup

Clone this project into a new folder on your local machine. Then, open a terminal in the root directory and start Julia. Next, activate the root environment and `instantiate` the project:
```txt
(@v1.8) pkg> activate .
  Activating project at `D:\Development\MPAGS\profiling-and-optimisation`

(Assignment2) pkg> instantiate
```

Next of all, add the `scripts` folder as a folder to your workspace in VS Code (`File->Add Folder to Workspace...`). Switch to the `scripts` environment in VS Code and start your REPL. First, instantiate the environment (see above). If you get issues with `Assignment2` not being registered, remove the package with `] rm Assignment2` and then `dev` it again with `dev ..`.

### Tips:

For plotting, use `Plots.jl` and only add this to the `scripts` environment. There are many different plotting libraries to choose from, but `Plots.jl` has good documentation online. `Plots.jl` as a unified front end for many different plotting libraries (uses `GR` by default, but can also change to use `matplotlib` easily). Most plotting packages in Julia will take a long time to precompile, and has a noticeable time to first plot, but all should work.

You can use different backends directly, or switch to a package like `Makie` (`GLMakie.jl` for OpenGL backend or `CairoMakie.jl` for Cairo backend (vector graphics)).

## Task: Nearest Neighbour Calculation

To start with, let's take an exercise from the Physics undergraduate Scientific Computing module: given a cloud of points, find the nearest neighbour of each point in the cloud. This exercise provides deliberately slow code provided in `src/neighbours.jl`. The purpose of this task is not to intimately understand the algorithm, but provide an equivalent, but much faster implementation. Along the way we will learn about concepts of optimisation.

1. Benchmark the `find_neighbours` in `scripts/main.jl` for the given inputs and note down the results in a comment (in terms of speed and memory allocations).
2. What is the computational complexity of this algorithm (i.e. how does time and memory usage increase with input `N`)?
3. Remove all the `println` statements and re-benchmark the function and note down the speed difference.
4. After removing the `println` statements, use `@code_warntype find_neighbours(rand(3, n))` to test whether the function `find_neighbours` is [**type-stable**](https://modernjuliaworkflows.org/optimizing/#type_stability). This will annotate your variables with their inferred type. A type stable function should have concrete types annotated (in blue), or perhaps small union types. If you see any abstract types (`Any`) in particular, this function is not type stable. This will lead to poor performance and more heap allocations. Use this technique on your own implementations later to ensure that your faster functions are type stable.
5. (Optional) Benchmark the time taken to run `find_neighbours` (with `println` statements removed) across several values of `N`. Plot these times vs `N` on an appropriate graph and construct a line of best fit to empirically support your answer to the previous question (a function for calculating the Least Squares of a straight line is given in `src/fitting.jl`). Using the empirical complexity, estimate how long it would take to calculate the nearest neighbours with an input of `3` dimensions and `10^9` particles. (**Tip**: If you suspect a polynomial runtime, you can fit a line to the log-log plot to work out the polynomial form.)
6. Implement a new function, `find_neighbours_fast` (found in `src/neighbours.jl`) which returns the same result as the original function, but using a much more efficient implementation of the algorithm. Do this process iteratively, and on each significant change, commit your code so that you have a record of the optimisations you have made. See if you are able to write a more **generic** and **efficient** implementation. You **do not** need to find a more efficient algorithm, just optimise it using techniques from the lectures.
7. Make sure your new implementation passes the unit tests (i.e. returns the correct output).
8. (Optional) Repeat Q4 for your fast implementation and compare the best fit approximation and plot the results on the same figure.
9. Write a new function `find_neighbours_fast!` which takes in two parameters `neighbours` and `point_cloud` and performs the same calculations but uses `neighbours` as a preallocated array. Make sure this algorithm is non-allocating by performing appropriate benchmarking & profiling. How does this compare with the original implementation?
10. What speedup were you able to achieve on the original implementation? Does this factor change with the size of the input tested?

While there are no explicit unit tests to make sure your optimised codes runs faster than the original code, you should make sure that this is the case before making your final submission. I will run benchmark all the submissions to make sure that your "fast" version of the code is faster than the original code (without the `println` statements).

## Rules

1. You are allowed to edit the function signature (i.e. add arguments), but make sure that the unit tests also add these arguments. Most should not need to modify the function signature, but if you are using `Val` types, this may be necessary.
2. You are allowed to bring in additional packages such as `LoopVectorization.jl` to help improve the performance of your code.
3. You are **not** allowed to explicitly use parallelisation to speed up this code (using BLAS is fine).