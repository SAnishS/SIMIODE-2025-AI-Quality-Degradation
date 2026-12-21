
% Steady-state solver
% Script relies on the variables H (N x 1) and C (N x N)
% being present in the MATLAB workspace. Please ensure to run the 
% system setup/simulation script (e.g., 'main_simulation_forN.m') 
% immediately before running this analysis script.

% Check if H and C exist in the workspace
if ~(exist('H', 'var') == 1 && exist('C', 'var') == 1)
    error('H and C matrices not found in the workspace. Please run the script that defines H and C before running this analysis.');
end

% Determine N from the existing H vector just in case
N = size(H, 1); 

fprintf('System size N = %d\n', N);

% The fsolve function requires an initial guess, Q0_guess.
% 0.5 is used here
Q0_guess = 0.5 * ones(N, 1); 

% Define the options for fsolve
options = optimoptions('fsolve', 'Display', 'iter', 'TolFun', 1e-8);

% Call fsolve to find Q_is such that steady_state_equations(Q_is) = 0
% We pass the H and C matrices as extra parameters using an anonymous function.
[Q_is, fval, exitflag, output] = fsolve(@(Q) steady_state_equations(Q, H, C), Q0_guess, options);

if exitflag > 0
    fprintf('\nSteady State Obtained\n');
    fprintf('Exit Flag: %d\n', exitflag);
    fprintf('Number of iterations: %d\n', output.iterations);
    
    disp('Steady State Vector Q_is:');
    disp(Q_is);
    
    % Verify the residuals (should be close to zero)
    fprintf('Max Residual Error (fval): %.2e\n', max(abs(fval)));
else
    fprintf('\nfsolve failed to converge\n');
    fprintf('Check initial guess or run a longer simulation.\n');
end