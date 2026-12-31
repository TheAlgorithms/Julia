"""
    linear_regression(X::AbstractMatrix, Y::AbstractMatrix, alpha::Real, iterations::Integer)

    Linear Regression Algorithm using Gradient Descent 
    to find the best fit line for the data.
    
    Arguments :
        - X : Training data set of shape [m x n]
        - Y : Labels corresponding to the training data set of shape [m x 1]
        - alpha : Learning rate
        - iterations : Number of iterations to train
    Returns :
        - W : Weight vector 
        - b : Bias
        - J_history : Cost Function History

    

    gradient_descent(W::Matrix, b, X::Matrix, Y::Matrix, alpha::Float64, num_iters::Int64)
  
    Performs gradient descent to learn W and b

    Arguments
        - `W`: matrix of weights
        - `b`: bias vector
        - `X`: matrix of features
        - `Y`: vector of labels
        - `alpha`: learning rate ( generally ranges from 0.01 to 0.00001 )
        - `num_iters`: number of iterations to run gradient descent

    Returns:
        - `W`: matrix of weights
        - `b`: bias vector
        - `J_history`: vector of cost values after each iteration


    
    # Contributors:- [Navaneeth Sharma](https://github.com/Navaneeth-Sharma) 
"""

function gradient_descent(
    W::AbstractMatrix,
    b::Real,
    X::AbstractMatrix,
    Y::AbstractMatrix,
    alpha::Real,
    num_iters::Integer,
)
    n, m = size(X)
    if m == 0
        throw(ArgumentError("training set must not be empty"))
    end
    if size(Y, 2) != m || size(Y, 1) != 1
        throw(
            DimensionMismatch(
                "Y must have shape (1, $m), got $(size(Y))",
            ),
        )
    end
    if size(W) != (n, 1)
        throw(
            DimensionMismatch(
                "W must have shape ($n, 1), got $(size(W))",
            ),
        )
    end
    T = float(promote_type(eltype(W), typeof(b), eltype(X), eltype(Y), typeof(alpha)))
    W_cur = Matrix{T}(W)
    b_cur = convert(T, b)
    inv_m = inv(convert(T, m))
    step = convert(T, alpha) * inv_m
    half_inv_m = inv_m / 2
    Yt = Y'
    J_history = Vector{T}(undef, max(0, num_iters))

    @inbounds for i in 1:num_iters
        err = X' * W_cur .+ b_cur .- Yt
        dW = X * err
        db = sum(err)
        J_history[i] = half_inv_m * sum(abs2, err)
        # Simultaneous update using the same residual `err`
        W_cur .-= step .* dW
        b_cur -= step * db
    end
    return W_cur, b_cur, J_history
end

function linear_regression(
    X::AbstractMatrix,
    Y::AbstractMatrix,
    alpha::Real,
    num_iters::Integer,
)
    T = float(promote_type(eltype(X), eltype(Y), typeof(alpha)))
    W = zeros(T, size(X, 1), 1)
    b = zero(T)
    return gradient_descent(W, b, X, Y, alpha, num_iters)
end

# Function to predict the output of a given data matrix (features x samples)
function predict(X::AbstractMatrix, W::AbstractMatrix, b::Real)
    return X' * W .+ b
end
