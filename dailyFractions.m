function rates = dailyFractions(T,on,band)
% Exclude the initial temperature. Count one reading at the end of each slot.
    readings = T(:,2:end);
    outside = readings < band(1) | readings > band(2);
    % mean(...,2) averages across each row. True counts as 1, false as 0.
    rates = [mean(outside,2), mean(on,2)];
end
