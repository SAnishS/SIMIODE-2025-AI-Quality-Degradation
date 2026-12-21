function dQdt = ode_system_forN_CI(t, Q, H, C)
% t: Time
% Q: Current state vector (N x 1)
% H: H vector (N x 1)
% C: C matrix (N x N)

N = length(Q); % Determine the size N from the input vector Q
dQdt = zeros(N, 1); % Initialize the output vector

for i = 1:N
    % Get the i-th row of the input matrix C: C(i, :) (1 x N vector)
    C_row_i = C(i, :);
    
    % Calculate the summation term: Sum_{j=1}^{N} C_{ij} * Q_j
    % This is the dot product of the i-th row of C and the vector Q.
    % In MATLAB, the dot product of a (1 x N) vector and an (N x 1) vector 
    % is simply the standard matrix multiplication.
    sum_term = C_row_i * Q; % This is the scalar: Sum_{j=1}^{N} C_{ij} * Q_j
    
    % Final differential equation for Q_i:
    % dQdt(i) = H(i) + (Sum_{j=1}^{N} C_{ij} * Q_j) * Q_i - Q_i
    dQdt(i) = H(i) + (sum_term * Q(i)) - Q(i);
end
% dQdt is the N x 1 vector of derivatives
end
