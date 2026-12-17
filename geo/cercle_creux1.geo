SetFactory("OpenCASCADE");

// Creation du disque exterieur
Disk(1) = {0, 0, 0, 50, 50};

// Creation du disque interieur
Disk(2) = {0, 0, 0, 48, 48};

// Soustraction booleenne
BooleanDifference{ Surface{1}; Delete; }{ Surface{2}; Delete; }

// Groupe physique du contour exterieur
Physical Curve("contour_exterieur", 4) = {3};

// Groupe physique du contour interieur
Physical Curve("contour_interieur", 5) = {2};

// Groupe physique du domaine
Physical Surface("domaine", 6) = {1};

// Taille du maillage
Mesh.MeshSizeMin = 0.5;
Mesh.MeshSizeMax = 0.5;

// Parametres d'exportation
Mesh.MshFileVersion = 2.2;
Mesh.SaveAll = 0;
