// Gmsh project created on Thu Dec 17 11:27:07 2026
SetFactory("OpenCASCADE");
//+
Disk(1) = {0, 0, 0, 50, 50};
//+
Physical Curve("contour ", 2) = {1};
//+
Physical Surface("domaine", 3) = {1};
