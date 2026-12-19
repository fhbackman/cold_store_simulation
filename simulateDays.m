function [Tfixed,Tthermo,onFixed,onThermo] = simulateDays(shocks,dt,startTemp)
% T stores temperature and on stores cooler status (1 = on).
% One column per time step. Temperatures have one extra column for time zero.
    [days,steps] = size(shocks);
    Tfixed = zeros(days,steps+1);
    Tfixed(:,1) = startTemp;
    Tthermo = Tfixed;
    onFixed = false(days,steps);
    onThermo = onFixed;
    on = false(days,1);             % Start with the thermostat off

    for k = 1:steps
        % First decide whether to cool, using the start of the interval.
        t = (k-1)*dt;
        onFixed(:,k) = mod(t,4) >= 2;   % Repeat 2 hours off, then 2 hours on
        on = thermostat(Tthermo(:,k),on);
        onThermo(:,k) = on;

        % Then update both temperatures with the same random shock.
        % Net drift is +1 deg C/h when off and -1 when on (1 - 2*1 = -1).
        Tfixed(:,k+1) = Tfixed(:,k) + (1 - 2*onFixed(:,k))*dt + shocks(:,k);
        Tthermo(:,k+1) = Tthermo(:,k) + (1 - 2*onThermo(:,k))*dt + shocks(:,k);
    end
end
