// Gmsh project created on Sun Dec 20 08:38:54 2026
SetFactory("OpenCASCADE");
//+
Point(1) = {0, 0, 0, 1.0};
//+
Point(2) = {25, 25, 0, 1.0};
//+
Point(3) = {0, 2500, 0, 1.0};
//+
Point(4) = {25, 2475, 0, 1.0};
//+
Point(5) = {1100, 2500, 0, 1.0};
//+
Point(6) = {1075, 2475, 0, 1.0};
//+
Point(7) = {1100, 845, 0, 1.0};
//+
Point(8) = {1100, 855, 0, 1.0};
//+
Point(9) = {1100, 955, 0, 1.0};
//+
Point(10) = {6600, 955, 0, 1.0};
//+
Point(11) = {6600, 845, 0, 1.0};
//+
Recursive Delete {
  Point{8}; 
}
//+
Point(12) = {1100, 0, 0, 1.0};
//+
Point(13) = {1075, 25, 0, 1.0};
//+
Line(1) = {1, 12};
//+
Line(2) = {12, 5};
//+
Line(3) = {5, 3};
//+
Line(4) = {3, 1};
//+
Line(5) = {7, 11};
//+
Line(6) = {11, 10};
//+
Line(7) = {10, 9};
//+
Line(8) = {13, 2};
//+
Line(9) = {2, 4};
//+
Line(10) = {4, 6};
//+
Line(11) = {6, 13};
//+
Physical Curve("contour_interieur", 12) = {9, 11, 10, 8};
//+
Physical Curve("contour_exterieur", 13) = {3, 4, 1, 2, 5, 7, 6};
