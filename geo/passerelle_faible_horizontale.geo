// Gmsh project created on Sun Dec 20 08:46:08 2026
SetFactory("OpenCASCADE");
//+
Point(1) = {0, 0, 0, 1.0};
//+
Point(2) = {25, 25, 0, 1.0};
//+
Point(3) = {0, 2200, 0, 1.0};
//+
Point(4) = {25, 2175, 0, 1.0};
//+
Point(5) = {1100, 0, 0, 1.0};
//+
Point(6) = {1075, 25, 0, 1.0};
//+
Point(7) = {1075, 2075, 0, 1.0};
//+
Point(8) = {1075, 2175, 0, 1.0};
//+
Point(9) = {1100, 2200, 0, 1.0};
//+
Point(10) = {1100, 845, 0, 1.0};
//+
Point(11) = {1100, 955, 0, 1.0};
//+
Point(12) = {6100, 845, 0, 1.0};
//+
Point(13) = {6100, 955, 0, 1.0};
//+
Line(1) = {3, 9};
//+
Line(2) = {4, 8};
//+
Line(3) = {1, 5};
//+
Line(4) = {6, 2};
//+
Line(5) = {2, 4};
//+
Line(6) = {3, 1};
//+
Line(7) = {6, 8};
//+
Line(8) = {9, 5};
//+
Line(9) = {10, 12};
//+
Line(10) = {12, 13};
//+
Line(11) = {13, 11};
//+
Recursive Delete {
  Point{7}; 
}
//+
Physical Curve("contour_interieur", 12) = {5, 7, 4, 2};
//+
Physical Curve("contour_exterieur", 13) = {1, 6, 3, 8, 9, 11, 10};
