N = 10; 

% C is the Identity Matrix (I)
C = eye(N); 

% H is set to zero to satisfy the constraint H_i + Sum_j(C_ij) = 1
H = zeros(N, 1); 

disp('H values (must be zero)');
disp(H);
disp('C matrix (Identity)');
disp(C);

tspan = [0 10];
% All Q_i(0) values generated randomly
Q0 = rand(N, 1); 
disp('Q0 values')
disp(Q0)

% Make sure your ODE function is named 'ode_system_forN_CI' 
% or change the handle to 'ode_system_forN' if that's its name
% Assuming you fixed the ODE function as suggested in the previous response:
[t, Q] = ode45(@(t, Q) ode_system_forN_CI(t, Q, H, C), tspan, Q0); 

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
title(['ODE System Simulation (N=', num2str(N), ', C=I)']);
xlabel('Time (t)');
ylabel('Q_i');
legend(legend_labels, 'Location', 'bestoutside');
grid on;