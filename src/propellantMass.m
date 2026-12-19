function [mp] = propellantMass(m0,Isp,deltav)
% Propellant mass for a given delta-v (rocket equation)
    g0=9.80665; %m/s^2
    e=exp(1);
    mp=m0*(1-e^(-deltav/(Isp*g0)));
end