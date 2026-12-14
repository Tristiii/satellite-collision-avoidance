%[text] # Constellation Modeling with the Orbit Propagator Block
%[text] ## Introduction
%[text] This file contains the items from [this article](https://nl.mathworks.com/help/aeroblks/constellation-modeling-with-the-orbit-propagator-block.html). Please feel free to change the script and play around with it.
%[text] ## Code
%[text] ### Defining conditions and parameters of the mission
%[text] For this, a mission `struct` can be created to store all the conditions and parameters (this is not mandatory).
mission.StartDate = datetime(2020, 11, 30, 22, 23, 24); % Create datetime object 2020-11-30 22:23:24
mission.Duration = hours(24);

% Create column vectors for initial parameters of Keplerian orbit
mission.Satellites.SemiMajorAxis = 29599.8e3 * ones(24, 1); % Orbit size (m)
mission.Satellites.Eccentricity = 0.0005 * ones(24, 1); % Shape from circular to elliptical
mission.Satellites.Inclination = 56 * ones(24, 1); % Tilt relative to Earth's equator (deg)
mission.Satellites.ArgOfPeriapsis = 350 * ones(24, 1); % Rotation of ellipse within orbital plane (deg)

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":21.4}
%---
