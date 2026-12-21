function F = steady_state_equations(Q, H, C)
% steady_state_equations: Calculates the value of the function F(Q) = dQ/dt.
% This function is passed to fsolve, which attempts to find Q such that F(Q) = 0.
%
%   Q: The current state vector (N x 1)
%   H: The H vector (N x 1)
%   C: The C matrix (N x N)
%
%   F: The vector of residuals (N x 1), which must be driven to zero.

N = length(Q); % Determine the size N from Q
F = zeros(N, 1); % Initialize the output residual vector

for i = 1:N
    % The equation to solve for F(i) = 0 is:
    % H(i) + ( (Sum_{j=1}^{N} C_{ij} * Q_j) * Q_i ) - Q_i = 0
    
    % Calculate the summation term: Sum_{j=1}^{N} C_{ij} * Q_i
    sum_term_without_Qi = C(i, :) * Q; 

    % F(i) represents the value of dQ_i/dt
    F(i) = H(i) + (sum_term_without_Qi * Q(i)) - Q(i);
end

end