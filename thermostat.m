function on = thermostat(T,on)
% Keep the previous status between -21 and -19. Each day has its own status.
    on(T >= -19) = true;
    on(T <= -21) = false;
end
