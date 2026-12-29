using Revise
using Assignment2
using Plots
using BenchmarkTools
using Random

N = 64
dim = 3
seed = 42
point_cloud = generate_point_cloud(dim, N; seed=seed)

neighbours = find_neighbours(point_cloud);