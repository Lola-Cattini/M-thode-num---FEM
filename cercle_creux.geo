// Gmsh project created on Wed Dec 16 20:10:20 2026
SetFactory("OpenCASCADE");
//+
Disk(1) = {0, 0, 0, 50, 50};
//+
Disk(2) = {0, 0, 0, 48, 48};
BooleanDifference{ Surface{1}; Delete; }{ Surface{2}; Delete; }