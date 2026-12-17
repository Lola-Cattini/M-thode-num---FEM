// Gmsh project created on Thu Dec 03 11:21:53 2026
SetFactory("OpenCASCADE");
//+
Point(1) = {0, -50, 0, 1.0};
//+
Point(2) = {0, 50, 0, 1.0};
//+
Point(3) = {50, 0, 0, 1.0};
//+
Point(4) = {-50, 0, 0, 1.0};
//+
Circle(1) = {3, 1, 4};
//+
Recursive Delete {
  Curve{1}; 
}
//+
Point(3) = {50, 0, 0, 1.0};
//+
Point(4) = {-50, 0, 0, 1.0};
//+
Point(5) = {0, 0, 0, 1.0};
//+
Circle(1) = {1, 5, 3};
//+
Circle(2) = {3, 5, 2};
//+
Circle(3) = {2, 5, 4};
//+
Circle(4) = {4, 5, 1};
//+
Point(6) = {5, 5, 0, 1.0};
//+
Point(7) = {5, -5, 0, 1.0};
//+
Point(8) = {-5, -5, 0, 1.0};
//+
Point(9) = {-5, 5, 0, 1.0};
//+
Line(5) = {8, 9};
//+
Line(6) = {9, 6};
//+
Line(7) = {6, 7};
//+
Line(8) = {7, 8};
//+
Recursive Delete {
  Curve{5}; Curve{6}; Curve{7}; Curve{8}; 
}
//+
Point(6) = {0, 20, 0, 1.0};
//+
Point(7) = {0, -20, 0, 1.0};
//+
Point(8) = {20, 0, 0, 1.0};
//+
Point(9) = {-20, 0, 0, 1.0};
//+
Line(5) = {9, 6};
//+
Line(6) = {6, 8};
//+
Line(7) = {8, 7};
//+
Line(8) = {7, 9};
//+
Line(9) = {6, 2};
//+
Line(10) = {8, 3};
//+
Line(11) = {7, 1};
//+
Line(12) = {9, 4};
//+
Curve Loop(1) = {3, -12, 5, 9};
//+
Plane Surface(1) = {1};
//+
Curve Loop(2) = {2, -9, 6, 10};
//+
Plane Surface(2) = {2};
//+
Curve Loop(3) = {-10, 1, 11, 7};
//+
Plane Surface(3) = {3};
//+
Curve Loop(4) = {8, 12, 4, -11};
//+
Plane Surface(4) = {4};
//+
Curve Loop(5) = {-5, -6, -7, -8};
//+
Plane Surface(5) = {5};
//+
Transfinite Curve {8, 6, 7, 5, 3, 2, 1, 4, 12, 9, 11, 10} = 10 Using Progression 1;
//+
Transfinite Surface {4} = {4, 1, 7, 9};
//+
Transfinite Surface {5} = {7, 1, 3, 8};
//+
Transfinite Surface {5} = {9, 6, 8, 7};
//+
Transfinite Surface {5} = {8, 3, 6, 2};
//+
Transfinite Surface {3} = {1, 3, 8, 7};
//+
Transfinite Surface {5} = {8, 3, 2, 6};
//+
Transfinite Surface {5} = {3, 8, 6, 2};
//+
Transfinite Surface {1} = {2, 6, 9, 4};
//+
Transfinite Surface {2} = {2, 6, 8, 3};
//+
Transfinite Surface {5} = {9, 6, 8, 7};
