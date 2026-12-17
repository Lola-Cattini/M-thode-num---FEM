SetFactory("OpenCASCADE");

// Création du disque de rayon 50 mm
Disk(1) = {0, 0, 0, 50, 50};

// Groupe physique du contour extérieur
Physical Curve("contour", 2) = {1};

// Groupe physique de la surface
Physical Surface("domaine", 3) = {1};

// Taille du maillage
Mesh.MeshSizeMin = 1.25;
Mesh.MeshSizeMax = 1.25;
// Éléments triangulaires du premier ordre
Mesh.ElementOrder = 1;

// Format du fichier de maillage
Mesh.MshFileVersion = 2.2;
Mesh.SaveAll = 0;