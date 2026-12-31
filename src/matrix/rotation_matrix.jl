"""
A 2D Rotation matrix is a mtrix that rotates a vector in a 2D real space by an angle theta.
For more info: https://en.wikipedia.org/wiki/Rotation_matrix

This function takes the angle `theta` in radians as input and returns a 2D Matrix which will rotate the vector by angle `theta`.
"""
function rotation_matrix(θ)
    s, c = sincos(θ)
    T = float(typeof(θ))
    rot_mat = Matrix{T}(undef, 2, 2)
    @inbounds begin
        rot_mat[1, 1] = c
        rot_mat[1, 2] = -s
        rot_mat[2, 1] = s
        rot_mat[2, 2] = c
    end
    return rot_mat
end
