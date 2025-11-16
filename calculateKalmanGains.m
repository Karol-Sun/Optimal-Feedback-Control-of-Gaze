function KG = calculateKalmanGains(A, B, H, Qx, Qy, pSteps, FG, x0, C1, C2)
    % Computes Kalman gains for each time step
    % Inputs:
    %   FG - feedback gain (cell array)
    %
    % Output:
    %   KG - Kalman gain (cell array)

    % t = 1
    Se = zeros(7,7);
    Sx = x0 * x0';
    Sxe = zeros(7,7);

    % Initialize variables
    KG = cell(1, pSteps); % Kalman Gain matrix array
    
    % Compute Kalman gains for each step
    for k = 1:pSteps
        % calculate Kalman Gain
        K = Se * H' * inv(H * Se * H' + Qy);
        KG{k} = K;
        
        % update Se, Sx, Sxe
        G = FG{1};
        Se_old = Se;
        Se = A * (Se * A' - K * H * Se * A') + Qx + B * C1 * G * Sx * G' * C1' * B' + B * C2 * G * Sx * G' * C2' * B';
        Sx = (A - B*G) * Sx * (A-B*G)' + (A-B*G) * Sxe * (A*K*H)' + (A*K*H)' * Sxe' * (A-B*G)' + A * K * (H*Se_old*H' + Qy)* K' * A';
        Sxe = (A - B*G) * Sxe * (A' - H' * K' * A');
    end
end
