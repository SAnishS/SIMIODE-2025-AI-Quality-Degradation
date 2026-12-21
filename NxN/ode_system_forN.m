function dQdt = ode_system_forN(t, Q, H, C)
% t: Time
% Q: Current state vector (N x 1)
% H: H vector (N x 1)
% C: C matrix (N x N)

N = length(Q); % Determine the size N from the input vector Q
dQdt = zeros(N, 1); % Initialize the output vector

for i = 1:N
    % Calculate the summation term: Sum_{j=1}^{N} C_{ij} * Q_j * Q_i
    
    % The Q_i term for the entire summation is Q(i)
    % The remaining part is Sum_{j=1}^{N} C_{ij} * Q_j
    
    % You can use the dot product for efficient calculation of the sum:
    % C(i, :) is the i-th row of C (1 x N vector)
    % Q is the state vector (N x 1 vector)
    sum_term_without_Qi = C(i, :) * Q; % This is the scalar: Sum_{j=1}^{N} C_{ij} * Q_j

    % Final differential equation for Q_i:
    dQdt(i) = H(i) + (sum_term_without_Qi * Q(i)) - Q(i);
end

% dQdt is the N x 1 vector of derivatives
end