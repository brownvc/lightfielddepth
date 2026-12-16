
classdef parameters
   properties 
     % Multithreading
     nWorkers = 3;

     szLF = [];
     szEPI = [];
     cviewIdx = 0;
     
     % The code requires the camera to move towards the RIGHT in both the horizontal (u) 
     % and vertical (v) directions. This ensures a uniform occlusion order for lines
     % in an EPI based on slope. 
     % Set the following parameters to ensure the light field is loaded in the 
     % correct order.
     % HCI 4D benchmark folders (input_Cam000.png ... input_Cam080.png): both true.
     % These are the settings behind the BMVC 2020 results. With uCamMovingRight = false
     % the HCI scenes run without error but with roughly 100x the mean squared error.
     uCamMovingRight = true; 
     vCamMovingRight = true;

     % The maximum absolute disparity between two adjacent light field views
     maxAbsDisparity = 2.0; 
     nDisparity = 60;
   end
end
