SetFactory("OpenCASCADE");

// Disque extérieur de rayon 50 mm
Disk(1) = {0, 0, 0, 50, 50};

// Disque intérieur de rayon 48 mm
Disk(2) = {0, 0, 0, 48, 48};
<<<<<<< Updated upstream

// Soustraction du disque intérieur
BooleanDifference{ Surface{1}; Delete; }{ Surface{2}; Delete; }

// Groupe physique du contour extérieur
Physical Curve("contour_exterieur", 4) = {3};

// Groupe physique du contour intérieur
Physical Curve("contour_interieur", 5) = {2};

// Groupe physique de la surface
Physical Surface("domaine", 6) = {1};

// Taille du maillage : 1 mm
Mesh.MeshSizeMin = 0.25;
Mesh.MeshSizeMax = 0.25;// Éléments triangulaires T3
Mesh.ElementOrder = 1;

// Format du maillage
Mesh.MshFileVersion = 2.2;
Mesh.SaveAll = 0;

