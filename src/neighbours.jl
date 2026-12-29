function find_neighbours(point_cloud)
    dim, N = size(point_cloud)
    dist_matrix = zeros(Number, N, N)
    matched_indices = []
    for a in 1:N
        for b in 1:N
            dist_matrix[a, b] = 0.0
            offx = 0
            if point_cloud[1, a] <= 0.25
                if point_cloud[1, b] >= 0.75
                    offx = 1.0
                end
            end
            if point_cloud[1, a] >= 0.75
                if point_cloud[1, b] <= 0.25
                    offx = -1.0
                end
            end
            dist_matrix[a, b] = dist_matrix[a, b] + (point_cloud[1, a] - point_cloud[1, b] + offx)^2
        end
        println("N = $a done x")
    end
    #
    for a in 1:N
        for b in 1:N
            offy = 0
            if point_cloud[2, a] <= 0.25
                if point_cloud[2, b] >= 0.75
                    offy = 1.0
                end
            end
            if point_cloud[2, a] >= 0.75
                if point_cloud[2, b] <= 0.25
                    offy = -1.0
                end
            end
            dist_matrix[a, b] = dist_matrix[a, b] + (point_cloud[2, a] - point_cloud[2, b] + offy)^2
        end
        println("N = $a done y")
    end
    for a in 1:N
        for b in 1:N
            offz = 0
            if point_cloud[3, a] <= 0.25
                if point_cloud[3, b] >= 0.75
                    offz = 1.0
                end
            end
            if point_cloud[3, a] >= 0.75
                if point_cloud[3, b] <= 0.25
                    offz = -1.0
                end
            end
            dist_matrix[a, b] = dist_matrix[a, b] + (point_cloud[3, a] - point_cloud[3, b] + offz)^2
            dist_matrix[a, b] = sqrt(dist_matrix[a, b])
        end
        println("N = $a done z")
    end
    #
    for a in 1:N
        min_dist = 1e10
        nearest_neighbour = nothing
        for c in 1:N
            if a != c
                if dist_matrix[a, c] < min_dist
                    nearest_neighbour = c
                    min_dist = dist_matrix[a, c]
                end
            end
        end
        push!(matched_indices, nearest_neighbour)
    end

    return matched_indices
end

function find_neighbours_fast(point_cloud)
    # TODO: Implement a faster version of the original function here!
    # Your implementation should aim to be more generic and execute faster than the 
    # original algorithm. Feel free to simply call the in-place version below.
    return find_neighbours(point_cloud)
end
function find_neighbours_fast!(neighbours, point_cloud)
    # TODO: Implement a faster version of the original function
    # This function should mutate the first argument to store the output in that memory.
    # Users should be able to call `find_neighbours_fast!(neighbours, point_cloud)` on a
    # line and expect `neighbours` to contain the output values.
    return find_neighbours(point_cloud)
end