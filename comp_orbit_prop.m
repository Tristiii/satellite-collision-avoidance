%[text] # **Comparison of Orbit Propagator**
%[text] ## **Introduction**
%[text] This file contains the items from [this article](https://nl.mathworks.com/help/aerotbx/ug/comparison-of-orbit-propagators.html). Please feel free to change the script and play around with it.
%[text] ## Code
%[text] ### Create a satellite scenario
%[text] A satellite scenario can be created with the `satelliteScenario` function.
startTime = datetime(2020, 5, 11, 12, 35, 38); % Create a datetime object (2020-5-11 12:35:38)
stopTime = startTime + days(2);
sampleTime = 60;
sc = satelliteScenario(startTime, stopTime, sampleTime) % Create a satellite scenario from the times %[output:6864a441]
%%
%[text] ### Add satellites to the scenario
%[text] Satellites can be created and added to the scenario with the `satellite` function.
tleFile = "eccentricOrbitSatellite.tle"; % This is a file format for encoding orbital elements.
satTwoBodyKeplerian = satellite(sc, tleFile, ... %[output:group:4888738b] %[output:60ad886c]
    "Name", "satTwoBodyKeplerian", ... %[output:60ad886c]
    "OrbitPropagator", "two-body-keplerian") %[output:group:4888738b] %[output:60ad886c]

satSGP4 = satellite(sc, tleFile, ... %[output:group:7dcc4939] %[output:164eecad]
    "Name", "satSGP4", ... %[output:164eecad]
    "OrbitPropagator", "sgp4") %[output:group:7dcc4939] %[output:164eecad]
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
%   data: {"layout":"onright","rightPanelPercent":9.4}
%---
%[output:6864a441]
%   data: {"dataType":"textualVariable","outputData":{"name":"sc","value":"  <a href=\"matlab:helpPopup('satelliteScenario')\" style=\"font-weight:bold\">satelliteScenario<\/a> with properties:\n\n                  StartTime: 11-May-2020 12:35:38\n                   StopTime: 13-May-2020 12:35:38\n                 SampleTime: 60\n               AutoSimulate: 1\n         CentralBodyOptions: [1×1 Aero.satellitescenario.CentralBodyOptions]\n    PlanetaryEphemerisModel: \"de405\"\n                 Satellites: [1×0 matlabshared.satellitescenario.Satellite]\n             GroundStations: [1×0 matlabshared.satellitescenario.GroundStation]\n                  Platforms: [1×0 matlabshared.satellitescenario.Platform]\n                    Viewers: [0×0 matlabshared.satellitescenario.Viewer]\n                   AutoShow: 1\n"}}
%---
%[output:60ad886c]
%   data: {"dataType":"textualVariable","outputData":{"name":"satTwoBodyKeplerian","value":"  <a href=\"matlab:doc('matlabshared.satellitescenario.Satellite')\">Satellite<\/a> with properties:\n\n                  Name:  satTwoBodyKeplerian\n                    ID:  1\n           CentralBody:  Earth\n    ImpulsiveManeuvers:  [0x4 timetable]\n        ConicalSensors:  [1x0 matlabshared.satellitescenario.ConicalSensor]\n               Gimbals:  [1x0 matlabshared.satellitescenario.Gimbal]\n          Transmitters:  [1x0 satcom.satellitescenario.Transmitter]\n             Receivers:  [1x0 satcom.satellitescenario.Receiver]\n              Accesses:  [1x0 matlabshared.satellitescenario.Access]\n               Eclipse:  [1x0 Aero.satellitescenario.Eclipse]\n           GroundTrack:  [1x1 matlabshared.satellitescenario.GroundTrack]\n                 Orbit:  [1x1 matlabshared.satellitescenario.Orbit]\n        CoordinateAxes:  [1x1 matlabshared.satellitescenario.CoordinateAxes]\n       OrbitPropagator:  two-body-keplerian\n           MarkerColor:  [0.059 1 1]\n            MarkerSize:  6\n             ShowLabel:  true\n        LabelFontColor:  [1 1 1]\n         LabelFontSize:  15\n         Visual3DModel:  \n    Visual3DModelScale:  1\n"}}
%---
%[output:164eecad]
%   data: {"dataType":"textualVariable","outputData":{"name":"satSGP4","value":"  <a href=\"matlab:doc('matlabshared.satellitescenario.Satellite')\">Satellite<\/a> with properties:\n\n                  Name:  satSGP4\n                    ID:  2\n           CentralBody:  Earth\n        ConicalSensors:  [1x0 matlabshared.satellitescenario.ConicalSensor]\n               Gimbals:  [1x0 matlabshared.satellitescenario.Gimbal]\n          Transmitters:  [1x0 satcom.satellitescenario.Transmitter]\n             Receivers:  [1x0 satcom.satellitescenario.Receiver]\n              Accesses:  [1x0 matlabshared.satellitescenario.Access]\n               Eclipse:  [1x0 Aero.satellitescenario.Eclipse]\n           GroundTrack:  [1x1 matlabshared.satellitescenario.GroundTrack]\n                 Orbit:  [1x1 matlabshared.satellitescenario.Orbit]\n        CoordinateAxes:  [1x1 matlabshared.satellitescenario.CoordinateAxes]\n       OrbitPropagator:  sgp4\n           MarkerColor:  [0.059 1 1]\n            MarkerSize:  6\n             ShowLabel:  true\n        LabelFontColor:  [1 1 1]\n         LabelFontSize:  15\n         Visual3DModel:  \n    Visual3DModelScale:  1\n"}}
%---
