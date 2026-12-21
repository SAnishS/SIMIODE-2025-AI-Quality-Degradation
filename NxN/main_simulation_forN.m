N = 1; 
H = zeros(N, 1); % Some necessary initialization bruh

% 1. Manually input H_i values

H(1) = 0;
%H(2) = 0;
%H(3) = 0;
%H(4) = 0;
%H(5) = 0;
%H(6) = 0.4;
%H(7) = 0.4;
%H(8) = 0.4;
%H(9) = 0.4;
%H(10) = 0.4;

% random_indices = [1:N]; 

% num_random_values = length(random_indices);

% H(random_indices) = rand(num_random_values, 1);
% pls comment the above code so that the thing works

% All elements of H are between 0 and 1
H = min(H, 1); 

% C (N x N matrix) randomly generated
C = rand(N, N);
C(C < 0) = 0;

% Subject to the constraint H_i + Sum_j(C_ij) = 1

for i = 1:N
    required_C_sum = 1 - H(i);

    current_C_sum = sum(C(i, :));

    scaling_factor_for_C = required_C_sum / current_C_sum;

    C(i, :) = C(i, :) * scaling_factor_for_C;
end

disp('H values');
disp(H);
disp('C matrix');
disp(C);

tspan = [0 10];

% All Q_i(0) values generated randomly
% Used rand(N, 1) to generate random numbers uniformly distributed between 0 and 1.
Q0 = rand(N, 1); 

% Manual input for specific Q_i(0) values with Q0(i) = n; ,
% Where n:={0<n<1} to overwrite random values
%Q0(1) = 0.5;
%Q0(2) = 0.5;
%Q0(3) = 0.5;
%Q0(4) = 0.5;
%Q0(5) = 0.5;
%Q0(6) = 0.5;
%Q0(7) = 0.5;
%Q0(8) = 0.5;
%Q0(9) = 0.5;
%Q0(10) = 0.5;

disp('Q0 values')
disp(Q0)

[t, Q] = ode45(@(t, Q) ode_system_forN(t, Q, H, C), tspan, Q0);

% Plotting
figure;
legend_labels = cell(1, N);

colormap_data = jet(N); 

hold on;
for i = 1:N
    
    current_color = colormap_data(i, :);

    plot(t, Q(:,i), '--', ...
         'LineWidth', 2, ...
         'Color', current_color);
    
    legend_labels{i} = ['Q_', num2str(i)];
end
hold off;

title(['ODE System Simulation (N=', num2str(N), ')']);
xlabel('Time (t)');
ylabel('Q_i');
legend(legend_labels, 'Location', 'bestoutside');
grid on;