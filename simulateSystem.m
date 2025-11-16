function [plot_states, controls] = simulateSystem(KG, FG, x0, A, B, Qx, Qy, H, pSteps, Thold, C1, C2, i, plotId1,goal)
    % Initialize state and control arrays
    states = zeros(length(x0), pSteps); % x, true state
    plot_states = zeros(3, pSteps); % for plotting
    states_e = zeros(length(x0), pSteps); % x_e, for calculation
    controls = zeros(size(B,2), pSteps-1); % u

    % Set initial state
    states(:,1) = x0;
    states_e(:,1) = x0;
    plot_states(:,1) = zeros(3,1);
    y0 = H*x0;

    % Loop
    for k = 1:pSteps-1 % find T in cost function

        % Compute the control input
        K = KG{k};
        G = FG{k};
        x = states_e(:,k);
        controls(:,k) = -G*x; % u

        % Update the state
        % true
        x_new = A*states(:,k) + B * (controls(:,k) + C1 * controls(:,k) * randn() + C2 * controls(:,k) * randn()) + mvnrnd(zeros(size(x0)), Qx)';

        if k <= Thold % Apply holding if within hold period
            x_new(4:5) = 0; % head positions
        end

        states(:,k+1) = x_new;
        plot_states(:,k+1) = [x_new(1), x_new(4), x_new(1) + x_new(4)]';

        % estimate
        x_prior = A*states_e(:,k) + B*controls(:,k);

        if k <= Thold % Apply holding if within hold period
            x_prior(4:5) = 0;
        end

        y = H * x_new + mvnrnd(zeros(size(y0)), Qy)';
        states_e(:,k+1) = x_prior + K * (y - H*x_prior);

    end

    if i == 25
        s = plot_states;
        s = [s; goal*ones(1,size(s,2))];
        % Plotting results
        figure(plotId1);
        plot(s', 'LineWidth', 2);
        title('The 25th Case: States Over Time');
        xlabel('Time Step');
        ylabel('State Value');
        legend('eye', 'head', 'gaze','goal');

        % figure();
        % plot(controls', 'LineWidth', 2);
        % title('The 25th Case: Control Inputs Over Time');
        % xlabel('Time Step');
        % ylabel('Control Input Value');
        % legend('eye', 'head');
    end
end

% get x(1), x(4), x(1)+x(4) for plotting