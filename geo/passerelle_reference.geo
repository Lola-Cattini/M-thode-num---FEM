// Section de passerelle - geometrie 2D pour elements finis T3
// Toutes les dimensions sont en mm.
SetFactory("OpenCASCADE");

// -----------------------
// Parametres geometriques
// -----------------------
B = 1100;       // largeur exterieure du caisson
H = 2200;       // hauteur exterieure du caisson
ec = 25;     // epaisseur des parois du caisson
L = 5500;       // longueur de la partie horizontale a droite du caisson
ep = 110;     // epaisseur de la partie horizontale
yc = 900;      // position verticale de l'axe de la partie horizontale
h = 12.5;       // taille caracteristique du maillage

// --------------------------------------------
// Contour exterieur de la section (8 segments)
// --------------------------------------------
Point(1) = {0,   0,       0, h};
Point(2) = {B,   0,       0, h};
Point(3) = {B,   yc-ep/2, 0, h};
Point(4) = {B+L, yc-ep/2, 0, h};
Point(5) = {B+L, yc+ep/2, 0, h};
Point(6) = {B,   yc+ep/2, 0, h};
Point(7) = {B,   H,       0, h};
Point(8) = {0,   H,       0, h};

Line(1) = {1, 2};
Line(2) = {2, 3};
Line(3) = {3, 4};
Line(4) = {4, 5};
Line(5) = {5, 6};
Line(6) = {6, 7};
Line(7) = {7, 8};
Line(8) = {8, 1};

// -------------------------------------------
// Contour interieur du caisson (le vide)
// -------------------------------------------
Point(9)  = {ec,   ec,   0, h};
Point(10) = {ec,   H-ec, 0, h};
Point(11) = {B-ec, H-ec, 0, h};
Point(12) = {B-ec, ec,   0, h};

Line(9)  = {9, 10};
Line(10) = {10, 11};
Line(11) = {11, 12};
Line(12) = {12, 9};

// ------------------------------------
// Surface de matiere avec le vide
// ------------------------------------
Curve Loop(1) = {1, 2, 3, 4, 5, 6, 7, 8};
Curve Loop(2) = {9, 10, 11, 12};
Plane Surface(1) = {1, 2};

// -----------------
// Groupes physiques
// -----------------
Physical Curve("contour_exterieur", 1) = {1, 2, 3, 4, 5, 6, 7, 8};
Physical Curve("contour_interieur", 2) = {9, 10, 11, 12};
Physical Surface("domaine", 3) = {1};

// -------------------
// Parametres maillage
// -------------------
Mesh.MeshSizeMin = h;
Mesh.MeshSizeMax = h;
Mesh.ElementOrder = 1;      // triangles lineaires T3
Mesh.MshFileVersion = 2.2;  // format compatible avec GMSHExtract.py
Mesh.SaveAll = 0;
