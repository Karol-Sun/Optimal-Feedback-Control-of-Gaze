function FG = calculateFeedbackGains(A, B, H, k1Steps, pSteps, C1, C2, L, KG, Qx, Qy, T)
    % INPUTS:
    % KG - Kalman gain (cell array)

    % OUTPUT:
    % FG - feedback gain (cell array)

    % Initialize the feedback gain matrix for each timestep
    % FG = zeros(size(B,2), size(A,1), pSteps);
    FG = cell(1,pSteps);

    % Start with the final value of P, propagate backwards
    Wx = H' * T * H;
    We = zeros(7,7);
    w = 0;

    for k = (pSteps-1):-1:1
        if k < k1Steps
            T = zeros(size(T));
        else
            T = T;
        end
        % Preperation
        Cx = C1' * B' * Wx * B * C1 + C2' * B' * Wx * B * C2;
        Ce = C1' * B' * We * B * C1 + C2' * B' * We * B * C2;
        
        % Calculate the feedback gain for the current timestep
        G = inv(L + Cx + Ce + B' * Wx * B) * B' * Wx * A;
        FG{k} = G;
        % u = -G*x; (x_estimate)

        % Update W
        K = KG{k};
        Wx_old = Wx;
        We_old = We;
        We = (A - A*K*H)' * We * (A-A*K*H) + G' * B' * Wx * A;
        Wx = H' * T * H + A' * Wx * A - G' * B' * Wx * A;
        w = trace(Wx_old * Qx + We_old * (Qx + A * K * Qy * K' * A'));

    end
end
