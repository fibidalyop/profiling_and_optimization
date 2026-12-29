using Assignment2
using TestItemRunner
using Test

@testitem "Test 3D Correct Algorithm (non-mutating)" begin
    using BSON: @load
    test_dir = @__DIR__ 
    path = joinpath(test_dir, "results", "3d.bson")

    @load path point_cloud neighbours

    @test isequal(find_neighbours_fast(point_cloud), neighbours)    
end
@testitem "Test 4D Correct Algorithm (non-mutating)" begin
    using BSON: @load
    test_dir = @__DIR__ 
    path = joinpath(test_dir, "results", "4d.bson")

    @load path point_cloud neighbours
    @test isequal(find_neighbours_fast(point_cloud), neighbours)    
end
@testitem "Test 3D Correct Algorithm (mutating)" begin
    using BSON: @load
    test_dir = @__DIR__ 
    path = joinpath(test_dir, "results", "3d.bson")

    @load path point_cloud neighbours
    output_neighbours = zeros(Int, length(neighbours))
    @test isequal(find_neighbours_fast!(output_neighbours, point_cloud), neighbours)
    # Make sure output neighbours is correctly mutated by the in-place function      
    @test isequal(output_neighbours, neighbours)
end
@testitem "Test 4D Correct Algorithm (mutating)" begin
    using BSON: @load
    test_dir = @__DIR__ 
    path = joinpath(test_dir, "results", "4d.bson")

    @load path point_cloud neighbours
    output_neighbours = zeros(Int, length(neighbours))
    @test isequal(find_neighbours_fast!(output_neighbours, point_cloud), neighbours)
    # Make sure output neighbours is correctly mutated by the in-place function      
    @test isequal(output_neighbours, neighbours)
end

@testitem "Test minimum allocations" begin
    using BenchmarkTools
    N = 64
    dim = 3
    seed = 42
    point_cloud = generate_point_cloud(dim, N; seed)
    neighbours = zeros(Int, N)
    min_allocs = @ballocated zeros(Int, $N)
    @test min_allocs == @ballocated find_neighbours_fast($point_cloud);
    @test (@ballocated find_neighbours_fast!($neighbours, $point_cloud)) == 0;
end

@run_package_tests
