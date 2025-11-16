function simulateCase(x0, A, B, pSteps, k1Steps, T, Thold, numAverage, Qx, Qy, H, C1, C2, L, Delta, goal, plotId1, plotId2)
    
    % Feedback Gain at t0
    FG = cell(1, pSteps);
    for i = 1:pSteps
        FG{i} = zeros(2,7);
    end
    
    % Calculating for 10 times
    for w = 1:10
        KG = calculateKalmanGains(A, B, H, Qx, Qy, pSteps, FG, x0, C1, C2);
        FG = calculateFeedbackGains(A, B, H, k1Steps, pSteps, C1, C2, L, KG, Qx, Qy, T);
    end

    % Initialize storage for state and control inputs
    states = zeros(3, pSteps, 50);
    controls = zeros(size(B,2), pSteps-1, 50);


    % Simulation loop
    for i = 1:50
        [states(:,:,i), controls(:,:,i)] = simulateSystem(KG, FG, x0, A, B, Qx, Qy, H, pSteps, Thold, C1, C2, i, plotId1, goal);
    end

    % Calculate averages
    avgStates = mean(states, 3);
    avgStates = [avgStates; goal*ones(1,size(avgStates,2))];
    avgControls = mean(controls, 3);


    % Plotting results
    figure(plotId2);
    plot(avgStates', 'LineWidth', 2);
    title('Average States Over Time');
    xlabel('Time Step');
    ylabel('State Value');
    legend('eye', 'head', 'gaze','goal');

    % u
    figure();
    plot(avgControls', 'LineWidth', 2);
    title('Average Control Inputs Over Time');
    xlabel('Time Step');
    ylabel('Control Input Value');
    legend('eye', 'head');
end
