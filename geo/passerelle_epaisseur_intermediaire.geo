// Epaisseur intermediaire du caisson : ec = 47.5 mm
// Section de passerelle : geometrie 2D en mm
// Maillage triangulaire lineaire T3, taille caracteristique nominale h = 12.5 mm

SetFactory("OpenCASCADE");

// Dimensions
B  = 1100;       // largeur exterieure du caisson (mm)
H  = 2200;       // hauteur exterieure du caisson (mm)
ec = 47.5;      // epaisseur des parois du caisson (mm)
L  = 5500;       // longueur horizontale au-dela du caisson (mm)
y_bas = 845;      // bord inferieur de la partie horizontale (mm)
y_haut = 955;     // bord superieur de la partie horizontale (mm)
h = 12.5;

// Contour exterieur de la matiere (parcours antihoraire)
Point(1) = {0,   0,     0, h};
Point(2) = {B,   0,     0, h};
Point(3) = {B,   y_bas, 0, h};
Point(4) = {B+L, y_bas, 0, h};
Point(5) = {B+L, y_haut,0, h};
Point(6) = {B,   y_haut,0, h};
Point(7) = {B,   H,     0, h};
Point(8) = {0,   H,     0, h};

Line(1) = {1,2};
Line(2) = {2,3};
Line(3) = {3,4};
Line(4) = {4,5};
Line(5) = {5,6};
Line(6) = {6,7};
Line(7) = {7,8};
Line(8) = {8,1};

// Contour interieur du caisson (le trou, parcours horaire)
Point(9)  = {ec,    ec,    0, h};
Point(10) = {ec,    H-ec,  0, h};
Point(11) = {B-ec,  H-ec,  0, h};
Point(12) = {B-ec,  ec,    0, h};

Line(9)  = {9,10};
Line(10) = {10,11};
Line(11) = {11,12};
Line(12) = {12,9};

// Boucles et surface avec trou
Curve Loop(1) = {1,2,3,4,5,6,7,8};
Curve Loop(2) = {9,10,11,12};
Plane Surface(1) = {1,2};

// Groupes physiques attendus par lire_maillage()
Physical Curve("contour_exterieur", 1) = {1,2,3,4,5,6,7,8};
Physical Curve("contour_interieur", 2) = {9,10,11,12};
Physical Surface("domaine", 3) = {1};

// Parametres du maillage
Mesh.MeshSizeMin = h;
Mesh.MeshSizeMax = h;
Mesh.ElementOrder = 1;
Mesh.MshFileVersion = 2.2;
Mesh.SaveAll = 0;
