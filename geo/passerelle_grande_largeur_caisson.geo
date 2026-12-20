// Gmsh project created on Sun Dec 20 08:29:03 2026
SetFactory("OpenCASCADE");
//+
Point(1) = {0, 0, 0, 1.0};
//+
Point(2) = {2, 25, 0, 1.0};
//+
Point(3) = {1275, 25, 0, 1.0};
//+
Point(4) = {1300, 0, 0, 1.0};
//+
Point(5) = {2200, 0, 0, 1.0};
//+
Point(6) = {0, 2200, 0, 1.0};
//+
Point(7) = {25, 2175, 0, 1.0};
//+
Point(8) = {1300, 2175, 0, 1.0};
//+
Point(9) = {1300, 2200, 0, 1.0};
//+
Point(10) = {1100, 2175, 0, 1.0};
//+
Recursive Delete {
  Point{10}; 
}
//+
Recursive Delete {
  Point{8}; 
}
//+
Point(10) = {1275, 2200, 0, 1.0};
//+
Point(11) = {1275, 2175, 0, 1.0};
//+
Point(12) = {-178.2, 1584.5, 0, 1.0};
//+
Recursive Delete {
  Point{12}; Point{10}; 
}
//+
Point(12) = {1300, 845, 0, 1.0};
//+
Point(13) = {1300, 955, 0, 1.0};
//+
Point(14) = {6800, 955, 0, 1.0};
//+
Point(15) = {6800, 845, 0, 1.0};
//+
Recursive Delete {
  Point{1}; Point{2}; 
}
//+
Point(16) = {0, 0, 0, 1.0};
//+
Point(17) = {25, 25, 0, 1.0};
//+
Line(1) = {6, 9};
//+
Line(2) = {11, 7};
//+
Line(3) = {6, 16};
//+
Line(4) = {16, 7};
//+
Line(5) = {11, 3};
//+
Line(6) = {4, 9};
//+
Line(7) = {3, 17};
//+
Line(8) = {16, 4};
//+
Line(9) = {12, 15};
//+
Line(10) = {15, 14};
//+
Line(11) = {14, 13};
//+
Recursive Delete {
  Point{5}; 
}
//+
Physical Curve("contour_interieur", 12) = {5, 2, 4, 7};
//+
Physical Curve("contour_exterieur", 13) = {1, 6, 8, 3, 11, 9, 10};
