%[text] # **Comparison of Orbit Propagator**
%[text] ## **Introduction**
%[text] This file contains the items from [this article](https://nl.mathworks.com/help/aerotbx/ug/comparison-of-orbit-propagators.html). Please feel free to change the script and play around with it.
%[text] ## Code
%[text] ### Create a satellite scenario
%[text] A satellite scenario can be created with the `satelliteScenario` function.
startTime = datetime(2020, 5, 11, 12, 35, 38); % Create a datetime object (2020-5-11 12:35:38)
stopTime = startTime + days(2);
sampleTime = 60;
sc = satelliteScenario(startTime, stopTime, sampleTime) % Create a satellite scenario from the times
%%
%[text] ### Add satellites to the scenario
%[text] Satellites can be created and added to the scenario with the `satellite` function.
tleFile = "eccentricOrbitSatellite.tle"; % This is a file format for encoding orbital elements.
satTwoBodyKeplerian = satellite(sc, tleFile, ...
    "Name", "satTwoBodyKeplerian", ...
    "OrbitPropagator", "two-body-keplerian")

satSGP4 = satellite(sc, tleFile, ...
    "Name", "satSGP4", ...
    "OrbitPropagator", "sgp4")
%%
%[text] ### **Visualizing the scenario**
%[text] Scenario's can be visualized by the `satelliteScenarioViewer` function.
v = satelliteScenarioViewer(sc);
%%
%[text] ### Changing attributes of the satellites
%[text] Attributes of the satellites (e.g. `MarkerColor`) can be changed to different values.
satSGP4.MarkerColor = "green";
satSGP4.Orbit.LineColor = "green";
satSGP4.LabelFontColor = "green";
%%
%[text] ### Focusing on a specific satellite
%[text] Focusing the camera on a specific satellite can be done by the `camtarget` function.
camtarget(v, satTwoBodyKeplerian);


%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
