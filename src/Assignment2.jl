module Assignment2

include("neighbours.jl")
include("point_cloud.jl")
include("fitting.jl")

export find_neighbours, find_neighbours_fast, find_neighbours_fast!, generate_point_cloud
export calculate_lsq

end
