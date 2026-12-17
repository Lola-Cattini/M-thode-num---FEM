// Gmsh project created on Thu Dec 17 15:31:02 2026
SetFactory("OpenCASCADE");
SetFactory("OpenCASCADE");
SetFactory("OpenCASCADE");

// Dimensions en mm
h = 12.5;

// Points du contour exterieur
Point(1) = {0, 0, 0, h};
Point(2) = {1100, 0, 0, h};
Point(3) = {1100, 845, 0, h};
Point(4) = {6600, 845, 0, h};
Point(5) = {6600, 955, 0, h};
Point(6) = {1100, 955, 0, h};
Point(7) = {1100, 2200, 0, h};
Point(8) = {0, 2200, 0, h};

// Lignes du contour exterieur
Line(1) = {1, 2};
Line(2) = {2, 3};
Line(3) = {3, 4};
Line(4) = {4, 5};
Line(5) = {5, 6};
Line(6) = {6, 7};
Line(7) = {7, 8};
Line(8) = {8, 1};

// Points du contour interieur
Point(9)  = {25, 25, 0, h};
Point(10) = {25, 2175, 0, h};
Point(11) = {1075, 2175, 0, h};
Point(12) = {1075, 25, 0, h};

// Lignes du contour interieur
Line(9)  = {9, 10};
Line(10) = {10, 11};
Line(11) = {11, 12};
Line(12) = {12, 9};

// Fermeture des deux contours
Curve Loop(1) = {1, 2, 3, 4, 5, 6, 7, 8};
Curve Loop(2) = {9, 10, 11, 12};

// Creation de la surface avec le trou
Plane Surface(1) = {1, 2};

// Groupes physiques
Physical Curve("contour_exterieur", 1) = {1,2,3,4,5,6,7,8};
Physical Curve("contour_interieur", 2) = {9,10,11,12};
Physical Surface("domaine", 3) = {1};

// Parametres du maillage
Mesh.MeshSizeMin = h;
Mesh.MeshSizeMax = h;
Mesh.ElementOrder = 1;
Mesh.MshFileVersion = 2.2;
Mesh.SaveAll = 0;