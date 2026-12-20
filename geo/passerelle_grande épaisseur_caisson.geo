// Gmsh project created on Sat Dec 19 18:59:54 2026
SetFactory("OpenCASCADE");
//+
Point(1) = {0, 0, 0, 1.0};
//+
Point(2) = {70, 70, 0, 1.0};
//+
Point(3) = {1170, 0, 0, 1.0};
//+
Point(4) = {1170, 70, 0, 1.0};
//+
Point(5) = {1030, 70, 0, 1.0};
//+
Point(6) = {1100, 0, 0, 1.0};
//+
Point(7) = {1100, 2200, 0, 1.0};
//+
Point(8) = {1030, 2130, 0, 1.0};
//+
Point(9) = {70, 2130, 0, 1.0};
//+
Point(10) = {0, 2200, 0, 1.0};
//+
Recursive Delete {
  Point{3}; Point{4}; 
}
//+
Line(1) = {2, 5};
//+
Line(2) = {5, 8};
//+
Line(3) = {8, 9};
//+
Line(4) = {9, 2};
//+
Line(5) = {1, 6};
//+
Line(6) = {6, 7};
//+
Line(7) = {7, 10};
//+
Line(8) = {10, 1};
//+
Point(11) = {1100, 845, 0, 1.0};
//+
Point(12) = {1100, 955, 0, 1.0};
//+
Point(13) = {6600, 845, 0, 1.0};
//+
Point(14) = {6600, 955, 0, 1.0};
//+
Line(9) = {11, 13};
//+
Line(10) = {13, 14};
//+
Line(11) = {14, 12};
//+
Physical Curve("contour_interieur", 12) = {3, 2, 4, 1};
//+
Physical Curve("contour_exterieur", 13) = {7, 8, 5, 6, 9, 11, 10};
