function [A, B] = makeAandB(tau1eye, tau2eye, alpha1eye, tau1head,tau2head, alpha1head , Delta);
    % Computes the discrete system matrices A and B
    %   Ac - continuous system matrix
    %   Bc - continuous input matrix
    %   delta - time step size
    %
    % Outputs:
    %   A - discrete system matrix
    %   B - discrete input matrix

    ke = 1;
    be = tau1eye + tau2eye;
    me = tau1eye * tau2eye;
    alpha2eye = 1;
    Ae = [0, 1, 0; -ke/me, -be/me, 1/me; 0, 0, -alpha2eye/alpha1eye];
    Be = [0, 0, 1/alpha1eye]';

    kh = 1;
    alpha2head = 1;
    bh = tau1head + tau2head;
    mh = tau1head * tau2head;
    Ah = [0, 1, 0; -kh/mh, -bh/mh, 1/mh; 0, 0, -alpha2head/alpha1head];
    Bh = [0, 0, 1/alpha1head]';

    Ac = [Ae, zeros(3,3); zeros(3,3), Ah];
    Bc = [Be, zeros(3,1); zeros(3,1), Bh];

    A = [expm(Ac * Delta), zeros(6,1); zeros(1,6), 1];
    B = [inv(Ac) * (expm(Ac * Delta) - eye(size(Ac))) * Bc; zeros(1,2)];

    disp(num2str(A, '%0.8f'));
    disp(num2str(B, '%0.8f'));
end
