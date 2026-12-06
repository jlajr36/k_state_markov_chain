%% HIL System Markov Chain Simulation
% Assignment: 4-State Discrete Time Markov Chain
clc; clear; close all;

%% 1. System Parameters
% Outcome vector O: [Nominal, Noise, Fault, E-Stop]
O = [10, 2, -5, -20]; 

% Transition Matrix P (Rows sum to 1.0)
P = [0.70, 0.20, 0.08, 0.02;  % S1: Nominal
     0.50, 0.35, 0.10, 0.05;  % S2: Transient Noise
     0.20, 0.30, 0.40, 0.10;  % S3: Fault Injection
     0.10, 0.00, 0.30, 0.60]; % S4: E-Stop

N = 1000; % Total simulation steps (N = 100 to 1000)

%% 2. Run Single Simulation Trial
currentState = 1; % Start at S1 (n = 0)
cumulativeTotal = zeros(1, N);
runningSum = 0;

for n = 1:N
    probRow = P(currentState, :);
    r = rand();
    nextState = find(r <= cumsum(probRow), 1, 'first');
    
    currentState = nextState;
    runningSum = runningSum + O(currentState);
    cumulativeTotal(n) = runningSum;
end

%% 3. Plotting cumulative outcome T_N vs N
figure('Name', 'HIL Markov Chain Simulation', 'Color', 'w');
plot(1:N, cumulativeTotal, 'b-', 'LineWidth', 1.8);
grid on;
xlabel('Step Count (N)', 'FontSize', 12, 'FontWeight', 'bold', 'Color', [0 0 0]);
ylabel('Cumulative Outcome T_N', 'FontSize', 12, 'FontWeight', 'bold', 'Color', [0 0 0]);
title('Cumulative Outcome T_N vs Time Steps N (HIL Bench Test)', 'FontSize', 14, 'Color', [0 0 0]);
xlim([100, 1000]); % Focus plot on N = 100 to 1000
set(gca, 'XColor', [0 0 0], 'YColor', [0 0 0], 'FontWeight', 'bold');

%% 4. (Optional) Run 5 Monte Carlo Trials for Comparison
hold on;
for trial = 1:5
    cState = 1;
    cTotal = zeros(1, N);
    rSum = 0;
    for n = 1:N
        pRow = P(cState, :);
        r = rand();
        nextState = find(r <= cumsum(pRow), 1, 'first');
        cState = nextState;
        rSum = rSum + O(cState);
        cTotal(n) = rSum;
    end
    plot(1:N, cTotal, '--', 'LineWidth', 1.0, 'DisplayName', sprintf('Trial %d', trial));
end
legend('Primary Trial', 'Trial 1', 'Trial 2', 'Trial 3', 'Trial 4', 'Trial 5', 'Location', 'northwest');