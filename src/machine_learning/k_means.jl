"""
   A K-Means algorithm for data clustering

# Brief:
    The algorithm takes n-dimensional points represented as a vector where each element of that vector
    corresponds to one dimension of the point. In the beginning, the algorithm select k points.
    Every of the k points is used as a centre of the cluster. In each iteration, every of these k points
    is connected to the nearest points and moved, until it stops changing its position through iterations.

# For more informations:
    https://en.wikipedia.org/wiki/K-means_clustering

# Contributed by:- [Nikola Mircic](https://github.com/Nikola-Mircic)
"""

module KMeans

function _sq_distance(a::AbstractVector{T}, b::AbstractVector{S}) where {T<:Number,S<:Number}
    if length(a) != length(b)
        throw(
            DimensionMismatch(
                "points must have the same dimension (got $(length(a)) and $(length(b)))",
            ),
        )
    end
    acc = zero(float(real(promote_type(T, S))))
    @inbounds for (ai, bi) in zip(a, b)
        acc += abs2(ai - bi)
    end
    return acc
end

# A function that takes two points and returns the Euclidean distance
# between them
function distance(a::AbstractVector{T}, b::AbstractVector{S}) where {T<:Number,S<:Number}
    return sqrt(_sq_distance(a, b))
end

# A function that returns the centroid of a non-empty vector of points
function findMiddle(points::AbstractVector{<:AbstractVector{T}}) where {T<:Number}
    n = length(points)
    n == 0 && throw(ArgumentError("cannot compute centroid of empty cluster"))
    F = float(T)
    d = length(points[1])
    middle = zeros(F, d)
    for p in points
        if length(p) != d
            throw(DimensionMismatch("all points must have the same dimension"))
        end
        @inbounds for dim in 1:d
            middle[dim] += p[dim]
        end
    end
    inv_n = inv(convert(real(F), n))
    @inbounds for dim in 1:d
        middle[dim] *= inv_n
    end
    return middle
end

# Function that assigns each point to the nearest cluster and returns updated
# cluster centers
function moveClusters(
    k::Int,
    dim::Int,
    clusters::AbstractVector{<:AbstractVector{C}},
    points::AbstractVector{<:AbstractVector{T}},
) where {C<:Number,T<:Number}
    k <= 0 && throw(ArgumentError("number of clusters k must be positive"))
    F = float(promote_type(C, T))
    sums = [zeros(F, dim) for _ in 1:k]
    counts = zeros(Int, k)

    @inbounds for p in points
        min_dis = _sq_distance(p, clusters[1])
        idx = 1
        for c in 2:k
            d = _sq_distance(p, clusters[c])
            if d < min_dis
                min_dis = d
                idx = c
            end
        end
        counts[idx] += 1
        s = sums[idx]
        for j in 1:dim
            s[j] += p[j]
        end
    end

    temp_clust = Vector{Vector{F}}(undef, k)
    @inbounds for i in 1:k
        cnt = counts[i]
        if cnt == 0
            # Preserve existing center if a cluster becomes empty
            temp_clust[i] = convert(Vector{F}, copy(clusters[i]))
        else
            s = sums[i]
            inv_cnt = inv(convert(real(F), cnt))
            for j in 1:dim
                s[j] *= inv_cnt
            end
            temp_clust[i] = s
        end
    end

    return temp_clust
end

# MAIN FUNCTION
# Call this function to find k clusters for passed points
# If you want to have a limited number of iterations, set iter to any positive integer,
# else set it to 0 or any negative number
function cluster(
    k::Int,
    iter::Int,
    points::AbstractVector{<:AbstractVector{T}},
) where {T<:Number}
    k <= 0 && throw(ArgumentError("number of clusters k must be positive"))
    points_num = length(points)
    points_num == 0 && throw(ArgumentError("points must not be empty"))
    clust_dim = length(points[1])
    for p in points
        if length(p) != clust_dim
            throw(DimensionMismatch("all points must have the same dimension"))
        end
    end

    F = float(T)
    if points_num < k
        # If there are more requested clusters than points,
        # set coordinates of each cluster to 0
        return [zeros(F, clust_dim) for _ in 1:k]
    elseif points_num == k
        # Number of points and requested clusters are equal, so assign every
        # point to its own cluster (copied to avoid aliasing caller input)
        return [convert(Vector{F}, copy(p)) for p in points]
    end

    clusters = Vector{Vector{F}}(undef, k)
    @inbounds for clust in 1:k
        idx = 1 + ((clust - 1) * points_num) ÷ k
        clusters[clust] = convert(Vector{F}, copy(points[idx]))
    end

    if iter <= 0
        new_clust = moveClusters(k, clust_dim, clusters, points)
        while new_clust != clusters
            clusters = new_clust
            new_clust = moveClusters(k, clust_dim, clusters, points)
        end
        return clusters
    else
        for _ in 1:iter
            new_clust = moveClusters(k, clust_dim, clusters, points)
            if new_clust == clusters
                return clusters
            end
            clusters = new_clust
        end
        return clusters
    end
end
end
