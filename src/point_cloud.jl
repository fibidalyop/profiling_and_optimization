using Random

function generate_point_cloud(dim, N; seed=42)
    rng = Random.Xoshiro(seed)

    return rand(rng, Float64, dim, N)
end