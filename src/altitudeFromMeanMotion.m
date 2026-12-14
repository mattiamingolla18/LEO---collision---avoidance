function [h,a]= altitudeFromMeanMotion(n)
    mu=398600.44;
    R=6378.14; %km
    n_rad_s=n*((2*pi)/86400); % conversion from round/day to rad/s
    a=(mu/n_rad_s^2)^(1/3); %km
    h=a-R; %km
end

